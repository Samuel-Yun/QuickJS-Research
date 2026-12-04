/* Included after upstream find_own_property, with shape helpers available. */
#ifdef READ_IC_DIAGNOSTIC
#include "read_ic_diag.h"
#endif
#include "proto.inc"

static force_inline uint32_t rdi_probe(ReadICSite *s, JSShape *shape RDI_DPARAM)
{
    RDI_COUNT(comparisons);
    if (s->target == (uintptr_t)shape)
        return s->prop_offset;
    return UINT32_MAX;
}

static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    uintptr_t old_slot = s->target;
    assert(((uintptr_t)shape & RDI_PROTO_TAG) == 0);
    js_dup_shape(shape);
    s->target = (uintptr_t)shape;
    s->prop_offset = offset;
    if (old_slot & RDI_PROTO_TAG)
        proto_read_free(ctx->rt, (ProtoRead *)(old_slot & ~RDI_PROTO_TAG));
    else
        js_free_shape_null(ctx->rt, (JSShape *)old_slot);
}
#include "pointer.inc"

static void rdi_free(JSRuntime *rt, JSFunctionBytecode *b)
{
    uint32_t i;
    for (i = 0; i < b->read_ic_count; i++) {
        ReadICSite *s = &b->read_ic_sites[i];
        JS_FreeAtomRT(rt, s->atom);
        uintptr_t slot = s->target;
        if (slot & RDI_PROTO_TAG)
            proto_read_free(rt, (ProtoRead *)(slot & ~RDI_PROTO_TAG));
        else
            js_free_shape_null(rt, (JSShape *)slot);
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
