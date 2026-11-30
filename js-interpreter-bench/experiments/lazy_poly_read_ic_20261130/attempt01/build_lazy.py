"""Build the lazy polymorphic own-read IC and diff against frozen SPARSE."""
import argparse
import difflib
import json
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
SINGLE = HERE.parents[1]/'compact_read_ic_single_20261130/attempt01'
sys.path.insert(0, str(SINGLE))
import build_single as single

common = single.common
once = common.once
LABEL = 'LAZY_POLY_READ_IC'


def macro(*lines):
    return ''.join(line.ljust(76) + '\\\n' for line in lines)


def sources(mode):
    base, d = single.sources('release')
    q = d['quickjs.c']
    q = once(q, 'typedef struct FourSite FourSite;',
             'typedef struct FourSite FourSite;\ntypedef struct ReadPolyPool ReadPolyPool;')
    q = once(q, '    ReadICSite *read_ic_sites;',
             '    ReadICSite *read_ic_sites;\n    ReadPolyPool *read_ic_pool;')
    q = once(q, 'site->shape_id == object->shape->shape_id)',
             'site->shape_id && site->shape_id == object->shape->shape_id)')
    q = once(q, 'object->prop[site->prop_offset]', 'object->prop[rdi_own_offset(site)]')
    q = once(q, '                        !site->holder_id) {',
             '                        !site->holder_id && site->prop_offset < RDI_POLY) {')
    q = once(q, 'uint32_t offset = site->prop_offset;', 'uint32_t offset = site->prop_offset & RDI_PAYLOAD_MASK;')
    d['quickjs.c'] = q

    # Instrument the original anchors before replacing the own-read path.
    if mode == 'counts':
        single.dual.parent_build.counters(d, LABEL)
        single.dual.extra_counts.apply(d, LABEL)
        wb = d['whitebox.inc']
        wb = once(wb, 'W_FIND_OWN, W_COUNT', '''W_FIND_OWN,
    W_STRIKE_SET, W_STRIKE_CLEAR, W_POLY_UPGRADE, W_POOL_GROW, W_POOL_OOM,
    W_POLY_PROBE, W_POLY_HIT, W_POLY_ADD, W_MEGA_ENTER, W_MEGA_BYPASS, W_COUNT''')
        d['whitebox.inc'] = once(wb, '"own_descriptor_queries"\n', '''"own_descriptor_queries",
    "strike_set", "strike_clear", "poly_upgrade", "pool_grow", "pool_oom",
    "poly_probe", "poly_hit", "poly_add", "mega_enter", "mega_bypass"
''')

    runtime = d['read_ic_runtime.inc']
    d['poly_runtime.inc'] = (HERE/'poly_runtime.inc').read_text()
    prefix = '#define POLY_COUNT(name) WB_ADD(name)\n' if mode == 'counts' else ''
    runtime = once(runtime, 'static force_inline uint32_t rdi_probe',
                    prefix + '#include "poly_runtime.inc"\n\nstatic force_inline uint32_t rdi_probe')
    runtime = once(runtime, '    b->read_ic_sites = NULL;',
                   '    js_free_rt(rt, b->read_ic_pool);\n    b->read_ic_pool = NULL;\n    b->read_ic_sites = NULL;')
    d['read_ic_runtime.inc'] = runtime
    op = d['read_ic_opcodes.inc']
    # Zero shape ID is also the MEGA marker. No shape or pool probe there.
    start = op.index('                    offset = rdi_probe(site,')
    marker = op.rfind('\n', 0, start - 1) + 1
    end = op.index('\n                if (offset', start) + 1
    op = op[:marker] + macro(
        '                } else if (keep || site->shape_id) {',
        '                    offset = rdi_probe(site, p->shape->shape_id RDI_DARG(d));',
        '                } else {',
        '                    offset = UINT32_MAX;',
        '                }',
    ) + op[end:]
    anchor = next(l for l in op.splitlines(keepends=True) if 'val = JS_DupValue(ctx, p->prop[offset]' in l)
    op = once(op, anchor, macro(
        '                    if (!keep)',
        '                        offset = rdi_own_offset(site);',
    ) + anchor)
    anchor = next(l for l in op.splitlines(keepends=True) if 'RDI_COUNT(shape_misses)' in l)
    op = once(op, anchor, macro(
        '                if (!keep && (site->prop_offset & RDI_STATE_MASK) == RDI_POLY) {',
        '                    offset = rdi_poly_probe(b, site, p->shape->shape_id);',
        '                    if (offset != UINT32_MAX) {',
        '                        RDI_COUNT(hits);',
        '                        val = JS_DupValue(ctx, p->prop[offset].u.value);',
        '                        goto name ## _done;',
        '                    }',
        '                }',
    ) + anchor)
    anchor = next(l for l in op.splitlines(keepends=True) if 'rdi_update(ctx, site,' in l)
    if mode == 'counts':
        op = once(op, next(l for l in op.splitlines(keepends=True) if 'W_RDI2_OWN_UPDATE : W_RDI_UPDATE' in l), '')
    op = once(op, anchor, macro('                        if (keep) {') +
              (macro('                            WB_ADD(W_RDI2_OWN_UPDATE);') if mode == 'counts' else '') +
              macro(
                '                            rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d));',
                '                        } else {',
                '                            rdi_own_miss(ctx, b, site, p->shape->shape_id, pr - p->prop);',
                '                        }',
              ))
    d['read_ic_opcodes.inc'] = op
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
        delta = ''.join(line for n, data in src.items() if data != base.get(n) for line in
                        difflib.unified_diff(base.get(n,'').splitlines(keepends=True),
                            data.splitlines(keepends=True),
                            fromfile='a/'+n if n in base else '/dev/null', tofile='b/'+n))
        (HERE/(LABEL+'.patch')).write_text(delta)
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
