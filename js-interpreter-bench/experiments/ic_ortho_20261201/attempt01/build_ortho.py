"""Build three combinations and the independently aligned controls."""
import argparse
import os
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
EXPS = HERE.parents[1]
REFINE = EXPS / 'ic_refine_20261201/attempt01'
sys.path.insert(0, str(REFINE))
import build_refine as ref

common, ideas, once = ref.common, ref.ideas, ref.once
LABELS = ('SPARSE', 'ORTHO_3', 'ORTHO_3_INIT', 'ORTHO_3_STORE')
ALIGNED = ('SPARSE_ALIGN64', 'ORTHO_3_INIT_ALIGN64')
ALIGN_FLAGS = '-falign-functions=64 -falign-jumps=32 -falign-loops=32'


def replace_block(code, start, end, replacement):
    return once(code, ideas.block(code, start, end), replacement)


def combine_read(d):
    h = d['read_ic_types.h']
    start = h.index('#if RDI_CAPACITY')
    end = h.index('typedef struct RDIFunctionDiag', start)
    d['read_ic_types.h'] = h[:start] + '''#define RDI_PROTO_SENTINEL UINT16_MAX
typedef struct ReadICSite {
    JSShape *shape;
    union {
        JSShape *secondary_shape;
        struct ProtoRead *proto_read;
    } alt;
    uint16_t prop_offset, secondary_offset;
    JSAtom atom;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 24, "unified read record");

''' + h[end:]
    q = d['quickjs.c']
    q = once(q, '''                if (s->proto_read)
                    mark_func(rt, &s->proto_read->holder->header);''', '''                if (s->secondary_offset == RDI_PROTO_SENTINEL)
                    mark_func(rt, &s->alt.proto_read->holder->header);
                else if (s->alt.secondary_shape)
                    mark_func(rt, &s->alt.secondary_shape->header);''')
    d['quickjs.c'] = once(q, '!site->proto_read)', 'site->secondary_offset != RDI_PROTO_SENTINEL)')

    d['pointer.inc'] = (REFINE/'pointer.inc').read_text().replace('->holder_shape', '->alt.secondary_shape')
    p = d['proto.inc']
    p = once(p, '    ProtoRead *entry = site->proto_read;', '''    ProtoRead *entry = site->secondary_offset == RDI_PROTO_SENTINEL
                           ? site->alt.proto_read : NULL;''')
    p = once(p, '    site->proto_read = entry;', '''    site->alt.proto_read = entry;
    site->secondary_offset = RDI_PROTO_SENTINEL;''')
    d['proto.inc'] = p
    r = d['read_ic_runtime.inc']
    r = once(r, '    ProtoRead *old_holder = s->proto_read;',
             '''    ProtoRead *old_holder = s->secondary_offset == RDI_PROTO_SENTINEL
                                ? s->alt.proto_read : NULL;''')
    r = once(r, '    s->proto_read = NULL;', '    s->alt.secondary_shape = NULL;\n    s->secondary_offset = 0;')
    r = once(r, 'static void rdi_free(', '#include "pointer.inc"\n\nstatic void rdi_free(')
    start = '        JS_FreeAtomRT(rt, s->atom);\n'
    r = replace_block(r, start, '    }\n#ifdef READ_IC_DIAGNOSTIC', start + '''        if (s->secondary_offset == RDI_PROTO_SENTINEL)
            proto_read_free(rt, s->alt.proto_read);
        else
            js_free_shape_null(rt, s->alt.secondary_shape);
        js_free_shape_null(rt, s->shape);
''')
    d['read_ic_runtime.inc'] = r

    o = d['read_ic_opcodes.inc']
    def lines(source):
        return ''.join(l.ljust(82)+'\\\n' for l in source.splitlines())
    o = replace_block(o, '                if (keep &&', '                    offset = UINT32_MAX;', lines('''                if (keep && site->secondary_offset == RDI_PROTO_SENTINEL) {
                    if (site->shape == p->shape) {
                        ProtoRead *entry = site->alt.proto_read;
                        if (entry->epoch == ctx->rt->proto_epoch[site->atom & 63]) {
                            JSObject *holder = entry->holder;
                            REF_COUNT(W_REF_HIT);
                            val = JS_DupValue(ctx, holder->prop[site->prop_offset].u.value);
                            goto name ## _done;
                        }
                    }'''))
    miss = next(l for l in o.splitlines(True) if 'RDI_COUNT(shape_misses);' in l)
    o = once(o, miss, lines('''                if (!keep && site->alt.secondary_shape == p->shape) {
                    offset = rdi_promote(site);
                    val = JS_DupValue(ctx, p->prop[offset].u.value);
                    goto name ## _done;
                }''') + miss)
    o = ref.line(o, '                        if (keep)', ['                        if (keep && pr - p->prop < RDI_PROTO_SENTINEL)'], True)
    o = ref.line(o, 'rdi_update(ctx, site,', [
        '                        if (pr - p->prop < RDI_PROTO_SENTINEL) {',
        '                            if (keep) {',
        '                                rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
        '                            } else {',
        '                                rdi_update_own(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
        '                            }',
        '                        }',
    ], True)
    d['read_ic_opcodes.inc'] = o


