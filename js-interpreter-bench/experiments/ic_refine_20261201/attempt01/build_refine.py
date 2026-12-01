"""Generate independent refinements from manifest-verified SPARSE."""
import argparse
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
EXPS = HERE.parents[1]
sys.path.insert(0, str(EXPS/'ic_ideas456_20261130/attempt01'))
import build_ideas as ideas

common = ideas.common
once = common.once
epoch = ideas.epoch
LABELS = ('SPARSE', 'TYPED_ONLY', 'PTR_MRU24', 'PROTO_SLIM', 'STORE_PTR')


def line(s, needle, replacement, is_macro=False):
    old = [l for l in s.splitlines(keepends=True) if needle in l]
    assert len(old) == 1, needle
    new = ''.join(x.ljust(78) + '\\\n' if is_macro else x+'\n' for x in replacement)
    return once(s, old[0], new)


def typed(d):
    q = d['quickjs.c']
    q = once(q,'#include "four_runtime.inc"', '#include "four_runtime.inc"\n#include "typed.inc"')
    d['typed.inc'] = (HERE/'typed.inc').read_text()
    defs = []
    for op, npop, got in [('get',2,1), ('put',3,0)]:
        prefix = f'        CASE(OP_{op}_array_el):'
        code = ''
        for kind, ctype, array, expr in [
            ('u8','UINT8','uint8','JS_NewInt32(ctx, p->u.array.u.uint8_ptr[i])'),
            ('i32','INT32','int32','JS_NewInt32(ctx, p->u.array.u.int32_ptr[i])'),
            ('f64','FLOAT64','double','__JS_NewFloat64(ctx, p->u.array.u.double_ptr[i])'),
        ]:
            name = f'typed_{op}_{kind}'
            defs.append(f'DEF({name},1,{npop},{got},none)')
            code += f'''        CASE(OP_{name}):
            {{
                JSValue obj = sp[-{npop}], key = sp[-{npop-1}];
                if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT && JS_VALUE_GET_TAG(key) == JS_TAG_INT) {{
                    JSObject *p = JS_VALUE_GET_OBJ(obj);
                    uint32_t i = JS_VALUE_GET_INT(key);
                    if (p->class_id == JS_CLASS_{ctype}_ARRAY && i < (uint32_t)p->u.array.count) {{
'''
            if op == 'get':
                code += f'''                        JSValue result = {expr};
                        JS_FreeValue(ctx, obj);
                        sp[-2] = result;
                        --sp;
                        REF_COUNT(W_REF_HIT);
                        BREAK;
'''
            else:
                member = f'p->u.array.u.{array}_ptr[i]'
                if kind == 'f64':
                    code += f'''                        if (JS_VALUE_GET_NORM_TAG(sp[-1]) == JS_TAG_FLOAT64)
                            {member} = JS_VALUE_GET_FLOAT64(sp[-1]);
                        else if (JS_VALUE_GET_TAG(sp[-1]) == JS_TAG_INT)
                            {member} = JS_VALUE_GET_INT(sp[-1]);
                        else
                            goto typed_put_fallback;
'''
                else:
                    code += f'''                        if (JS_VALUE_GET_TAG(sp[-1]) != JS_TAG_INT)
                            goto typed_put_fallback;
                        {member} = JS_VALUE_GET_INT(sp[-1]);
'''
                code += '''                        JS_FreeValue(ctx, obj);
                        sp -= 3;
                        REF_COUNT(W_REF_WRITE);
                        BREAK;
'''
            code += f'''                    }}
                }}
                goto typed_{op}_fallback;
            }}
'''
        q = once(q,prefix,code+prefix+f'\n        typed_{op}_fallback:')
    ideas.add_opcodes(d,'\n'.join(defs))
    q = once(q,'        [ OP_COUNT ... 255 ] = &&case_default',
             '#if !SHORT_OPCODES\n        [ OP_COUNT ... 255 ] = &&case_default\n#endif')
    get_macro = ideas.block(q, '#define GET_ARRAY_EL_INLINE', '        CASE(OP_typed_get_u8):')
    q = once(q, get_macro, line(get_macro, 'name ## _slow_path:', [
        '                    name ## _slow_path:',
        '                    if (!keep && opcode == OP_get_array_el &&',
        '                        JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT &&',
        '                        JS_VALUE_GET_OBJ(obj)->class_id != JS_CLASS_ARRAY)',
        '                        typed_train(b, pc, obj, prop, OP_typed_get_u8);',
    ],True))
    q = once(q,'                put_array_el_slow_path:',
             '''                put_array_el_slow_path:
                    if (opcode == OP_put_array_el && JS_VALUE_GET_TAG(sp[-3]) == JS_TAG_OBJECT &&
                        JS_VALUE_GET_OBJ(sp[-3])->class_id != JS_CLASS_ARRAY)
                        typed_train(b, pc, sp[-3], sp[-2], OP_typed_put_u8);''')
    a='        if (op == OP_v6_get_loc0) { op = OP_get_loc0; bc_buf[pos] = op; }'
    q = once(q,a,'''        if (op >= OP_typed_get_u8 && op <= OP_typed_get_f64)
            bc_buf[pos] = op = OP_get_array_el;
        if (op >= OP_typed_put_u8 && op <= OP_typed_put_f64)
            bc_buf[pos] = op = OP_put_array_el;
'''+a)
    a='        if (op == OP_four_ctor || op == OP_get_field_rdi || op == OP_get_field2_rdi ||'
    q = once(q,a,'''        if ((op >= OP_typed_get_u8 && op <= OP_typed_put_f64) ||
            op == OP_four_ctor || op == OP_get_field_rdi || op == OP_get_field2_rdi ||''')
    d['quickjs.c'] = q


