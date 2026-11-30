"""The sole Release change, applied to manifest-verified frozen SPARSE."""
from common import once


def apply(d):
    types = d['read_ic_types.h']
    types = once(types, '    JSAtom atom;\n} ReadICSite;',
                 '    JSAtom atom;\n'
                 '    JSShape *secondary_shape;\n'
                 '    uint32_t secondary_offset;\n'
                 '} ReadICSite;')
    types = once(types, '#elif RDI_CAPACITY == 4',
                 '_Static_assert(sizeof(ReadICSite) == 40, "two-slot read record");\n'
                 '_Static_assert(offsetof(ReadICSite, shape) == 0 &&\n'
                 '               offsetof(ReadICSite, holder_shape) == 8 &&\n'
                 '               offsetof(ReadICSite, prop_offset) == 16 &&\n'
                 '               offsetof(ReadICSite, atom) == 20,\n'
                 '               "preserve primary field offsets");\n'
                 '#elif RDI_CAPACITY == 4')
    d['read_ic_types.h'] = types
    runtime = d['read_ic_runtime.inc']
    helper = '''/* Only keep=0 own-data reads use the secondary slot. */
static force_inline void rdi_update_own(JSContext *ctx, ReadICSite *s,
                                      JSShape *shape, uint32_t offset RDI_DPARAM)
{
    if (!s->shape || s->holder_shape || s->shape == shape) {
        rdi_update(ctx, s, shape, offset RDI_DARG(d));
        return;
    }
    RDI_COUNT(updates);
    JSShape *old_secondary = s->secondary_shape;
    js_dup_shape(shape);
    /* Transfer the primary reference. Publish before releasing the victim. */
    s->secondary_shape = s->shape;
    s->secondary_offset = s->prop_offset;
    s->shape = shape;
    s->prop_offset = offset;
    js_free_shape_null(ctx->rt, old_secondary);
}

'''
    runtime = once(runtime, 'static void v6_proto_update(', helper + 'static void v6_proto_update(')
    runtime = once(runtime, '        js_free_shape_null(rt, s->shape);',
                   '        js_free_shape_null(rt, s->shape);\n'
                   '        js_free_shape_null(rt, s->secondary_shape);')
    d['read_ic_runtime.inc'] = runtime
    opcodes = d['read_ic_opcodes.inc']
    secondary = [
        '                if (!keep && site->shape && !site->holder_shape &&',
        '                    p->shape->is_hashed) {',
        '                    if (site->secondary_shape == p->shape) {',
        '                        val = JS_DupValue(ctx, p->prop[site->secondary_offset].u.value);',
        '                        goto name ## _done;',
        '                    }',
        '                }',
    ]
    secondary = ''.join(line.ljust(80) + '\\\n' for line in secondary)
    anchor = next(line for line in opcodes.splitlines(True) if 'RDI_COUNT(shape_misses);' in line)
    opcodes = once(opcodes, anchor, anchor + secondary)
    old = next(line for line in opcodes.splitlines(True) if 'rdi_update(ctx, site,' in line)
    new = [
        '                        if (keep)',
        '                            rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
        '                        else',
        '                            rdi_update_own(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
    ]
    opcodes = once(opcodes, old, ''.join(line.ljust(100) + '\\\n' for line in new))
    d['read_ic_opcodes.inc'] = opcodes
    q = d['quickjs.c']
    anchor = '                if (b->read_ic_sites[ri].holder_shape)\n'
    q = once(q, anchor,
             '                if (b->read_ic_sites[ri].secondary_shape)\n'
             '                    mark_func(rt, &b->read_ic_sites[ri].secondary_shape->header);\n'
             + anchor)
    d['quickjs.c'] = q
