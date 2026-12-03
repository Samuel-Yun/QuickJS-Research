"""Move ordinary indexed read and write fallback handling out of the VM loop."""
import argparse
import json
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent/'attempt03'
sys.path.insert(0,str(PREVIOUS))
import build_v3 as v3

BASE,SCOPED = v3.BASE,v3.SCOPED
OUTLINED = 'TYPED_EVAL_LAZY_v4'
LABELS = (BASE,SCOPED,OUTLINED)
common,pic,builder,once = v3.common,v3.pic,v3.builder,v3.once


def outline(source):
    d = source.copy()
    t = d['typed.inc']
    d['typed.inc'] = t[:t.index('static no_inline JSValue typed_get_extra')]+'''/* sp points at the existing VM operands. Only the ordinary opcodes train. */
static no_inline JSValue js_get_array_el_slow(JSContext *ctx, JSFunctionBytecode *b,
                                             const uint8_t *pc, int opcode,
                                             JSValue *sp, JSStackFrame *sf)
{
    JSValue obj = sp[-2], key = sp[-1], result;
    if (opcode == OP_get_array_el && JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT &&
        typed_extra_access(ctx, b, pc, obj, key, JS_UNDEFINED, &result,
                           OP_typed_get_u8, FALSE))
        return result;
    sf->cur_pc = pc;
    return JS_GetPropertyValue(ctx, obj, key);
}

static no_inline int js_put_array_el_slow(JSContext *ctx, JSFunctionBytecode *b,
                                         const uint8_t *pc, int opcode,
                                         JSValue *sp, JSStackFrame *sf)
{
    JSValue obj = sp[-3], key = sp[-2], val = sp[-1];
    if (opcode == OP_put_array_el && JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT &&
        typed_extra_access(NULL, b, pc, obj, key, val, NULL,
                           OP_typed_put_u8, TRUE))
        return TRUE;
    sf->cur_pc = pc;
    return JS_SetPropertyValue(ctx, obj, key, val, JS_PROP_THROW_STRICT);
}
'''
    q = once(d['quickjs.c'],
        'static int JS_SetPropertyValue(JSContext *ctx, JSValueConst this_obj,\n'
        '                               JSValue prop, JSValue val, int flags);',
        'static JSValue JS_GetPropertyValue(JSContext *ctx, JSValueConst this_obj, JSValue prop);\n'
        'static int JS_SetPropertyValue(JSContext *ctx, JSValueConst this_obj,\n'
        '                               JSValue prop, JSValue val, int flags);')
    begin = q.index('#define GET_ARRAY_EL_INLINE')
    end = q.index('CASE(OP_typed_get_u8)',begin)
    block = q[begin:end]
    lines = block.splitlines(True)
    i = next(i for i,l in enumerate(lines) if 'if (!keep && opcode == OP_get_array_el' in l)
    j = next(i for i,l in enumerate(lines) if 'val = JS_GetPropertyValue' in l)
    out = once(block,''.join(lines[i:j+1]),pic.macro_lines(
        '                    if (keep) {',
        '                        sf->cur_pc = pc;',
        '                        val = JS_GetPropertyValue(ctx, obj, prop);',
        '                    } else {',
        '                        val = js_get_array_el_slow(ctx, b, pc, opcode, sp, sf);',
        '                    }'))
    value_label = next(l for l in out.splitlines(True) if 'name ## _value:' in l)
    q = once(q,block,once(out,value_label,''))
    start = q.index('                    if (opcode == OP_put_array_el &&')
    end = q.index('                    JS_FreeValue(ctx, sp[-3]);\n                    sp -= 3;',start)
    q = once(q,q[start:end],'                    ret = js_put_array_el_slow(ctx, b, pc, opcode, sp, sf);\n')
    d['quickjs.c'] = q
    return d


def sources(label,mode):
    old = SCOPED if label==OUTLINED else label
    base,code = v3.sources(old,mode)
    if mode=='release':
        m = json.loads((PREVIOUS/old/'builds/release.json').read_text())
        assert v3.gate.prior.hashes(code)==m['sources']
    if label==OUTLINED:
        return code,outline(code)
    return base,code


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode',nargs='+',choices=('release','counts','sanitize'))
    p.add_argument('--label',choices=LABELS,action='append')
    args = p.parse_args()
    gcc = subprocess.check_output(['gcc','--version'],text=True).splitlines()[0]
    for label in (BASE,SCOPED):
        m = json.loads((PREVIOUS/label/'builds/release.json').read_text())
        assert m['compiler']==gcc and '15.2.0' in gcc
        assert m['command']==['make','-j2','-o','repl.c','qjs','qjsc']
    builder.HERE,builder.sources = HERE,sources
    for mode in args.mode:
        for label in args.label or LABELS:
            if label!=BASE or mode=='release':
                builder.build(label,mode)