def typed(d):
    ref.typed(d)
    q = d['quickjs.c']
    # Reuse four bytes of existing padding. Only generic slow training
    # consults the per-function no-retrain filter.
    q = once(q, '    uint32_t four_count;', '    uint32_t four_count;\n    uint32_t typed_disabled;')
    q = once(q, '} JSFunctionBytecode;', '''} JSFunctionBytecode;
_Static_assert(offsetof(JSFunctionBytecode, typed_disabled) + sizeof(uint32_t) ==
               offsetof(JSFunctionBytecode, debug), "use bytecode header padding");
''')
    for op, arity in [('get', 2), ('put', 3)]:
        for kind, name in [('u8', 'UINT8'), ('i32', 'INT32'), ('f64', 'FLOAT64')]:
            prefix = f'        CASE(OP_typed_{op}_{kind}):'
            start = q.index(prefix)
            end = q.index(f'                goto typed_{op}_fallback;\n            }}', start)
            code = q[start:end]
            code = once(code, f'                JSValue obj = sp[-{arity}], key = sp[-{arity-1}];\n',
                        f'''                JSValue obj = sp[-{arity}], key = sp[-{arity-1}];
                if (JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT ||
                    JS_VALUE_GET_OBJ(obj)->class_id != JS_CLASS_{name}_ARRAY) {{
                    typed_deopt(b, pc, OP_{op}_array_el);
                    goto typed_{op}_fallback;
                }}
''')
            code = once(code, 'if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT && JS_VALUE_GET_TAG(key) == JS_TAG_INT)',
                        'if (JS_VALUE_GET_TAG(key) == JS_TAG_INT)')
            code = once(code, f'p->class_id == JS_CLASS_{name}_ARRAY && i <', 'i <')
            q = q[:start]+code+q[end:]
    d['quickjs.c'] = q
    helper = d['typed.inc']
    helper = once(helper, 'static force_inline void typed_train',
                 '''static inline uint32_t typed_disabled_mask(const JSFunctionBytecode *b,
                                           const uint8_t *pc)
{
    uint32_t pos = pc - b->byte_code_buf - 1;
    return UINT32_C(1) << ((pos * UINT32_C(2654435761)) >> 27);
}

static no_inline void typed_deopt(JSFunctionBytecode *b, const uint8_t *pc, uint8_t op)
{
    b->typed_disabled |= typed_disabled_mask(b, pc);
    b->byte_code_buf[pc - b->byte_code_buf - 1] = op;
    REF_COUNT(W_REF_DEOPT);
}

static no_inline void typed_train''')
    d['typed.inc'] = once(helper, '    JSObject *p = JS_VALUE_GET_OBJ(obj);',
        '''    if (b->typed_disabled && (b->typed_disabled & typed_disabled_mask(b, pc)))
        return;
    JSObject *p = JS_VALUE_GET_OBJ(obj);''')


def init_free(d):
    q = d['quickjs.c']
    q = once(q, 'if(fs->initial)mark_func(rt,&fs->initial->header);', '')
    d['quickjs.c'] = once(q, 'js_free_shape_null(rt,fs->initial);', '')
    r = d['four_runtime.inc']
    for old, new in [
        ('JSShape *initial,*final;', 'JSShape *final;'),
        (' || !find_hashed_shape_proto(ctx->rt,proto)', ''),
        ('    JSShape*initial=find_hashed_shape_proto(ctx->rt,proto);if(!initial)return;\n', ''),
        ('JSShape*oldinitial=s->initial,*oldfinal=s->final;', 'JSShape*oldfinal=s->final;'),
        ('s->initial=js_dup_shape(initial);', ''),
        ('js_free_shape_null(ctx->rt,oldinitial);', ''),
    ]:
        r = once(r, old, new)
    d['four_runtime.inc'] = r


