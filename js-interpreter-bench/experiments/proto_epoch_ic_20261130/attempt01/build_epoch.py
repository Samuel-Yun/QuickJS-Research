"""Build the epoch IC from frozen SPARSE and emit its complete patch."""
import argparse
import difflib
import json
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parents[1]
SINGLE = EXPERIMENTS/'compact_read_ic_single_20261130/attempt01'
sys.path.insert(0, str(SINGLE))
import build_single as single

common = single.common
once = common.once
LABEL = 'PROTO_EPOCH_IC'


def insert_in_function(q, name, old, new):
    start = q.index(name)
    while q.index(';', start) < q.index('{', start):
        start = q.index(name, start + len(name))
    end = q.index('\n}', start)
    part = once(q[start:end], old, new)
    return q[:start]+part+q[end:]


def edit_engine(d):
    q = d['quickjs.c']
    q = once(q, '    uint32_t next_shape_id;',
             '    uint32_t next_shape_id;\n    uint32_t proto_epoch[64];\n    uint32_t proto_epoch_all;')
    q = once(q, '    uint16_t class_id; /* see JS_CLASS_x */',
             '    uint8_t is_prototype : 1;\n    uint16_t class_id; /* see JS_CLASS_x */')
    q = once(q, '    p->is_HTMLDDA = 0;', '    p->is_HTMLDDA = 0;\n    p->is_prototype = 0;')
    q = once(q, '/* create a new empty shape with prototype \'proto\'. It is not hashed */',
             '#include "proto_epoch.inc"\n\n/* create a new empty shape with prototype \'proto\'. It is not hashed */')
    q = insert_in_function(q, 'static inline JSShape *js_new_shape_nohash(',
            '    if (proto)\n        JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, proto));',
            '    if (proto) {\n        proto->is_prototype = 1;\n        JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, proto));\n    }')
    q = insert_in_function(q, 'static int compact_properties(',
            '    p->shape = sh;', '    if (unlikely(p->is_prototype))\n        proto_epoch_bump_all(ctx->rt);\n    p->shape = sh;')
    q = insert_in_function(q, 'static int JS_SetPrototypeInternal(JSContext *ctx, JSValueConst obj,',
            '''    if (sh->proto)
        JS_FreeValue(ctx, JS_MKPTR(JS_TAG_OBJECT, sh->proto));
    sh->proto = proto;
    p->is_std_array_prototype = FALSE; ''',
            '''    JSObject *old_proto = sh->proto;
    if (proto)
        proto->is_prototype = 1;
    if (unlikely(p->is_prototype))
        proto_epoch_bump_all(ctx->rt);
    sh->proto = proto;
    p->is_std_array_prototype = FALSE;
    if (old_proto)
        JS_FreeValue(ctx, JS_MKPTR(JS_TAG_OBJECT, old_proto));''')
    q = insert_in_function(q, 'static int JS_AutoInitProperty(',
            '    prs->flags &= ~JS_PROP_TMASK;', '    proto_epoch_note(ctx->rt, p, prop);\n    prs->flags &= ~JS_PROP_TMASK;')
    q = insert_in_function(q, 'static JSProperty *add_property(JSContext *ctx,\n',
            '            p->shape = js_dup_shape(new_sh);',
            '            proto_epoch_note(ctx->rt, p, prop);\n            p->shape = js_dup_shape(new_sh);')
    q = insert_in_function(q, 'static JSProperty *add_property(JSContext *ctx,\n',
            '    return &p->prop[p->shape->prop_count - 1];',
            '    proto_epoch_note(ctx->rt, p, prop);\n    return &p->prop[p->shape->prop_count - 1];')
    q = insert_in_function(q, 'static int delete_property(JSContext *ctx, JSObject *p, JSAtom atom)\n{',
            '            /* remove property */',
            '            proto_epoch_note(ctx->rt, p, atom);\n            /* remove property */')
    q = insert_in_function(q, 'static int js_update_property_flags(',
            '        (*pprs)->flags = flags;',
            '        proto_epoch_note(ctx->rt, p, (*pprs)->atom);\n        (*pprs)->flags = flags;')
    for old in ['                    prs->flags = (prs->flags &\n',
                '                    if (var_ref) {\n                        prs->flags =',
                '                            prs->flags &= ~JS_PROP_WRITABLE;',
                '                            prs->flags &= ~(JS_PROP_TMASK | JS_PROP_WRITABLE);']:
        indent = ' '*(len(old)-len(old.lstrip(' ')))
        q = insert_in_function(q, 'int JS_DefineProperty(JSContext *ctx, JSValueConst this_obj,\n',
             old, indent+'proto_epoch_note(ctx->rt, p, prop);\n'+old)
    # In-flight native disposal must not use an old ticket. The commit hooks
    # above also retire any record learned while allocation/disposal was active.
    for anchor in ['                    /* convert to getset */',
                   '                    if (pr->u.getset.getter)\n                        JS_FreeValue(ctx, JS_MKPTR(JS_TAG_OBJECT, pr->u.getset.getter));\n                    if (pr->u.getset.setter)',
                   '                            free_var_ref(ctx->rt, pr->u.var_ref);']:
        indent = ' '*(len(anchor)-len(anchor.lstrip(' ')))
        q = insert_in_function(q, 'int JS_DefineProperty(JSContext *ctx, JSValueConst this_obj,\n',
             anchor, indent+'proto_epoch_note(ctx->rt, p, prop);\n'+anchor)
    q = once(q, '            for(uint32_t fi=0;',
             '''            for (uint32_t ri = 0; ri < b->read_ic_count; ri++) {
                JSObject *holder = b->read_ic_sites[ri].holder;
                if (holder)
                    mark_func(rt, &holder->header);
            }
            for(uint32_t fi=0;''')
    q = once(q, 'site->shape_id == object->shape->shape_id', 'site->own_id == object->shape->shape_id')
    q = once(q, 'site->shape_id == p->shape->shape_id &&\n                        !site->holder_id)',
                'site->own_id == p->shape->shape_id)')
    d['quickjs.c'] = q
    d['proto_epoch.inc'] = (HERE/'proto_epoch.inc').read_text()


