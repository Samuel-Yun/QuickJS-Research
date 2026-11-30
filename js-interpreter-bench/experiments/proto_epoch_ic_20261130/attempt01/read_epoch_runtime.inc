static force_inline uint32_t rdi_probe(ReadICSite *s, uint32_t id RDI_DPARAM)
{
    RDI_COUNT(comparisons);
    return s->own_id == id ? s->prop_offset : UINT32_MAX;
}

static void rdi_free_holder(JSRuntime *rt, JSObject *holder)
{
    if (holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, holder));
}

static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    JSObject *old = s->holder;
    RDI_COUNT(updates);
    s->own_id = shape->shape_id;
    s->prop_offset = offset;
    s->recv_id = 0;
    s->holder = NULL;
    if (unlikely(old))
        rdi_free_holder(ctx->rt, old);
}

/* Normal lookup has already proved the descriptor and slot, or the miss.
   Check only the visited chain's object kinds; there is no second name lookup. */
static no_inline BOOL rdi_epoch_update(JSContext *ctx, ReadICSite *s,
                                      JSObject *receiver, JSObject *holder,
                                      uint32_t offset)
{
    JSRuntime *rt = ctx->rt;
    uint32_t id = receiver->shape->shape_id;
    uint32_t epoch = rt->proto_epoch[s->atom & 63];
    if (id == SHAPE_ID_UNCACHEABLE || epoch == UINT32_MAX ||
        receiver->class_id != JS_CLASS_OBJECT || receiver->is_exotic)
        return FALSE;
    JSObject *p;
    for (p = receiver->shape->proto; p; p = p->shape->proto) {
        if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->is_prototype)
            return FALSE;
        if (p == holder)
            break;
    }
    if (p != holder)
        return FALSE;
    JSObject *old = s->holder;
    if (holder)
        JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
    s->own_id = 0;
    s->recv_id = id;
    s->epoch = epoch;
    s->holder = holder;
    s->prop_offset = offset;
    rdi_free_holder(rt, old);
    return TRUE;
}
