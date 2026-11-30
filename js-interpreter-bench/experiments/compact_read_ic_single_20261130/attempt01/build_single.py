"""Build the 16-byte single-slot read IC and emit a patch against frozen SPARSE."""
import argparse
import difflib
import json
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
DUAL = HERE.parents[1]/'compact_read_ic_20261130/attempt01'
sys.path.insert(0, str(DUAL))
import build as dual

common = dual.common
once = common.once
LABEL = 'COMPACT_READ_IC_SINGLE'


def sources(mode):
    base = common.base('SPARSE')
    # Reuse the tested ID lifecycle and the atom-only bytecode cleanup.
    _, compact = dual.sources('release')
    src = base.copy()
    src['edge_strong_helpers.inc'] = compact['edge_strong_helpers.inc']
    q = compact['quickjs.c']
    q = once(q, 'site->offset[1] != RDI_PROTO_MARK)', '!site->holder_id)')
    src['quickjs.c'] = q.replace('site->shape_id[0]', 'site->shape_id').replace('site->offset[0]', 'site->prop_offset')

    types = base['read_ic_types.h']
    start = types.index('#if RDI_CAPACITY')
    end = types.index('typedef struct RDIFunctionDiag', start)
    src['read_ic_types.h'] = types[:start] + '''/* One cached read. An inherited read stores both receiver and holder IDs. */
typedef struct ReadICSite {
    uint32_t shape_id;
    uint32_t holder_id;
    uint32_t prop_offset;
    JSAtom atom;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 16, "compact single-slot read record");
''' + types[end:]

    runtime = compact['read_ic_runtime.inc']
    start = runtime.index('static force_inline uint32_t rdi_probe')
    end = runtime.index('static void rdi_free', start)
    src['read_ic_runtime.inc'] = runtime[:start] + '''static force_inline uint32_t rdi_probe(ReadICSite *s, uint32_t id RDI_DPARAM)
{
    RDI_COUNT(comparisons);
    return s->shape_id == id ? s->prop_offset : UINT32_MAX;
}

static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    RDI_COUNT(updates);
    s->shape_id = shape->shape_id;
    s->holder_id = 0;
    s->prop_offset = offset;
}

static force_inline void v6_proto_update(JSContext *ctx, ReadICSite *s,
                                        JSShape *receiver, JSShape *holder,
                                        uint32_t offset)
{
    s->shape_id = receiver->shape_id;
    s->holder_id = holder->shape_id;
    s->prop_offset = offset;
}

''' + runtime[end:]

    r = base['read_ic_opcodes.inc']
    for old, new in [
        ('site->holder_shape == holder->shape', 'site->holder_id == holder->shape->shape_id'),
        ('keep && site->holder_shape', 'keep && site->holder_id'),
        ('site->shape == p->shape', 'site->shape_id == p->shape->shape_id'),
        ('rdi_probe(site, p->shape RDI_DARG(d))', 'rdi_probe(site, p->shape->shape_id RDI_DARG(d))'),
        ('origin->shape->is_hashed && p->shape->is_hashed)', 'origin->shape->shape_id != SHAPE_ID_UNCACHEABLE && p->shape->shape_id != SHAPE_ID_UNCACHEABLE)'),
        ('else if (!p->shape->is_hashed)', 'else if (p->shape->shape_id == SHAPE_ID_UNCACHEABLE)'),
    ]:
        r = once(r, old, new)
    src['read_ic_opcodes.inc'] = r
    if mode == 'counts':
        dual.parent_build.counters(src, LABEL)
        dual.extra_counts.apply(src, LABEL)
    return base, src


def build(mode):
    base, src = sources(mode)
    out = HERE/'builds'
    work = out/'work'/mode
    stamp = out/f'{mode}.json'
    if stamp.exists():
        m = json.loads(stamp.read_text())
        assert common.sha(work/'qjs') == m['binary_sha256']
        assert all((work/n).read_text() == data for n, data in src.items())
        return
    for n, data in src.items():
        p = work/n
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(data)
    if mode == 'release':
        delta = []
        for n, data in src.items():
            if data != base[n]:
                delta.extend(difflib.unified_diff(base[n].splitlines(keepends=True),
                    data.splitlines(keepends=True), fromfile='a/'+n, tofile='b/'+n))
        (HERE/(LABEL+'.patch')).write_text(''.join(delta))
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
    parser.add_argument('modes', nargs='+', choices=['release', 'counts', 'sanitize'])
    for mode in parser.parse_args().modes:
        build(mode)