def store(d, base):
    standalone = base.copy()
    ref.store(standalone, base)
    h = d['quickjs-opcode.h']
    typed_reject = '        if ((op >= OP_typed_get_u8 && op <= OP_typed_put_f64) ||\n'
    d['quickjs.c'] = once(d['quickjs.c'], typed_reject+'            op == OP_four_ctor ||',
                          '        if (op == OP_four_ctor ||')
    ideas.old_store.transform(d)
    d['quickjs-opcode.h'] = h
    for name in ('store_transition_types.h', 'store_transition_runtime.inc', 'store_transition_prepare.inc'):
        d[name] = standalone[name]
    q = d['quickjs.c']
    for anchor in ['                for (int j = 0; j < s->depth; j++) mark_func(rt, &s->chain[j]->header);\n',
                   '    if (observation) ST_EVENT(observation->diag, add_calls);\n',
                   '        if (observation) ST_EVENT(observation->diag, own_existing_slow);\n',
                   '            if (observation) ST_EVENT(observation->diag, new_own);\n']:
        q = once(q, anchor, '')
    a, b = '        CASE(OP_put_field_sti):', '        CASE(OP_put_field):'
    source = ideas.block(standalone['quickjs.c'], a, b)
    handler = source[source.index('            {')+len('            {\n'):source.rindex('            }')].rstrip()+'\n'
    handler = once(handler, 'get_u32(pc)', 'operand & ~ST_OPERAND_TAG')
    handler = once(handler, '                    JSProperty *pr;\n                    JSShapeProperty *desc = find_own_property(&pr, JS_VALUE_GET_OBJ(obj), site->atom);',
        '''                    JSObject *p = JS_VALUE_GET_OBJ(obj);
                    JSProperty *pr;
                    JSShapeProperty *desc = find_own_property(&pr, p, site->atom);''')
    handler = once(handler, '                        set_value(ctx, &pr->u.value, sp[-1]);', '''                        if (!site->to && p->class_id == JS_CLASS_OBJECT &&
                            !p->is_exotic && p->shape->is_hashed) {
                            site->to = js_dup_shape(p->shape);
                            site->offset = pr - p->prop;
                            XIC_COUNT(W_IC_OWN_FILL);
                        }
                        set_value(ctx, &pr->u.value, sp[-1]);''')
    q = replace_block(q, a, b, '')
    anchor = '        CASE(OP_put_field_shared):\n            {\n'
    q = once(q, anchor, anchor + '''                uint32_t operand = get_u32(pc);
                if (operand & ST_OPERAND_TAG) {
                    goto put_field_store;
                }
''')
    q = once(q, 'ReadICSite *site = (ReadICSite *)(pc + get_u32(pc));',
                'ReadICSite *site = (ReadICSite *)(pc + operand);')
    q = once(q, b, '''        put_field_store:
            {
                uint32_t operand = get_u32(pc);
'''+''.join('    '+l+'\n' for l in handler.splitlines())+'''            }
            BREAK;

'''+b)
    q = once(q, 'if (op == OP_put_field_sti) {\n            StoreSite *site = &b->store_sites[get_u32(bc_buf+pos+1)];', '''if (op == OP_put_field_shared && (get_u32(bc_buf+pos+1) & ST_OPERAND_TAG)) {
            StoreSite *site = &b->store_sites[get_u32(bc_buf+pos+1) & ~ST_OPERAND_TAG];''')
    q = once(q, 'if (op == OP_put_field_sti ||',
        'if ((op >= OP_typed_get_u8 && op <= OP_typed_put_f64) ||\n'
        '            op == OP_put_field_shared ||')
    d['quickjs.c'] = q
    d['read_ic_prepare.inc'] = once(d['read_ic_prepare.inc'], 'total > UINT32_MAX', 'total >= ST_OPERAND_TAG')
    d['store_transition_types.h'] = '#define ST_OPERAND_TAG (UINT32_C(1) << 31)\n' + d['store_transition_types.h']
    d['store_transition_prepare.inc'] = once(d['store_transition_prepare.inc'],
        '*pc = OP_put_field_sti; put_u32(pc + 1, index++);',
        '*pc = OP_put_field_shared; put_u32(pc + 1, ST_OPERAND_TAG | index++);')
    r = d['store_transition_runtime.inc']
    r = replace_block(r, '/* Learned', 'static BOOL st_chain', '''/* A write site owns either a transition (from and to) or an overwrite
   (to only). The current value is always supplied by the stack. */
''')
    r = once(r, 'if (p->class_id != JS_CLASS_OBJECT || p->is_exotic || !to)\n        return FALSE;\n    if (old == to) {',
        'if (old == to && p->class_id == JS_CLASS_OBJECT && !p->is_exotic) {')
    r = once(r, '    if (!p->extensible || old != s->from || old->prop_size < to->prop_size)',
        '''    if (old != s->from || !p->extensible || p->class_id != JS_CLASS_OBJECT ||
        p->is_exotic || old->prop_size < to->prop_size)''')
    d['store_transition_runtime.inc'] = once(r, 'REF_COUNT(W_REF_HIT);', 'XIC_COUNT(W_IC_OVERWRITE);')


