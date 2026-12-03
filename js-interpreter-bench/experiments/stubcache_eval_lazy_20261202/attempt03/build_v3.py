"""Use value returns for indexed reads and sample the shared-cache slow path."""
import argparse
import json
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent/'attempt02'
sys.path.insert(0,str(PREVIOUS))
import build_gate as gate

BASE = gate.BASE
SCOPED = 'TYPED_EVAL_LAZY_v3'
STUB = 'STUBCACHE_V8_v3'
LABELS = (BASE,SCOPED,STUB)
OLD = dict(zip(LABELS,gate.LABELS))
common,pic,builder = gate.common,gate.pic,gate.builder
once = gate.prior.once


def typed_by_value(source):
    d = source.copy()
    d['typed.inc'] = once(d['typed.inc'], '''static no_inline BOOL typed_get_extra(JSContext *ctx, JSFunctionBytecode *b,
                                      const uint8_t *pc, JSValueConst obj,
                                      JSValueConst key, JSValue *out)
{
    return typed_extra_access(ctx,b,pc,obj,key,JS_UNDEFINED,out,OP_typed_get_u8,FALSE);
}''', '''static no_inline JSValue typed_get_extra(JSContext *ctx, JSFunctionBytecode *b,
                                         const uint8_t *pc, JSValueConst obj,
                                         JSValueConst key)
{
    JSValue result;
    if (typed_extra_access(ctx, b, pc, obj, key, JS_UNDEFINED, &result,
                           OP_typed_get_u8, FALSE))
        return result;
    return JS_UNINITIALIZED;
}''')
    q = d['quickjs.c']
    lines = q.splitlines(True)
    i = next(i for i,l in enumerate(lines) if 'typed_get_extra(ctx, b, pc, obj, prop, &val)' in l)
    d['quickjs.c'] = once(q,''.join(lines[i-1:i+2]),pic.macro_lines(
        '                        JS_VALUE_GET_OBJ(obj)->class_id != JS_CLASS_ARRAY) {',
        '                        val = typed_get_extra(ctx, b, pc, obj, prop);',
        '                        if (!JS_IsUninitialized(val))',
        '                            goto name ## _value;',
        '                    }'))
    return d


def sampled_stub(source,diag):
    d = source.copy()
    code = once(d['stub_cache.inc'],'    uint16_t atom_epochs[STUB_ATOM_BUCKETS];',
                '    uint16_t atom_epochs[STUB_ATOM_BUCKETS];\n    uint32_t probe_tick;')
    code = once(code,'sizeof(StubCache) == 66048','sizeof(StubCache) == 66056')
    start = code.index('static no_inline int stub_cache_probe(')
    end = code.index('\n/* The caller already resolved',start)
    old = code[start:end]
    new = once(old, '''static no_inline int stub_cache_probe(JSContext *ctx, JSObject *p, JSAtom atom,
                                     JSValue *out)''',
        'static no_inline JSValue stub_cache_probe(JSContext *ctx, JSObject *p, JSAtom atom)')
    new = new.replace('return FALSE;', 'return JS_UNINITIALIZED;')
    new = once(new,'    PIC_COUNT(W_STUB_PROBE);','''    PIC_COUNT(W_STUB_PROBE);
    if (unlikely((++cache->probe_tick & 31) == 0)) {
        PIC_COUNT(W_STUB_SAMPLE);
        return JS_UNINITIALIZED;
    }''')
    new = once(new, '''        *out = JS_DupValue(ctx, p->prop[entry->offset].u.value);
        PIC_COUNT(W_STUB_OWN);
        return TRUE;''','''        PIC_COUNT(W_STUB_OWN);
        return JS_DupValue(ctx, p->prop[entry->offset].u.value);''')
    new = once(new, '''        *out = JS_DupValue(ctx, entry->holder->prop[entry->offset].u.value);
        PIC_COUNT(W_STUB_PROTO);
        return TRUE;''','''        PIC_COUNT(W_STUB_PROTO);
        return JS_DupValue(ctx, entry->holder->prop[entry->offset].u.value);''')
    new = once(new,'''    *out = JS_UNDEFINED;
    PIC_COUNT(W_STUB_MISSING);
    return TRUE;''','''    PIC_COUNT(W_STUB_MISSING);
    return JS_UNDEFINED;''')
    d['stub_cache.inc'] = once(code,old,new)
    r = d['read_ic_opcodes.inc']
    lines = r.splitlines(True)
    i = next(i for i,l in enumerate(lines) if 'stub_cache_probe(ctx, p, atom, &val)' in l)
    body = ['            if (site->shape && (keep || site->alt.secondary_shape)) {',
            '                val = stub_cache_probe(ctx, p, atom);',
            '                if (!JS_IsUninitialized(val)) {']
    if diag:
        body += ['    '+l.rstrip().removesuffix(chr(92)).rstrip() for l in lines[i+1:i+3]]
    body += ['                    goto name ## _done;',
             '                }',
             '            }']
    d['read_ic_opcodes.inc'] = once(r,''.join(lines[i:i+(5 if diag else 2)]),pic.macro_lines(*body))
    if diag:
        wb = once(d['whitebox.inc'],'W_STUB_KEEP, W_COUNT','W_STUB_KEEP, W_STUB_SAMPLE, W_COUNT')
        d['whitebox.inc'] = once(wb, '"stub_getfield2_hits"\n',
                                   '"stub_getfield2_hits", "stub_sample_bypass"\n')
    return d


def sources(label,mode):
    parent,source = gate.sources(OLD[label],mode)
    if mode=='release':
        old = json.loads((PREVIOUS/OLD[label]/'builds/release.json').read_text())
        assert gate.prior.hashes(source)==old['sources']
    if label==BASE:
        return parent,source
    result = typed_by_value(source)
    if label==STUB:
        result = sampled_stub(result,mode=='counts')
    return source,result


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode',nargs='+',choices=('release','counts','sanitize'))
    p.add_argument('--label',choices=LABELS,action='append')
    args = p.parse_args()
    gcc = subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]
    for label in OLD.values():
        m = json.loads((PREVIOUS/label/'builds/release.json').read_text())
        assert m['compiler']==gcc and '15.2.0' in gcc
        assert m['command']==['make','-j2','-o','repl.c','qjs','qjsc']
    builder.HERE,builder.sources = HERE,sources
    for mode in args.mode:
        for label in args.label or LABELS:
            if label!=BASE or mode=='release':
                builder.build(label,mode)