def pointer(d):
    h = d['read_ic_types.h']
    h = once(h,'    uint32_t prop_offset;\n    JSAtom atom;',
            '    uint16_t prop_offset, secondary_offset;\n    JSAtom atom;')
    d['read_ic_types.h'] = once(h,'} ReadICSite;\n#elif', '} ReadICSite;\n'
             '_Static_assert(sizeof(ReadICSite) == 24, "shared alternate slot");\n#elif')
    r = d['read_ic_runtime.inc']
    r = once(r,'static void v6_proto_update(', '#include "pointer.inc"\n\nstatic void v6_proto_update(')
    r = once(r,'    s->holder_shape = NULL;','    s->holder_shape = NULL;\n    s->secondary_offset = 0;')
    r = once(r,'    s->holder_shape = holder;','    s->holder_shape = holder;\n    s->secondary_offset = UINT16_MAX;')
    d['read_ic_runtime.inc'] = r
    d['pointer.inc'] = (HERE/'pointer.inc').read_text()
    r = d['read_ic_opcodes.inc']
    r = line(r,'origin->shape->is_hashed && p->shape->is_hashed)',[
        '                            origin->shape->is_hashed && p->shape->is_hashed &&',
        '                            pr - p->prop < UINT16_MAX)',
    ],True)
    anchor = next(l for l in r.splitlines(keepends=True) if 'RDI_COUNT(shape_misses);' in l)
    r = once(r,anchor, ''.join(x.ljust(78)+'\\\n' for x in [
        '                if (!keep && site->holder_shape == p->shape) {',
        '                    offset = rdi_promote(site);',
        '                    val = JS_DupValue(ctx, p->prop[offset].u.value);',
        '                    goto name ## _done;',
        '                }',
    ])+anchor)
    r = line(r,'rdi_update(ctx, site,',[
        '                        if (pr - p->prop < UINT16_MAX) {',
        '                            if (keep) {',
        '                                rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
        '                            } else {',
        '                                rdi_update_own(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
        '                            }',
        '                        }',
    ],True)
    d['read_ic_opcodes.inc'] = r
    q = once(d['quickjs.c'],'site->shape == p->shape && !site->holder_shape)',
             'site->shape == p->shape && site->secondary_offset != UINT16_MAX)')
    d['quickjs.c'] = q


