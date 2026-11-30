"""Build three independent experiments and emit patches against frozen SPARSE."""
import argparse
import difflib
import importlib.util
import json
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
EXPS = HERE.parents[1]
sys.path.insert(0, str(EXPS/'proto_epoch_ic_20261130/attempt01'))
import build_epoch as epoch

single = epoch.single
common = single.common
once = common.once
ST_OLD = EXPS/'store_transition_ic_20261124/attempt01'
spec = importlib.util.spec_from_file_location('original_store_builder', ST_OLD/'build.py')
old_store = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old_store)
LABELS = ('STORE_EPOCH', 'KEYED_QUICKEN', 'GLOBAL_SLOT')


def block(q, start, end):
    a = q.index(start)
    b = q.index(end, a)
    return q[a:b]


def store(d, base):
    _, compact = single.sources('release')
    epoch.edit_engine(compact)
    q = compact['quickjs.c']
    for a, b in [
        ('#define V6_PREPARED_BORROW(slot)', '#if !DIRECT_DISPATCH'),
        ('        CASE(OP_put_field_shared):', '        CASE(OP_put_field):'),
    ]:
        q = once(q, block(q,a,b), block(base['quickjs.c'],a,b))
    a = '            for (uint32_t ri = 0; ri < b->read_ic_count; ri++)'
    b = '            for(uint32_t fi=0;'
    q = once(q, block(q,a,b), block(base['quickjs.c'],a,b))
    d.update({'quickjs.c': q, 'edge_strong_helpers.inc': compact['edge_strong_helpers.inc'],
              'proto_epoch.inc': compact['proto_epoch.inc']})
    old_store.transform(d, enabled=True, counts=False)
    d['store_transition_types.h'] = '''typedef struct StoreSite {
    JSShape *to;
    JSAtom atom;
    uint32_t src_id, offset, epoch;
} StoreSite;
typedef struct StDiag StDiag;
typedef struct StoreObservation {
    StoreSite learned;
    StoreSite *target;
} StoreObservation;
_Static_assert(sizeof(StoreSite) == 24, "store record size");
'''
    d['store_transition_runtime.inc'] = (HERE/'store_epoch_runtime.inc').read_text()
    src = d['store_transition_prepare.inc']
    for old, new in [
        ('if (plan_recipe(b, &recipe)) { ST_SKIP_CTOR(); return; }', 'if (plan_recipe(b, &recipe)) return;'),
        ('        ST_CODE_COPY(size);\n', ''),
        ('b->store_count = count; ST_PREPARE(count);', 'b->store_count = count;'),
        ('sites[index].atom = get_u32(pc + 1); sites[index].pc = pos;', 'sites[index].atom = get_u32(pc + 1);'),
    ]:
        src = once(src,old,new)
    d['store_transition_prepare.inc'] = src
    q = d['quickjs.c']
    q = once(q,'                if (s->from) mark_func(rt, &s->from->header);\n','')
    q = once(q,'                for (int j = 0; j < s->depth; j++) mark_func(rt, &s->chain[j]->header);\n','')
    q = once(q,'    if (observation) ST_EVENT(observation->diag, add_calls);\n','')
    q = once(q,'        if (observation) ST_EVENT(observation->diag, own_existing_slow);\n','')
    q = once(q,'            if (observation) ST_EVENT(observation->diag, new_own);\n','')
    q = once(q,'''                StDiag *d = ST_POINT(b, site->pc, site->atom, 0);
                ST_EVENT(d, writes); ST_EVENT(d, ordinary_writes);''',
             '                StDiag *d = NULL;\n                XIC_COUNT(W_IC_WRITE);')
    q = once(q,'                ST_EVENT(d, slow_calls);','                XIC_COUNT(W_IC_FALLBACK);')
    d['quickjs.c'] = q


def add_opcodes(d, definitions):
    h = 'DEF(four_ctor,3,0,0,u16)'
    d['quickjs-opcode.h'] = once(d['quickjs-opcode.h'], h, h+'\n'+definitions)


