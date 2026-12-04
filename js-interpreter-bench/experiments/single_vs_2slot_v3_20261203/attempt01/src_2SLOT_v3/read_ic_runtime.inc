/* Included after upstream find_own_property, with shape helpers available. */
#ifdef READ_IC_DIAGNOSTIC
#include "read_ic_diag.h"
#endif
#include "proto.inc"

static force_inline uint32_t rdi_probe(ReadICSite *s, JSShape *shape RDI_DPARAM)
{
#if RDI_CAPACITY == 1
    RDI_COUNT(comparisons);
    if (s->shape == shape)
        return s->prop_offset;
#else
    unsigned i, first = s->recent;
    RDI_COUNT(comparisons);
    if (s->shape[first] == shape)
        return s->prop_offset[first];
    for (unsigned k = 1; k < 4; k++) {
        i = (first + k) & 3;
        RDI_COUNT(comparisons);
        if (s->shape[i] == shape) {
            s->recent = i;
            return s->prop_offset[i];
        }
    }
#endif
    return UINT32_MAX;
}
static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    JSShape *old = s->shape;
    ProtoRead *old_holder = s->secondary_offset == RDI_PROTO_SENTINEL
                                ? s->alt.proto_read : NULL;
    js_dup_shape(shape);
    s->shape = shape;
    s->alt.secondary_shape = NULL;
    s->secondary_offset = 0;
    s->prop_offset = offset;
    proto_read_free(ctx->rt, old_holder);
    js_free_shape_null(ctx->rt, old);
}
#include "pointer.inc"

static void rdi_free(JSRuntime *rt, JSFunctionBytecode *b)
{
    uint32_t i;
    for (i = 0; i < b->read_ic_count; i++) {
        ReadICSite *s = &b->read_ic_sites[i];
        JS_FreeAtomRT(rt, s->atom);
        if (s->secondary_offset == RDI_PROTO_SENTINEL)
            proto_read_free(rt, s->alt.proto_read);
        else
            js_free_shape_null(rt, s->alt.secondary_shape);
        js_free_shape_null(rt, s->shape);
    }
#ifdef READ_IC_DIAGNOSTIC
    rdi_diag_release(b);
#endif
    if (b->read_ic_sites) {
        js_free_rt(rt, b->byte_code_buf);
        b->byte_code_buf = NULL;
    }
    b->read_ic_sites = NULL;
    b->read_ic_count = 0;
}
