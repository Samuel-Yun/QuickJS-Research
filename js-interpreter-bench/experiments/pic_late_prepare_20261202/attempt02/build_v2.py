"""Build the repaired TypedArray baseline and three independent IC patches."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'attempt01'
sys.path.insert(0, str(PREVIOUS))
import build_pic as pic

common, once, nest, ideas = pic.common, pic.once, pic.nest, pic.ideas
BASE = 'ORTHO_INIT_NEST'
V2 = 'TYPED_LAZY_v2'
LABELS = (BASE, V2, 'PROTO_MRU', 'OWN_MRU', 'WRITE_MRU')
COUNTERS = {
    **pic.COUNTERS,
    'W_PIC_NATIVE_GET': 'typed_native_get',
    'W_PIC_NATIVE_PUT': 'typed_native_put',
    'W_PIC_OWN_RESET': 'own_miss_streak_reset',
    'W_PIC_WRITE_PROMOTE': 'write_promote',
}


def typed_extra(d, diag):
    # All 256 bytecodes are occupied. Keep the three dedicated pairs and
    # extend the non-dense ordinary entry that already calls typed_train.
    t = d['typed.inc']
    d['typed.inc'] = t[:t.index('static no_inline void typed_train')] + (
        HERE / 'typed_extra.inc').read_text()
    q = d['quickjs.c']
    line = next(l for l in q.splitlines(True) if 'typed_train(b, pc, obj, prop,' in l)
    old = next(l for l in q.splitlines(True) if 'JS_VALUE_GET_OBJ(obj)->class_id != JS_CLASS_ARRAY)' in l
               and l.rstrip().endswith(chr(92)))
    q = once(q, old + line, pic.macro_lines(
        '                        JS_VALUE_GET_OBJ(obj)->class_id != JS_CLASS_ARRAY &&',
        '                        typed_get_extra(ctx, b, pc, obj, prop, &val))',
        '                        goto name ## _value;'))
    start = q.index('#define GET_ARRAY_EL_INLINE')
    end = q.index('CASE(OP_typed_get_u8)', start)
    block = q[start:end]
    close = next(l for l in block.splitlines(True) if l.lstrip().startswith('if (keep) {'))
    q = once(q, block, once(block, close, pic.macro_lines('            name ## _value:') + close))
    q = once(q, '''                        JS_VALUE_GET_OBJ(sp[-3])->class_id != JS_CLASS_ARRAY)
                        typed_train(b, pc, sp[-3], sp[-2], OP_typed_put_u8);''',
             '''                        JS_VALUE_GET_OBJ(sp[-3])->class_id != JS_CLASS_ARRAY &&
                        typed_put_extra(b, pc, sp[-3], sp[-2], sp[-1])) {
                        JS_FreeValue(ctx, sp[-3]);
                        sp -= 3;
                        BREAK;
                    }''')
    if diag:
        for action, count in [('get', 'HIT'), ('put', 'WRITE')]:
            start = q.index(f'        CASE(OP_typed_{action}_u8):')
            end = q.index(f'        CASE(OP_{action}_array_el):', start)
            block = q[start:end]
            q = once(q, block, block.replace(
                f'REF_COUNT(W_REF_{count});',
                f'REF_COUNT(W_REF_{count});\n                        PIC_COUNT(W_PIC_NATIVE_{action.upper()});'))
    d['quickjs.c'] = q


def proto_mru(d, diag):
    d['proto.inc'] = (HERE / 'proto_mru.inc').read_text()
    d['quickjs.c'] = once(
        d['quickjs.c'], 'mark_func(rt, &s->alt.proto_read->holder->header);',
        'proto_read_mark(rt, s->alt.proto_read, mark_func);')
    r = d['read_ic_opcodes.inc']
    start = '                if (keep && site->secondary_offset == RDI_PROTO_SENTINEL) {'
    count = ['                        WB_ADD(W_RDI2_PROTO);'] if diag else []
    d['read_ic_opcodes.inc'] = pic.replace_block(
        r, start, '                    offset = UINT32_MAX;',
        pic.macro_lines(start, '                    if (proto_pic_try(ctx, site, p->shape, &val)) {',
                        *count, '                        goto name ## _done;', '                    }'))


def own_mru(d, diag):
    pic.own(d, diag)
    code = (HERE / 'own_mru.inc').read_text()
    d['pointer.inc'] = code
    q = d['quickjs.c']
    start = q.index('#define V6_PREPARED_BORROW')
    block = q[start:q.index('#if !DIRECT_DISPATCH', start)]
    pos = next(l for l in block.splitlines(True) if '*sp++ = JS_DupValue(ctx, object->prop' in l)
    d['quickjs.c'] = once(q, block, once(block,pos,
        pic.macro_lines('            own_miss_streak_reset(site);') + pos))
    r = d['read_ic_opcodes.inc']
    pos = next(l for l in r.splitlines(True) if 'RDI_COUNT(hits);' in l)
    d['read_ic_opcodes.inc'] = once(r,pos,pic.macro_lines(
        '                    if (!keep) own_miss_streak_reset(site);') + pos)


def write_mru(d):
    pic.write(d)
    r = d['store_transition_runtime.inc']
    d['store_transition_runtime.inc'] = r[:r.index('static void st_drop_entry(')] + (
        HERE / 'write_mru.inc').read_text()


def frozen(label, mode):
    _, src = nest.sources(label, mode)
    if label == BASE and mode == 'release':
        manifest = json.loads((PREVIOUS / BASE / 'builds/release.json').read_text())
        assert {n:sha256(s.encode()).hexdigest() for n,s in src.items()} == manifest['sources']
    return src


def prepare_v2(src, mode):
    q = src['quickjs.c']
    src['quickjs.c'] = once(q, '#include "read_ic_runtime.inc"',
        '#define PIC_COUNT(k) ' + ('WB_ADD(k)' if mode == 'counts' else '((void)0)') +
        '\n#include "read_ic_runtime.inc"')
    if mode == 'counts':
        wb = once(src['whitebox.inc'], 'W_NEST_CHILD, W_COUNT',
                  'W_NEST_CHILD, ' + ', '.join(COUNTERS) + ', W_COUNT')
        src['whitebox.inc'] = once(wb, '"nested_child_fast"\n',
            '"nested_child_fast", '+', '.join(map(json.dumps,COUNTERS.values()))+'\n')
    typed_extra(src, mode == 'counts')
    pic.lazy(src)


def sources(label, mode):
    parent = frozen(BASE,mode)
    if label == BASE:
        return parent,parent
    v2 = parent.copy()
    prepare_v2(v2, mode)
    if label == V2:
        return parent,v2
    candidate = v2.copy()
    if label == 'PROTO_MRU':
        proto_mru(candidate, mode == 'counts')
    elif label == 'OWN_MRU':
        own_mru(candidate, mode == 'counts')
    else:
        candidate = frozen('ORTHO_STORE_NEST',mode)
        prepare_v2(candidate, mode)
        write_mru(candidate)
    return v2,candidate


def build(modes, labels):
    ideas.HERE,ideas.sources = HERE,sources
    for mode in modes:
        for label in labels:
            if label != BASE or mode == 'release':
                ideas.build(label,mode)


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('modes', nargs='+', choices=('release','counts','sanitize'))
    cli.add_argument('--label', choices=LABELS, action='append')
    args = cli.parse_args()
    build(args.modes, args.label or LABELS)