def edit_read(d):
    types = d['read_ic_types.h']
    start = types.index('/* One cached read.')
    end = types.index('typedef struct RDIFunctionDiag', start)
    d['read_ic_types.h'] = types[:start] + '''/* Either an own slot (own_id) or a versioned inherited/missing result. */
typedef struct ReadICSite {
    uint32_t own_id;
    uint32_t prop_offset;
    JSAtom atom;
    uint32_t recv_id;
    JSObject *holder;
    uint32_t epoch;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 32, "versioned read record");
''' + types[end:]
    runtime = d['read_ic_runtime.inc']
    end = runtime.index('static void rdi_free(JSRuntime')
    tail = once(runtime[end:], '        JS_FreeAtomRT(rt, s->atom);',
                '        rdi_free_holder(rt, s->holder);\n        JS_FreeAtomRT(rt, s->atom);')
    begin = runtime[:runtime.index('static force_inline uint32_t rdi_probe')]
    d['read_ic_runtime.inc'] = begin + (HERE/'read_epoch_runtime.inc').read_text() + '\n' + tail

    op = d['read_ic_opcodes.inc']
    start = op.index('                if (keep && site->holder_id)')
    end = op.index('                if (offset != UINT32_MAX)', start)
    macro = lambda lines: ''.join(line.ljust(77) + '\\\n' for line in lines)
    op = op[:start] + macro([
        '                uint32_t id = p->shape->shape_id;',
        '                offset = rdi_probe(site, id RDI_DARG(d));',
    ]) + op[end:]
    anchor = next(line for line in op.splitlines(keepends=True) if 'RDI_COUNT(shape_misses);' in line)
    op = once(op, anchor, macro([
        '                if (site->recv_id == id &&',
        '                    site->epoch == ctx->rt->proto_epoch[site->atom & 63]) {',
        '                    JSObject *holder = site->holder;',
        '                    if (holder)',
        '                        val = JS_DupValue(ctx, holder->prop[site->prop_offset].u.value);',
        '                    else',
        '                        val = JS_UNDEFINED;',
        '                    goto name ## _done;',
        '                }',
    ]) + anchor)
    start = op.index('                        if (keep && p == origin->shape->proto')
    end = op.index('\n                    }', start) + 1
    op = op[:start] + macro(['                        rdi_epoch_update(ctx, site, origin, p, pr - p->prop);']) + op[end:]
    d['read_ic_opcodes.inc'] = single.dual.replace_line(op, 'if (!p) { RDI_REASON(missing);', [
        '                if (!p) {',
        '                    RDI_REASON(missing);',
        '                    val = JS_UNDEFINED;',
        '                    rdi_epoch_update(ctx, site, origin, NULL, 0);',
        '                    break;',
        '                }',
    ])


def edit_constructor(d):
    s = d['four_runtime.inc']
    s = insert_in_function(s, 'struct FullPlan {', '    uint16_t argc;',
                           '    uint16_t argc;\n    uint32_t proto_epoch;')
    s = once(s, 'static int plan_base(', '''static force_inline BOOL plan_chain_ticket(JSRuntime *rt, FullPlan *plan)
{
    uint32_t epoch = rt->proto_epoch_all;
    if (plan->proto_epoch == epoch)
        return TRUE;
    if (!plan_chain(plan->final->proto, &plan->recipe))
        return FALSE;
    plan->proto_epoch = epoch == UINT32_MAX ? 0 : epoch;
    return TRUE;
}

static int plan_base(''')
    s = once(s, '    JSValue negative=slot->negative;',
             '''    proto->is_prototype = 1;
    s->proto_epoch = ctx->rt->proto_epoch_all == UINT32_MAX ? 0 : ctx->rt->proto_epoch_all;
    JSValue negative=slot->negative;''')
    s = once(s, 'plan_chain(s->final->proto,&s->recipe)', 'plan_chain_ticket(ctx->rt,s)')
    d['four_runtime.inc'] = s