def restore(q, base, start, end):
    return once(q,ideas.block(q,start,end),ideas.block(base,start,end))


def remove_shape_id(q, base):
    q = once(q,'    uint32_t next_shape_id;\n','')
    q = once(q,'    uint32_t shape_id; /* valid only for a published hashed layout */\n','')
    q = once(q,ideas.block(q,'/* Zero is an empty IC slot.', '#include "proto_epoch.inc"'),
             ideas.block(base,'static void js_shape_hash_link(', '/* create a new empty shape with prototype'))
    q = restore(q,base,'static int add_shape_property(', '/* find a hashed empty shape matching the prototype.')
    assert q.count('    sh->shape_id = SHAPE_ID_UNCACHEABLE;\n') == 2
    q = q.replace('    sh->shape_id = SHAPE_ID_UNCACHEABLE;\n','')
    assert q.count('    assert(sh->shape_id == SHAPE_ID_UNCACHEABLE);\n') == 2
    return q.replace('    assert(sh->shape_id == SHAPE_ID_UNCACHEABLE);\n','')


def proto(d, base):
    _, compact = ideas.single.sources('release')
    epoch.edit_engine(compact)
    original = base['quickjs.c']
    q = remove_shape_id(compact['quickjs.c'],original)
    for a,b in [('#define V6_PREPARED_BORROW(slot)', '#if !DIRECT_DISPATCH'),
                ('        CASE(OP_put_field_shared):', '        CASE(OP_put_field):')]:
        q = restore(q,original,a,b)
    start='            for (uint32_t ri = 0; ri < b->read_ic_count; ri++)'
    end='            for(uint32_t fi=0;'
    q = once(q,ideas.block(q,start,end),'''            for (uint32_t ri = 0; ri < b->read_ic_count; ri++) {
                ReadICSite *s = &b->read_ic_sites[ri];
                if (s->shape)
                    mark_func(rt, &s->shape->header);
                if (s->proto_read)
                    mark_func(rt, &s->proto_read->holder->header);
            }
''')
    q = once(q,'site->shape == p->shape && !site->holder_shape)',
              'site->shape == p->shape && !site->proto_read)')
    d['quickjs.c'] = q
    d['proto_epoch.inc'] = compact['proto_epoch.inc']
    d['read_ic_types.h'] = once(d['read_ic_types.h'],'    JSShape *holder_shape;',
                               '    struct ProtoRead *proto_read;')
    r = d['read_ic_runtime.inc']
    r = once(r,'static force_inline uint32_t rdi_probe','#include "proto.inc"\n\nstatic force_inline uint32_t rdi_probe')
    r = once(r,ideas.block(r,'static void v6_proto_update(','static void rdi_free('),'')
    r = once(r,'JSShape *old = s->shape, *old_holder = s->holder_shape;',
              'JSShape *old = s->shape;\n    ProtoRead *old_holder = s->proto_read;')
    r = once(r,'s->holder_shape = NULL;', 's->proto_read = NULL;')
    r = once(r,'js_free_shape_null(ctx->rt, old_holder);','proto_read_free(ctx->rt, old_holder);')
    r = once(r,'js_free_shape_null(rt, s->holder_shape);','proto_read_free(rt, s->proto_read);')
    d['read_ic_runtime.inc'] = r
    d['proto.inc'] = (HERE/'proto.inc').read_text()
    r = d['read_ic_opcodes.inc']
    r = once(r,'if (keep && site->holder_shape)', 'if (keep && site->proto_read)')
    a = '                    JSObject *holder ='
    b = '                        val = JS_DupValue(ctx, holder->prop'
    r = once(r,ideas.block(r,a,b),''.join(x.ljust(78)+'\\\n' for x in [
        '                    ProtoRead *entry = site->proto_read;',
        '                    JSObject *holder = entry->holder;',
        '                    if (site->shape == p->shape &&',
        '                        entry->epoch == ctx->rt->proto_epoch[site->atom & 63]) {',
        '                        REF_COUNT(W_REF_HIT);',
    ]))
    a='                        if (keep && p == origin->shape->proto'
    end=r.index('\n                    }',r.index(a))+1
    r=r[:r.index(a)]+''.join(x.ljust(78)+'\\\n' for x in [
        '                        if (keep)',
        '                            v6_proto_update(ctx, site, origin, p, pr - p->prop);',
    ])+r[end:]
    d['read_ic_opcodes.inc'] = r
    epoch.edit_constructor(d)


