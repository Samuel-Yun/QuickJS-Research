/* Single-slot own-property update (keep=0 never holds a ProtoRead). */
static force_inline void rdi_update_own(JSContext *ctx, ReadICSite *site,
                                        JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    REF_COUNT(W_REF_FILL);
    JSShape *old = (JSShape *)site->target;
    assert(((uintptr_t)shape & RDI_PROTO_TAG) == 0);
    js_dup_shape(shape);
    site->target = (uintptr_t)shape;
    site->prop_offset = offset;
    js_free_shape_null(ctx->rt, old);
}
