/* Only keep=1 inherited records allocate this entry. */
typedef struct ProtoRead {
    JSShape *shape;
    JSObject *holder;
    uint32_t epoch;
} ProtoRead;

static void proto_read_free(JSRuntime *rt, ProtoRead *entry)
{
    if (entry) {
        JSShape *shape = entry->shape;
        JSObject *holder = entry->holder;
        js_free_rt(rt, entry);
        js_free_shape_null(rt, shape);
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
    uintptr_t old_slot = site->target;
    ProtoRead *entry = (old_slot & RDI_PROTO_TAG)
                           ? (ProtoRead *)(old_slot & ~RDI_PROTO_TAG) : NULL;
    JSShape *old_shape = entry ? entry->shape : (JSShape *)old_slot;
    JSObject *old_holder = entry ? entry->holder : NULL;
    if (!entry) {
        entry = js_malloc_rt(rt, sizeof(*entry));
        if (!entry)
            return;
    }
    assert(((uintptr_t)entry & RDI_PROTO_TAG) == 0);
    JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
    entry->shape = js_dup_shape(receiver->shape);
    entry->holder = holder;
    entry->epoch = epoch;
    site->target = (uintptr_t)entry | RDI_PROTO_TAG;
    site->prop_offset = offset;
    REF_COUNT(W_REF_FILL);
    js_free_shape_null(rt, old_shape);
    if (old_holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, old_holder));
}