def store(d,base):
    build_dir = ideas.HERE
    try:
        ideas.HERE = EXPS/'ic_ideas456_20261130/attempt01'
        ideas.store(d,base)
    finally:
        ideas.HERE = build_dir
    q = remove_shape_id(d['quickjs.c'],base['quickjs.c'])
    d['edge_strong_helpers.inc'] = base['edge_strong_helpers.inc']
    q = once(q,'                if (s->to) mark_func(rt, &s->to->header);',
             '                if (s->from) mark_func(rt, &s->from->header);\n'
             '                if (s->to) mark_func(rt, &s->to->header);')
    a='                XIC_COUNT(W_IC_FALLBACK);'
    q = once(q,a,'''                if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT) {
                    JSProperty *pr;
                    JSShapeProperty *desc = find_own_property(&pr, JS_VALUE_GET_OBJ(obj), site->atom);
                    if (desc && (desc->flags & (JS_PROP_TMASK | JS_PROP_WRITABLE | JS_PROP_LENGTH)) == JS_PROP_WRITABLE) {
                        set_value(ctx, &pr->u.value, sp[-1]);
                        JS_FreeValue(ctx, obj); sp -= 2; BREAK;
                    }
                }
'''+a)
    d['quickjs.c'] = q
    d['store_transition_types.h'] = once(d['store_transition_types.h'],
        '    JSShape *to;\n    JSAtom atom;\n    uint32_t src_id, offset, epoch;',
        '    JSShape *to, *from;\n    JSAtom atom;\n    uint32_t offset, epoch;').replace('== 24','== 32')
    r = d['store_transition_runtime.inc']
    r = once(r,'from->shape_id == SHAPE_ID_UNCACHEABLE', '!from->is_hashed')
    r = once(r,'js_dup_shape(to), atom, from->shape_id, from->prop_count, epoch',
               'js_dup_shape(to), js_dup_shape(from), atom, from->prop_count, epoch')
    a='    if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !p->extensible ||\n        !to || old->shape_id != s->src_id || old->prop_size < to->prop_size)'
    r = once(r,a,'''    if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !to)
        return FALSE;
    if (old == to) {
        set_value(ctx, &p->prop[s->offset].u.value, val);
        REF_COUNT(W_REF_HIT);
        return TRUE;
    }
    if (!p->extensible || old != s->from || old->prop_size < to->prop_size)''')
    r = once(r,'            JSShape *old = site->to;', '            JSShape *old = site->to, *old_from = site->from;')
    r = once(r,'            js_free_shape_null(ctx->rt, old);','            js_free_shape_null(ctx->rt, old);\n'
               '            js_free_shape_null(ctx->rt, old_from);')
    r = once(r,'            js_free_shape(ctx->rt, o.learned.to);',
             '            js_free_shape(ctx->rt, o.learned.to);\n            js_free_shape(ctx->rt, o.learned.from);')
    r = once(r,'        js_free_shape_null(rt, s->to);','        js_free_shape_null(rt, s->to);\n'
             '        js_free_shape_null(rt, s->from);')
    d['store_transition_runtime.inc'] = r


