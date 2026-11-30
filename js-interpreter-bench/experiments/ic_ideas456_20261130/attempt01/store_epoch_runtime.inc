/* Learned at the same-capacity reuse arm of add_property. Only the target
   shape is retained. The source ID and watched prototype epoch are weak. */
static BOOL st_chain(JSShape *from, JSAtom atom)
{
    for (JSObject *p = from->proto; p; p = p->shape->proto) {
        JSProperty *pr;
        if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->is_prototype)
            return FALSE;
        JSShapeProperty *desc = find_own_property(&pr, p, atom);
        if (desc)
            return (desc->flags & (JS_PROP_TMASK | JS_PROP_WRITABLE | JS_PROP_LENGTH)) == JS_PROP_WRITABLE;
    }
    return TRUE;
}

static void st_capture(JSContext *ctx, StoreObservation *o, JSObject *p,
                       JSShape *from, JSShape *to, JSAtom atom, int flags)
{
    if (!o || !o->target)
        return;
    XIC_COUNT(W_IC_CANDIDATE);
    uint32_t epoch = ctx->rt->proto_epoch[atom & 63];
    uint32_t numeric;
    if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->extensible ||
        p->is_prototype || epoch == UINT32_MAX ||
        from->shape_id == SHAPE_ID_UNCACHEABLE || !to->is_hashed ||
        flags != JS_PROP_C_W_E || JS_AtomIsArrayIndex(ctx, &numeric, atom) ||
        from->deleted_prop_count || to->deleted_prop_count || from->proto != to->proto ||
        from->prop_size != to->prop_size || to->prop_count != from->prop_count + 1 ||
        to->prop_count > from->prop_size)
        return;
    JSShapeProperty *a = get_shape_prop(from), *b = get_shape_prop(to);
    for (int i = 0; i < from->prop_count; ++i) {
        if (a[i].atom == atom || a[i].atom != b[i].atom || a[i].flags != b[i].flags)
            return;
    }
    if (b[from->prop_count].atom != atom || b[from->prop_count].flags != JS_PROP_C_W_E ||
        !st_chain(from, atom))
        return;
    o->learned = (StoreSite){js_dup_shape(to), atom, from->shape_id, from->prop_count, epoch};
}

static force_inline BOOL st_try(JSContext *ctx, StoreSite *s, JSValueConst obj, JSValue val, StDiag *d)
{
    if (JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT)
        return FALSE;
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    JSShape *old = p->shape;
    JSShape *to = s->to;
    if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->extensible ||
        !to || old->shape_id != s->src_id || old->prop_size < to->prop_size)
        return FALSE;
    if (ctx->rt->proto_epoch[s->atom & 63] != s->epoch) {
        XIC_COUNT(W_IC_INVALIDATE);
        return FALSE;
    }
    proto_epoch_note(ctx->rt, p, s->atom);
    p->shape = js_dup_shape(to);
    p->prop[s->offset].u.value = val;
    XIC_COUNT(W_IC_HIT);
    js_free_shape(ctx->rt, old);
    return TRUE;
}

static int js_set_property_observed(JSContext *ctx, JSValueConst obj, JSAtom prop,
    JSValue val, JSValueConst this_obj, int flags, StoreObservation *observation);

static no_inline int st_slow(JSContext *ctx, StoreSite *site, StDiag *d,
                             JSValueConst obj, JSAtom atom, JSValue val)
{
    StoreObservation o = {0};
    o.target = site;
    int ret = js_set_property_observed(ctx, obj, atom, val, obj, JS_PROP_THROW_STRICT, &o);
    if (o.learned.to) {
        if (ret > 0 && o.learned.epoch == ctx->rt->proto_epoch[atom & 63]) {
            JSShape *old = site->to;
            *site = o.learned;
            XIC_COUNT(W_IC_FILL);
            js_free_shape_null(ctx->rt, old);
        } else {
            js_free_shape(ctx->rt, o.learned.to);
        }
    }
    return ret;
}

static void st_free(JSRuntime *rt, JSFunctionBytecode *b)
{
    for (uint32_t i = 0; i < b->store_count; ++i) {
        StoreSite *s = &b->store_sites[i];
        js_free_shape_null(rt, s->to);
        JS_FreeAtomRT(rt, s->atom);
    }
    js_free_rt(rt, b->store_sites);
}
