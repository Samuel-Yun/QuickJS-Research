/* Called after both slots miss. Transfer the primary reference to the
   alternate slot. Only insertion/eviction adjusts ownership. */
static force_inline void rdi_update_own(JSContext *ctx, ReadICSite *site,
                                        JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    REF_COUNT(W_REF_FILL);
    JSShape *victim = site->alt.secondary_shape;
    js_dup_shape(shape);
    site->alt.secondary_shape = site->shape;
    site->secondary_offset = site->prop_offset;
    site->shape = shape;
    site->prop_offset = offset;
    js_free_shape_null(ctx->rt, victim);
}

static force_inline uint16_t rdi_promote(ReadICSite *site)
{
    JSShape *old = site->shape;
    uint16_t offset = site->secondary_offset;
    site->shape = site->alt.secondary_shape;
    site->alt.secondary_shape = old;
    site->secondary_offset = site->prop_offset;
    site->prop_offset = offset;
    REF_COUNT(W_REF_SIDE);
    return offset;
}
