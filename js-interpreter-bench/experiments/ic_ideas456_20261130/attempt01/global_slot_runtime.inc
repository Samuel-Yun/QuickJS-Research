enum { G_SLOT_REF = 1, G_SLOT_WRITE = 2 };

static no_inline GlobalSlot *global_slot_learn(JSContext *ctx, JSFunctionBytecode *b,
                                              JSObject *global, unsigned idx)
{
    JSProperty *pr;
    XIC_COUNT(W_IC_CANDIDATE);
    uint32_t id = global->u.global_object.layout_id;
    if (id == UINT32_MAX)
        return NULL;
    JSShapeProperty *desc = find_own_property(&pr, global, b->closure_var[idx].var_name);
    if (!desc || pr - global->prop > UINT16_MAX)
        return NULL;
    uint16_t flags;
    switch (desc->flags & JS_PROP_TMASK) {
    case JS_PROP_NORMAL:
        flags = (desc->flags & (JS_PROP_WRITABLE | JS_PROP_LENGTH)) == JS_PROP_WRITABLE
                ? G_SLOT_WRITE : 0;
        break;
    case JS_PROP_VARREF:
        flags = G_SLOT_REF | G_SLOT_WRITE;
        break;
    default:
        return NULL;
    }
    if (!b->global_slots) {
        b->global_slots = js_mallocz_rt(ctx->rt, (size_t)b->closure_var_count * sizeof(GlobalSlot));
        if (!b->global_slots)
            return NULL;
    }
    GlobalSlot *s = &b->global_slots[idx];
    *s = (GlobalSlot){id, pr - global->prop, flags};
    XIC_COUNT(W_IC_FILL);
    return s;
}

static force_inline GlobalSlot *global_slot_probe(JSContext *ctx, JSFunctionBytecode *b,
                                                 JSObject *global, unsigned idx)
{
    if (b->global_slots) {
        GlobalSlot *s = &b->global_slots[idx];
        if (s->layout_id == global->u.global_object.layout_id) {
            XIC_COUNT(W_IC_HIT);
            return s;
        }
    }
    return global_slot_learn(ctx, b, global, idx);
}

static force_inline BOOL global_slot_get(JSContext *ctx, JSFunctionBytecode *b,
                                         unsigned idx, JSValue *out)
{
    JSObject *global = JS_VALUE_GET_OBJ(ctx->global_obj);
    GlobalSlot *s = global_slot_probe(ctx, b, global, idx);
    if (!s)
        return FALSE;
    JSProperty *pr = &global->prop[s->offset];
    JSValue value = s->flags & G_SLOT_REF ? *pr->u.var_ref->pvalue : pr->u.value;
    if (unlikely(JS_IsUninitialized(value)))
        return FALSE;
    *out = JS_DupValue(ctx, value);
    XIC_COUNT(W_IC_READ);
    return TRUE;
}

static force_inline BOOL global_slot_put(JSContext *ctx, JSFunctionBytecode *b,
                                         unsigned idx, JSValue value)
{
    JSObject *global = JS_VALUE_GET_OBJ(ctx->global_obj);
    GlobalSlot *s = global_slot_probe(ctx, b, global, idx);
    if (!s || !(s->flags & G_SLOT_WRITE))
        return FALSE;
    JSProperty *pr = &global->prop[s->offset];
    if (s->flags & G_SLOT_REF) {
        JSVarRef *ref = pr->u.var_ref;
        if (ref->is_const)
            return FALSE;
        set_value(ctx, ref->pvalue, value);
    } else {
        set_value(ctx, &pr->u.value, value);
    }
    XIC_COUNT(W_IC_WRITE);
    return TRUE;
}
