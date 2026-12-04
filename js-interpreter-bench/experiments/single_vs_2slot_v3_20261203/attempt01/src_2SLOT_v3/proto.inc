/* Only keep=1 inherited records allocate this entry. */
typedef struct ProtoRead {
    JSObject *holder;
    uint32_t epoch;
} ProtoRead;

static void proto_read_free(JSRuntime *rt, ProtoRead *entry)
{
    if (entry) {
        JSObject *holder = entry->holder;
        js_free_rt(rt, entry);
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, holder));
    }
}

static no_inline void v6_proto_update(JSContext *ctx, ReadICSite *site,
                                     JSObject *receiver, JSObject *holder, uint32_t offset)
{
    JSRuntime *rt = ctx->rt;
    uint32_t epoch = rt->proto_epoch[site->atom & 63];
    if (!receiver->shape->is_hashed || epoch == UINT32_MAX ||
        receiver->class_id != JS_CLASS_OBJECT || receiver->is_exotic)
        return;
    JSObject *p;
    for (p = receiver->shape->proto; p; p = p->shape->proto) {
        if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->is_prototype)
            return;
        if (p == holder)
            break;
    }
    if (p != holder)
        return;
    ProtoRead *entry = site->secondary_offset == RDI_PROTO_SENTINEL
                           ? site->alt.proto_read : NULL;
    JSObject *old_holder = entry ? entry->holder : NULL;
    if (!entry) {
        entry = js_malloc_rt(rt, sizeof(*entry));
        if (!entry)
            return;
    }
    JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
    JSShape *old_shape = site->shape;
    site->shape = js_dup_shape(receiver->shape);
    site->prop_offset = offset;
    entry->holder = holder;
    entry->epoch = epoch;
    site->alt.proto_read = entry;
    site->secondary_offset = RDI_PROTO_SENTINEL;
    REF_COUNT(W_REF_FILL);
    js_free_shape_null(rt, old_shape);
    if (old_holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, old_holder));
}
