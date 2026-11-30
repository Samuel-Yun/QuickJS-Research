"""Independent diagnostics extending the previous whitebox counters."""
from common import once


def apply(d, label):
    q = d['quickjs.c']
    include = '#define WB_SPARSE 1\n#include "whitebox.inc"\n'
    q = once(q, include, '')
    q = once(q, '#include "read_ic_runtime.inc"', include + '#include "read_ic_runtime.inc"')
    d['quickjs.c'] = q
    r = d['read_ic_opcodes.inc']
    r = once(r, '                prs = find_own_property(&pr, p, atom);',
             '                if (!keep) WB_ADD(W_FIND_OWN); \\\n                prs = find_own_property(&pr, p, atom);')
    if label == 'READ_IC_2SLOT':
        r = once(r, '                    if (site->secondary_shape == p->shape) {',
                 '                    WB_ADD(W_SECOND_PROBE); \\\n                    if (site->secondary_shape == p->shape) { \\\n                        WB_ADD(W_SECOND_HIT);')
        runtime = d['read_ic_runtime.inc']
        runtime = once(runtime, '    JSShape *old_secondary = s->secondary_shape;',
                       '    JSShape *old_secondary = s->secondary_shape;\n'
                       '    WB_ADD(W_SECOND_MOVE);\n'
                       '    if (old_secondary) WB_ADD(W_SECOND_EVICT);')
        d['read_ic_runtime.inc'] = runtime
    d['read_ic_opcodes.inc'] = r