def sources(label, mode):
    label = label.removesuffix('_ALIGN64')
    base = common.base('SPARSE')
    d = base.copy()
    if label != 'SPARSE':
        ref.proto(d, base)
        combine_read(d)
        typed(d)
        if label != 'ORTHO_3':
            init_free(d)
        if label == 'ORTHO_3_STORE':
            store(d, base)
    if mode == 'counts':
        kind = 'SPARSE' if label == 'SPARSE' else 'PTR_MRU24'
        ref.instrument(d, kind, base)
        if label != 'SPARSE':
            d['read_ic_opcodes.inc'] = once(d['read_ic_opcodes.inc'], 'REF_COUNT(W_REF_HIT);', 'REF_COUNT(W_ORTHO_PROTO);')
            d['four_runtime.inc'] = once(d['four_runtime.inc'],
                '    if (plan->proto_epoch == epoch)\n        return TRUE;',
                '    if (plan->proto_epoch == epoch) { REF_COUNT(W_REF_TICKET); return TRUE; }')
        ask = 'int fast=four_ctor_try(ctx,s,call_argv[-2],call_argv[-1],call_argv,&ret_val);'
        d['quickjs.c'] = once(d['quickjs.c'], ask, ask+'\n                if (fast > 0) WB_ADD(W_ORTHO_CTOR);')
        wb = d['whitebox.inc']
        wb = once(wb, 'W_IC_FALLBACK, W_COUNT', 'W_IC_FALLBACK, W_REF_DEOPT, W_IC_OWN_FILL, W_ORTHO_PROTO, W_IC_OVERWRITE, W_ORTHO_CTOR, W_COUNT')
        d['whitebox.inc'] = once(wb, '"ic_fallback"\n', '"ic_fallback", "typed_deopt", "store_own_fill", "proto_read_hits", "store_overwrite_hits", "ctor_fast"\n')
    if mode == 'counts' or label != 'SPARSE':
        body = 'WB_ADD(i)' if mode == 'counts' else '((void)0)'
        d['quickjs.c'] = once(d['quickjs.c'], '#include "read_ic_runtime.inc"',
            '#define REF_COUNT(i) '+body+'\n#define XIC_COUNT(i) '+body+'\n#include "read_ic_runtime.inc"')
    return base, d


def build(label, mode):
    if label not in ALIGNED:
        ideas.build(label, mode)
        return
    # Apply the same flags to both controls and preserve the shared source.
    _, d = sources(label, mode)
    out = HERE/label/'builds'
    work = out/'work'/mode
    stamp = out/f'{mode}.json'
    if stamp.exists():
        import json
        m = json.loads(stamp.read_text())
        assert common.sha(work/'qjs') == m['binary_sha256']
        assert all((work/n).read_text() == s for n,s in d.items())
        return
    for name, contents in d.items():
        path = work/name
        path.parent.mkdir(exist_ok=True, parents=True)
        path.write_text(contents)
    cmd = ['make', '-j2', '-o', 'repl.c', 'qjs', 'qjsc',
           'CFLAGS_OPT=$(CFLAGS) -O2 '+ALIGN_FLAGS]
    with (out/f'{mode}.log').open('w') as log:
        subprocess.run(cmd, cwd=work, env=common.ENV, stdout=log, stderr=subprocess.STDOUT, check=True)
    common.save(stamp, dict(binary=str(work/'qjs'), binary_sha256=common.sha(work/'qjs'),
                           command=cmd, sources={n:common.sha(work/n) for n in d},
                           compiler=subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]))
    print('BUILD_PASS', label, mode, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modes', nargs='+', choices=['release', 'counts', 'sanitize', 'aligned'])
    args = parser.parse_args()
    ideas.HERE, ideas.sources = HERE, sources
    for mode in args.modes:
        for label in ALIGNED if mode == 'aligned' else LABELS:
            if label == 'SPARSE' and mode == 'sanitize':
                continue
            build(label, 'release' if mode == 'aligned' else mode)