def keyed(d):
    names = []
    defs = []
    q = d['quickjs.c']
    q = once(q, '#include "four_runtime.inc"', '#include "four_runtime.inc"\n#include "keyed_runtime.inc"')
    d['keyed_runtime.inc'] = (HERE/'keyed_runtime.inc').read_text()
    for direction, obj, key, pops in [('get',2,1,2), ('put',3,2,3)]:
        op = f'{direction}_array_el'
        generic = f'keyed_{direction}_generic'
        for suffix, kind in [('dense','KEY_DENSE'), ('typed','KEY_TYPED')]:
            name = f'keyed_{direction}_{suffix}'
            names.append(name)
            defs.append(f'DEF({name},1,{pops},{int(direction=="get")},none)')
            code = f'''        CASE(OP_{name}):
        {name}:
            {{
                JSValue obj = sp[-{obj}];
                if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT) {{
                    JSObject *p = JS_VALUE_GET_OBJ(obj);
                    if (keyed_kind(p) == {kind}) {{
                        if (JS_VALUE_GET_TAG(sp[-{key}]) == JS_TAG_INT) {{
                            uint32_t idx = JS_VALUE_GET_INT(sp[-{key}]);
                            if (idx < (uint32_t)p->u.array.count) {{
'''
            if direction == 'get':
                code += f'''                                JSValue val = keyed_load(ctx, p, idx, {kind});
                                JS_FreeValue(ctx, obj);
                                sp[-2] = val;
                                --sp;
                                XIC_COUNT(W_IC_READ);
                                BREAK;
'''
            else:
                code += f'''                                if (keyed_store(ctx, p, idx, sp[-1], {kind})) {{
                                    JS_FreeValue(ctx, obj);
                                    sp -= 3;
                                    XIC_COUNT(W_IC_WRITE);
                                    BREAK;
                                }}
'''
            code += f'''                            }}
                        }}
                        goto {generic};
                    }}
                }}
                keyed_disable(b, pc, OP_{generic});
                goto {generic};
            }}

'''
            q = once(q, f'        CASE(OP_{op}):', code+f'        CASE(OP_{op}):')
        names.append(generic)
        defs.append(f'DEF({generic},1,{pops},{int(direction=="get")},none)')
        q = once(q, f'        CASE(OP_{op}):', f'''        CASE(OP_{op}):
            {{
                int kind = keyed_train(b, pc, sp[-{obj}], sp[-{key}],
                                       OP_keyed_{direction}_dense, OP_keyed_{direction}_typed);
                if (kind == KEY_DENSE)
                    goto keyed_{direction}_dense;
                if (kind == KEY_TYPED)
                    goto keyed_{direction}_typed;
                goto {generic};
            }}
        CASE(OP_{generic}):
        {generic}:
            XIC_COUNT(W_IC_FALLBACK);''')
    add_opcodes(d, '\n'.join(defs))
    q = once(q,'        [ OP_COUNT ... 255 ] = &&case_default',
             '#if !SHORT_OPCODES\n        [ OP_COUNT ... 255 ] = &&case_default\n#endif')
    for direction in ['get','put']:
        prefix = '        if (op == OP_v6_get_loc0) { op = OP_get_loc0; bc_buf[pos] = op; }'
        cond = ' || '.join('op == OP_'+n for n in names if n.startswith('keyed_'+direction))
        q = once(q,prefix, f'        if ({cond}) {{ op = OP_{direction}_array_el; bc_buf[pos] = op; }}\n'+prefix)
    prefix = '        if (op == OP_four_ctor || op == OP_get_field_rdi || op == OP_get_field2_rdi ||'
    q = once(q,prefix,'        if ((op >= OP_keyed_get_dense && op <= OP_keyed_put_generic) ||\n'
                      '            op == OP_four_ctor || op == OP_get_field_rdi || op == OP_get_field2_rdi ||')
    d['quickjs.c'] = q


