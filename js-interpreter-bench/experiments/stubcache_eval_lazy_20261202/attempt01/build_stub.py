"""Build the scoped lazy preparation and weak shared read-cache experiments."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parents[1] / 'pic_late_prepare_20261202/attempt02'
sys.path.insert(0, str(PREVIOUS))
import build_v2 as v2

common, once, pic = v2.common, v2.once, v2.pic
BASE, SCOPED, STUB = 'ORTHO_INIT_NEST', 'TYPED_EVAL_LAZY', 'STUBCACHE_V8'
LABELS = (BASE, SCOPED, STUB)
COUNTERS = {
    'W_STUB_PROBE': 'stub_probe', 'W_STUB_OWN': 'stub_own_hit',
    'W_STUB_PROTO': 'stub_proto_hit', 'W_STUB_MISSING': 'stub_missing_hit',
    'W_STUB_STALE': 'stub_stale', 'W_STUB_NORMAL': 'stub_normal_search',
    'W_STUB_FILL_OWN': 'stub_own_insert', 'W_STUB_FILL_PROTO': 'stub_proto_insert',
    'W_STUB_FILL_MISSING': 'stub_missing_insert', 'W_STUB_COLLISION': 'stub_collision',
    'W_STUB_SHAPE_REMOVED': 'stub_shape_entries_removed',
    'W_STUB_ATOM_RETIRED': 'stub_atom_bucket_retired',
    'W_STUB_EMPTY_SITE': 'stub_hits_empty_site', 'W_STUB_KEEP': 'stub_getfield2_hits',
}


def hashes(source):
    return {name: sha256(text.encode()).hexdigest() for name,text in source.items()}


def restore_eval_scope(parent, baseline):
    result = baseline.copy()
    original = parent['quickjs.c']
    start = original.index('    BOOL from_eval = FALSE;')
    end = original.index('        JS_FreeValue(ctx, JS_MKPTR(JS_TAG_FUNCTION_BYTECODE, b));', start)
    result['quickjs.c'] = once(result['quickjs.c'],
        '    js_free(ctx, fd);\n    if (b->func_kind != JS_FUNC_NORMAL && rdi_prepare(ctx, b) < 0) {\n',
        original[start:end])
    # Loaded bytecode has no compiler ancestry. Preserve the frozen reader policy.
    result['quickjs.c'] = once(result['quickjs.c'],
        '    if (b->func_kind != JS_FUNC_NORMAL && rdi_prepare(ctx, b) < 0) goto fail;',
        '    if (rdi_prepare(ctx, b) < 0) goto fail;')
    return result


def add_stub(source, diag):
    d = source.copy()
    q = d['quickjs.c']
    q = once(q, 'struct JSRuntime {',
        'typedef struct StubCache StubCache;\n\nstruct JSRuntime {')
    q = once(q, '    uint32_t proto_epoch_all;','    uint32_t proto_epoch_all;\n    StubCache *stub_cache;')
    q = once(q, 'static void ex_edge_clear(JSRuntime *rt);',
        '''static void ex_edge_clear(JSRuntime *rt);
static void stub_cache_init(JSRuntime *rt);
static void stub_cache_free(JSRuntime *rt);
static no_inline void stub_cache_invalidate(JSRuntime *rt, JSShape *shape);
static no_inline void stub_cache_retire_atom(JSRuntime *rt, JSAtom atom);''')
    q = once(q, '    uint8_t is_hashed;\n    uint32_t hash;',
        '    uint8_t is_hashed;\n    uint16_t stub_cache_head;\n    uint32_t hash;')
    q = once(q, '    rt->current_exception = JS_UNINITIALIZED;\n\n    return rt;',
        '    rt->current_exception = JS_UNINITIALIZED;\n    stub_cache_init(rt);\n\n    return rt;')
    q = once(q, '    ex_edge_clear(rt);\n    JS_FreeValueRT',
        '    stub_cache_free(rt);\n    ex_edge_clear(rt);\n    JS_FreeValueRT')
    q = once(q, '    /* insert in free atom list */\n    rt->atom_array[i]',
        '    if (rt->stub_cache)\n        stub_cache_retire_atom(rt, i);\n    /* insert in free atom list */\n    rt->atom_array[i]')
    q = once(q, 'static void js_shape_hash_unlink(JSRuntime *rt, JSShape *sh)\n{',
        'static void js_shape_hash_unlink(JSRuntime *rt, JSShape *sh)\n{\n'
        '    if (unlikely(sh->stub_cache_head))\n        stub_cache_invalidate(rt, sh);')
    q = once(q, '    sh->deleted_prop_count = 0;\n    sh->is_hashed = FALSE;',
        '    sh->deleted_prop_count = 0;\n    sh->stub_cache_head = 0;\n    sh->is_hashed = FALSE;')
    q = once(q, '    add_gc_object(ctx->rt, &sh->header, JS_GC_OBJ_TYPE_SHAPE);\n    sh->is_hashed = FALSE;',
        '    add_gc_object(ctx->rt, &sh->header, JS_GC_OBJ_TYPE_SHAPE);\n'
        '    sh->stub_cache_head = 0;\n    sh->is_hashed = FALSE;')
    q = once(q, '    assert(js_rc(sh)->ref_count == 0);\n    if (sh->is_hashed)',
        '    assert(js_rc(sh)->ref_count == 0);\n'
        '    if (unlikely(!sh->is_hashed && sh->stub_cache_head))\n'
        '        stub_cache_invalidate(rt, sh);\n    if (sh->is_hashed)')
    copy = '''    memcpy(&sh->header + 1, &old_sh->header + 1,
           sizeof(JSShape) - sizeof(JSGCObjectHeader));'''
    assert q.count(copy) == 2
    q = q.replace(copy,copy+'\n    sh->stub_cache_head = 0;')
    move = '''    sh = js_malloc(ctx, get_shape_size(new_hash_size, new_size));
    if (!sh)
        return -1;
    remove_gc_object(&old_sh->header);'''
    assert q.count(move) == 2
    q = q.replace(move,move.replace('    remove_gc_object',
        '    if (unlikely(old_sh->stub_cache_head))\n'
        '        stub_cache_invalidate(ctx->rt, old_sh);\n    remove_gc_object'))
    q = once(q, '''                /* update the property flags if possible when
                   declaring a global function */''',
        '''                /* update the property flags if possible when
                   declaring a global function */
                if (unlikely(p->shape->stub_cache_head))
                    stub_cache_invalidate(ctx->rt, p->shape);
                proto_epoch_note(ctx->rt, p, cv->var_name);''')
    q = once(q, '#include "read_ic_runtime.inc"',
        '#include "read_ic_runtime.inc"\n#include "stub_cache.inc"')
    q = once(q, '    s->memory_used_size += sizeof(rt->shape_hash[0]) * rt->shape_hash_size;',
        '''    s->memory_used_size += sizeof(rt->shape_hash[0]) * rt->shape_hash_size;
    if (rt->stub_cache) {
        s->memory_used_size += sizeof(*rt->stub_cache);
        s->memory_used_count++;
    }''')
    d['quickjs.c'] = q
    if diag:
        wb = once(d['whitebox.inc'], 'W_COUNT\n',
                  ', '.join(COUNTERS) + ', W_COUNT\n')
        names = next(line for line in wb.splitlines(True) if '"own_miss_streak_reset"' in line)
        d['whitebox.inc'] = once(wb,names,names.rstrip()+', '+', '.join(map(json.dumps,COUNTERS.values()))+'\n')
    r = d['read_ic_opcodes.inc']
    line = next(l for l in r.splitlines(True) if 'p = origin = JS_VALUE_GET_OBJ(obj);' in l)
    probe = (
        '            if (stub_cache_probe(ctx, p, atom, &val))',
        '                goto name ## _done;')
    if diag:
        probe = (
            '            if (stub_cache_probe(ctx, p, atom, &val)) {',
            '                if (!site->shape) PIC_COUNT(W_STUB_EMPTY_SITE);',
            '                if (keep) PIC_COUNT(W_STUB_KEEP);',
            '                goto name ## _done;',
            '            }')
    r = once(r,line,line+pic.macro_lines(*probe,'            PIC_COUNT(W_STUB_NORMAL);'))
    line = next(l for l in r.splitlines(True) if 'val = JS_DupValue(ctx, pr->u.value);' in l)
    r = once(r,line,line+pic.macro_lines(
        '                    stub_cache_insert(ctx, origin, atom, p, pr - p->prop);'))
    line = next(l for l in r.splitlines(True) if 'RDI_REASON(missing);' in l)
    d['read_ic_opcodes.inc'] = once(r,line,pic.macro_lines(
        '                if (!p) {',
        '                    RDI_REASON(missing);',
        '                    stub_cache_insert(ctx, origin, atom, NULL, 0);',
        '                    val = JS_UNDEFINED;',
        '                    break;',
        '                }'))
    d['stub_cache.inc'] = (HERE/'stub_cache.inc').read_text()
    return d


def sources(label,mode):
    parent = v2.frozen(BASE,mode)
    if label == BASE:
        return parent,parent
    _, prior_v2 = v2.sources(v2.V2,mode)
    if mode == 'release':
        ref = json.loads((PREVIOUS/v2.V2/'builds/release.json').read_text())
        assert hashes(prior_v2) == ref['sources']
    scoped = restore_eval_scope(parent,prior_v2)
    if label == SCOPED:
        return parent,scoped
    return scoped,add_stub(scoped, mode=='counts')


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('modes',nargs='+',choices=('release','counts','sanitize'))
    p.add_argument('--label',choices=LABELS,action='append')
    args = p.parse_args()
    for label in (BASE,v2.V2):
        old = json.loads((PREVIOUS/label/'builds/release.json').read_text())
        gcc = subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]
        assert gcc == old['compiler'] and '15.2.0' in gcc
        assert old['command'] == ['make','-j2','-o','repl.c','qjs','qjsc']
    v2.ideas.HERE,v2.ideas.sources = HERE,sources
    for mode in args.modes:
        for label in args.label or LABELS:
            if label != BASE or mode == 'release':
                v2.ideas.build(label,mode)