def instrument(d,label,base):
    op = d['read_ic_opcodes.inc']
    # The established script expects the original update macros. Reapply the
    # shared probes to the two candidates with different update macros.
    custom_read = label in ('PTR_MRU24', 'PROTO_SLIM')
    if custom_read:
        d['read_ic_opcodes.inc'] = base['read_ic_opcodes.inc']
    ideas.single.dual.parent_build.counters(d,label)
    ideas.single.dual.extra_counts.apply(d,label)
    if custom_read:
        for token, counter in [
            ('RDI_QUERY();', 'keep ? W_RDI2_ENTER : W_RDI_ENTER'),
            ('val = JS_DupValue(ctx, holder->prop', 'W_RDI2_PROTO'),
            ('RDI_COUNT(hits);', 'keep ? W_RDI2_OWN : W_RDI_OWN'),
            ('RDI_COUNT(fallback);', 'keep ? W_RDI2_FALLBACK : W_RDI_FALLBACK'),
            ('prs = find_own_property(&pr, p, atom);', 'W_FIND_OWN'),
        ]:
            key = next(l for l in op.splitlines(keepends=True) if token in l)
            probe = ('if (!keep) ' if counter=='W_FIND_OWN' else '')+f'WB_ADD({counter});'
            indent = key[:len(key)-len(key.lstrip())]
            op = once(op,key,(indent+probe).ljust(78)+'\\\n'+key)
        if label=='PTR_MRU24':
            op = once(op,'                    offset = rdi_promote(site);',
                      '                    WB_ADD(W_SECOND_HIT); \\\n'
                      '                    offset = rdi_promote(site);')
        d['read_ic_opcodes.inc'] = op
    if label=='PROTO_SLIM':
        r=d['four_runtime.inc']
        r=once(r,'    if (plan->proto_epoch == epoch)\n        return TRUE;',
               '    if (plan->proto_epoch == epoch) { REF_COUNT(W_REF_TICKET); return TRUE; }')
        d['four_runtime.inc']=r
    wb=d['whitebox.inc']
    wb=once(wb,'W_FIND_OWN, W_COUNT',
        'W_FIND_OWN, W_REF_SIDE, W_REF_TICKET, W_REF_FILL, W_REF_HIT, W_REF_WRITE, W_IC_CANDIDATE, W_IC_FILL, W_IC_HIT, W_IC_INVALIDATE, W_IC_WRITE, W_IC_FALLBACK, W_COUNT')
    d['whitebox.inc']=once(wb,'"own_descriptor_queries"\n',
        '"own_descriptor_queries", "ref_side", "ref_ticket", "ref_fill", "ref_hit", "ref_write", "ic_candidate", "ic_fill", "ic_hit", "ic_invalidate", "ic_write", "ic_fallback"\n')


def sources(label, mode):
    base=common.base('SPARSE')
    d=base.copy()
    if label=='TYPED_ONLY': typed(d)
    if label=='PTR_MRU24': pointer(d)
    if label=='PROTO_SLIM': proto(d,base)
    if label=='STORE_PTR': store(d,base)
    if mode=='counts':
        instrument(d,label,base)
    if label!='SPARSE' or mode=='counts':
        flags=('#define REF_COUNT(i) WB_ADD(i)\n#define XIC_COUNT(i) WB_ADD(i)\n' if mode=='counts'
            else '#define REF_COUNT(i) ((void)0)\n#define XIC_COUNT(i) ((void)0)\n')
        d['quickjs.c']=once(d['quickjs.c'],'#include "read_ic_runtime.inc"',flags+'#include "read_ic_runtime.inc"')
    return base,d


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modes', nargs='+', choices=['release','counts','sanitize'])
    args=parser.parse_args()
    ideas.HERE,ideas.sources=HERE,sources
    for mode in args.modes:
        for label in LABELS:
            if label=='SPARSE' and mode=='sanitize':
                continue
            ideas.build(label,mode)