def globals_ic(d):
    q = d['quickjs.c']
    fn = epoch.insert_in_function
    q = once(q,'    uint8_t transition_edges_disabled;',
             '    uint8_t transition_edges_disabled;\n    uint32_t next_global_layout_id;')
    q = once(q,'typedef struct FourSite FourSite;', '''typedef struct FourSite FourSite;
typedef struct GlobalSlot {
    uint32_t layout_id;
    uint16_t offset, flags;
} GlobalSlot;
_Static_assert(sizeof(GlobalSlot) == 8, "global binding slot");''')
    q = once(q,'    ReadICSite *read_ic_sites;', '    ReadICSite *read_ic_sites;\n    GlobalSlot *global_slots;')
    key = '    JSValue uninitialized_vars; /* hidden object containing the list of uninitialized variables */'
    q = once(q, key, key+'\n    uint32_t layout_id;')
    key = "/* 'props[]' is used to initialized the object properties."
    q = once(q,key,'''static inline void global_layout_change(JSRuntime *rt, JSObject *p)
{
    if (unlikely(p->class_id == JS_CLASS_GLOBAL_OBJECT)) {
        if (rt->next_global_layout_id != UINT32_MAX)
            ++rt->next_global_layout_id;
        p->u.global_object.layout_id = rt->next_global_layout_id;
    }
}

'''+key)
    # Compact-properties is earlier than object creation; declare the hook there.
    q = once(q,'static int compact_properties(JSContext *ctx, JSObject *p)',
             'static inline void global_layout_change(JSRuntime *rt, JSObject *p);\n\n'
             'static int compact_properties(JSContext *ctx, JSObject *p)')
    q = once(q,'        p->u.global_object.uninitialized_vars = JS_UNDEFINED;',
             '        p->u.global_object.uninitialized_vars = JS_UNDEFINED;\n'
             '        global_layout_change(ctx->rt, p);')
    for name, anchor in [
        ('static JSProperty *add_property(JSContext *ctx,\n','    return &p->prop[p->shape->prop_count - 1];'),
        ('static JSProperty *add_property(JSContext *ctx,\n','            p->shape = js_dup_shape(new_sh);'),
        ('static int compact_properties(', '    p->shape = sh;'),
        ('static int js_shape_prepare_update(', '    sh = p->shape;'),
        ('static int JS_AutoInitProperty(', '    prs->flags &= ~JS_PROP_TMASK;'),
        ('static int js_update_property_flags(', '        (*pprs)->flags = flags;'),
        ('static JSVarRef *js_closure_define_global_var(', '                    prs->flags = flags | JS_PROP_VARREF;'),
        ('static JSVarRef *js_closure_define_global_var(', '                    prs->flags = (prs->flags & ~JS_PROP_C_W_E) | flags;'),
        ('int JS_DefineProperty(JSContext *ctx, JSValueConst this_obj,\n', '                    prs->flags = (prs->flags &\n'),
        ('int JS_DefineProperty(JSContext *ctx, JSValueConst this_obj,\n', '                    if (var_ref) {\n                        prs->flags ='),
        ('int JS_DefineProperty(JSContext *ctx, JSValueConst this_obj,\n', '                            prs->flags &= ~JS_PROP_WRITABLE;'),
    ]:
        pad = ' '*(len(anchor)-len(anchor.lstrip(' ')))
        q = fn(q,name,anchor,pad+'global_layout_change(ctx->rt, p);\n'+anchor)
    q = once(q,'#include "four_runtime.inc"', '#include "four_runtime.inc"\n#include "global_slot_runtime.inc"')
    q = once(q,'    rdi_free(rt, b);','    js_free_rt(rt, b->global_slots);\n    rdi_free(rt, b);')
    a = '                        sf->cur_pc = pc;\n                        sp[0] = JS_GetPropertyInternal(ctx, ctx->global_obj,'
    q = once(q,a,'''                        if (global_slot_get(ctx, b, idx, &sp[0])) {
                            sp++;
                            BREAK;
                        }
                        XIC_COUNT(W_IC_FALLBACK);
'''+a)
    a = '                        sf->cur_pc = pc;\n                        ret = JS_HasProperty(ctx, ctx->global_obj, cv->var_name);'
    q = once(q,a,'''                        if (opcode == OP_put_var && global_slot_put(ctx, b, idx, sp[-1])) {
                            sp--;
                            BREAK;
                        }
                        XIC_COUNT(W_IC_FALLBACK);
'''+a)
    d['quickjs.c'] = q
    d['global_slot_runtime.inc'] = (HERE/'global_slot_runtime.inc').read_text()