def instrumentation(d):
    # Reuse the previous diagnostic dispatch and marker code. Its prototype
    # anchors are applied before the new extended-hit path is inserted.
    q = d['quickjs.c']
    r = d['read_ic_opcodes.inc']
    _, base = single.sources('release')
    d['read_ic_opcodes.inc'] = base['read_ic_opcodes.inc']
    # Borrow only the existing dispatch, begin/end and arg/loc counters.
    single.dual.parent_build.counters(d, LABEL)
    d['quickjs.c'] = once(d['quickjs.c'], '#define WB_SPARSE 1\n#include "whitebox.inc"\n', '')
    d['quickjs.c'] = once(d['quickjs.c'], '#include "read_ic_runtime.inc"',
                         '#define WB_SPARSE 1\n#include "whitebox.inc"\n#include "read_ic_runtime.inc"')
    wb = d['whitebox.inc']
    wb = once(wb, 'W_FIND_OWN, W_COUNT',
        'W_FIND_OWN, W_PROTO_HIT, W_ABSENT_HIT, W_PROTO_FILL, W_ABSENT_FILL,\n'
        '    W_CTOR_TICKET, W_CTOR_RECHECK, W_CTOR_REJECT, W_COUNT')
    d['whitebox.inc'] = once(wb, '"own_descriptor_queries"\n',
        '"own_descriptor_queries", "epoch_proto_hit", "epoch_absent_hit",\n'
        '    "epoch_proto_fill", "epoch_absent_fill", "ctor_ticket", "ctor_recheck", "ctor_reject"\n')
    for old, count in [
        ('RDI_QUERY();', 'WB_ADD(keep ? W_RDI2_ENTER : W_RDI_ENTER);'),
        ('RDI_COUNT(hits);', 'WB_ADD(keep ? W_RDI2_OWN : W_RDI_OWN);'),
        ('RDI_COUNT(fallback);', 'WB_ADD(keep ? W_RDI2_FALLBACK : W_RDI_FALLBACK);'),
        ('rdi_update(ctx, site,', 'WB_ADD(keep ? W_RDI2_OWN_UPDATE : W_RDI_UPDATE);'),
        ('JSObject *holder = site->holder;', 'WB_ADD(site->holder ? W_PROTO_HIT : W_ABSENT_HIT);'),
    ]:
        line = next(l for l in r.splitlines(keepends=True) if old in l)
        pad = ' '*(len(line)-len(line.lstrip(' ')))
        r = once(r, line, (pad+count).ljust(77)+'\\\n'+line)
    d['read_ic_opcodes.inc'] = r
    r = d['read_ic_runtime.inc']
    d['read_ic_runtime.inc'] = once(r, '    s->recv_id = id;',
         '    WB_ADD(holder ? W_PROTO_FILL : W_ABSENT_FILL);\n    s->recv_id = id;')
    s = d['four_runtime.inc']
    s = once(s, '    if (plan->proto_epoch == epoch)\n        return TRUE;',
             '    if (plan->proto_epoch == epoch) {\n        WB_ADD(W_CTOR_TICKET);\n        return TRUE;\n    }')
    d['four_runtime.inc'] = once(s, '    if (!plan_chain(plan->final->proto, &plan->recipe))\n        return FALSE;',
                '    WB_ADD(W_CTOR_RECHECK);\n    if (!plan_chain(plan->final->proto, &plan->recipe)) {\n'
                '        WB_ADD(W_CTOR_REJECT);\n        return FALSE;\n    }')


def sources(mode):
    base, d = single.sources('release')
    edit_engine(d)
    edit_read(d)
    edit_constructor(d)
    if mode == 'counts':
        instrumentation(d)
    return base, d


def build(mode):
    base, src = sources(mode)
    out = HERE/'builds'
    work = out/'work'/mode
    stamp = out/f'{mode}.json'
    if stamp.exists():
        m = json.loads(stamp.read_text())
        assert common.sha(work/'qjs') == m['binary_sha256']
        assert all((work/n).read_text() == data for n,data in src.items())
        return
    for n, data in src.items():
        p = work/n
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(data)
    if mode == 'release':
        patch = ''.join(line for n,data in src.items() if data != base.get(n) for line in
                        difflib.unified_diff(base.get(n,'').splitlines(keepends=True),
                            data.splitlines(keepends=True), fromfile='a/'+n if n in base else '/dev/null', tofile='b/'+n))
        (HERE/(LABEL+'.patch')).write_text(patch)
    cmd = ['make', '-j2', '-o', 'repl.c', 'qjs', 'qjsc']
    if mode == 'sanitize':
        cmd += ['CONFIG_ASAN=y', 'CONFIG_UBSAN=y']
    with (out/f'{mode}.log').open('w') as f:
        subprocess.run(cmd, cwd=work, env=common.ENV, stdout=f, stderr=subprocess.STDOUT, check=True)
    common.save(stamp, dict(binary=str(work/'qjs'), binary_sha256=common.sha(work/'qjs'),
        command=cmd, sources={n:common.sha(work/n) for n in src},
        compiler=subprocess.check_output(['gcc','--version'], text=True).splitlines()[0]))
    print('BUILD_PASS', mode, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modes', nargs='+', choices=['release','counts','sanitize'])
    for mode in parser.parse_args().modes:
        build(mode)