def sources(label, mode):
    base = common.base('SPARSE')
    d = base.copy()
    {'STORE_EPOCH':store, 'KEYED_QUICKEN':lambda d,b:keyed(d),
     'GLOBAL_SLOT':lambda d,b:globals_ic(d)}[label](d,base)
    q = d['quickjs.c']
    if mode == 'counts':
        single.dual.parent_build.counters(d,label)
        single.dual.extra_counts.apply(d,label)
        wb = d['whitebox.inc']
        wb = once(wb,'W_FIND_OWN, W_COUNT',
                  'W_FIND_OWN, W_IC_CANDIDATE, W_IC_FILL, W_IC_HIT, W_IC_INVALIDATE, W_IC_READ, W_IC_WRITE, W_IC_FALLBACK, W_COUNT')
        d['whitebox.inc'] = once(wb,'"own_descriptor_queries"\n',
                  '"own_descriptor_queries", "ic_candidate", "ic_fill", "ic_hit", "ic_invalidate", "ic_read", "ic_write", "ic_fallback"\n')
        q = d['quickjs.c']
    macro = '#define XIC_COUNT(i) WB_ADD(i)' if mode == 'counts' else '#define XIC_COUNT(i) ((void)0)'
    d['quickjs.c'] = once(q, '#include "four_runtime.inc"', macro+'\n#include "four_runtime.inc"')
    return base,d


def build(label,mode):
    base,d = sources(label,mode)
    out = HERE/label/'builds'
    work = out/'work'/mode
    stamp = out/f'{mode}.json'
    if stamp.exists():
        m=json.loads(stamp.read_text())
        assert common.sha(work/'qjs')==m['binary_sha256']
        assert all((work/n).read_text()==s for n,s in d.items())
        return
    for n,s in d.items():
        p=work/n
        p.parent.mkdir(exist_ok=True,parents=True)
        p.write_text(s)
    if mode=='release':
        patch=''.join(l for n,s in d.items() if s!=base.get(n) for l in difflib.unified_diff(
            base.get(n,'').splitlines(keepends=True),s.splitlines(keepends=True),
            fromfile='a/'+n if n in base else '/dev/null',tofile='b/'+n))
        (HERE/label/(label+'.patch')).write_text(patch)
    cmd=['make','-j2','-o','repl.c','qjs','qjsc']
    if mode=='sanitize':
        cmd += ['CONFIG_ASAN=y', 'CONFIG_UBSAN=y', 'CFLAGS_OPT=$(CFLAGS) -O0']
    with (out/f'{mode}.log').open('w') as f:
        subprocess.run(cmd,cwd=work,env=common.ENV,stdout=f,stderr=subprocess.STDOUT,check=True)
    common.save(stamp,dict(binary=str(work/'qjs'),binary_sha256=common.sha(work/'qjs'),
        command=cmd,sources={n:common.sha(work/n) for n in d},
        compiler=subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]))
    print('BUILD_PASS',label,mode,flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('modes',nargs='+',choices=['release','counts','sanitize'])
    ap.add_argument('--label',choices=LABELS)
    args=ap.parse_args()
    for mode in args.modes:
        for label in ([args.label] if args.label else LABELS):
            build(label,mode)
