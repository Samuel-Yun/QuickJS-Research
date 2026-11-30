"""Generate a patch against READ_IC_2SLOT and build isolated engine copies."""
import argparse
import difflib
import importlib.util
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PARENT = HERE.parents[1] / 'read_ic_2slot_20261130/attempt01'
sys.path.insert(0, str(PARENT))
import common
import candidate
import extra_counts

spec = importlib.util.spec_from_file_location('parent_build', PARENT/'build.py')
parent_build = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parent_build)
LABEL = 'COMPACT_READ_IC_MRU'
once = common.once


def replace_line(s, fragment, lines):
    matches = [line for line in s.splitlines(keepends=True) if fragment in line]
    assert len(matches) == 1, fragment
    new = ''.join(line.ljust(76) + '\\\n' for line in lines)
    return once(s, matches[0], new)


def apply(d):
    q = d['quickjs.c']
    q = once(q, '    uint8_t transition_edges_disabled;',
             '    uint8_t transition_edges_disabled;\n    uint32_t next_shape_id;')
    q = once(q, '    uint32_t hash_table[]; /* prop_hash_mask + 1 elements */',
             '    uint32_t shape_id; /* valid only for a published hashed layout */\n'
             '    uint32_t hash_table[]; /* prop_hash_mask + 1 elements */')
    q = once(q, 'static void js_shape_hash_link(JSRuntime *rt, JSShape *sh)',
             '''/* Zero is an empty IC slot. UINT32_MAX is an uncacheable shape.
   IDs are local to a runtime, and exhaustion never wraps or reuses an ID. */
#define SHAPE_ID_UNCACHEABLE UINT32_MAX

static void js_shape_hash_link(JSRuntime *rt, JSShape *sh)''')
    q = once(q, '    rt->shape_hash_count++;\n}',
             '''    rt->shape_hash_count++;
    sh->shape_id = rt->next_shape_id < SHAPE_ID_UNCACHEABLE - 1
                   ? ++rt->next_shape_id : SHAPE_ID_UNCACHEABLE;
}''')
    q = once(q, '    rt->shape_hash_count--;\n}',
             '    rt->shape_hash_count--;\n    sh->shape_id = SHAPE_ID_UNCACHEABLE;\n}')
    for tail in ['    return sh;', '    if (sh->proto) {']:
        q = once(q, '    sh->is_hashed = FALSE;\n' + tail,
                 '    sh->is_hashed = FALSE;\n    sh->shape_id = SHAPE_ID_UNCACHEABLE;\n' + tail)
    # Resize/compaction copies are only reached after unlink or dehashing.
    anchor = '    old_sh = sh;\n    sh = js_malloc(ctx, get_shape_size(new_hash_size, new_size));'
    assert q.count(anchor) == 2
    q = q.replace(anchor, '    assert(sh->shape_id == SHAPE_ID_UNCACHEABLE);\n' + anchor)
    # Publish the new ID once the complete descriptor layout is ready.
    q = once(q, '''    if (sh->is_hashed) {
        sh->hash = new_shape_hash;
        js_shape_hash_link(rt, sh);
    }
    /* Initialize the new shape property.''', '    /* Initialize the new shape property.')
    q = once(q, '    sh->hash_table[h] = sh->prop_count;\n    return 0;',
             '''    sh->hash_table[h] = sh->prop_count;
    if (sh->is_hashed) {
        sh->hash = new_shape_hash;
        js_shape_hash_link(rt, sh);
    }
    return 0;''')
    start = q.index('            for (uint32_t ri = 0; ri < b->read_ic_count; ri++)')
    end = q.index('            for(uint32_t fi=0;', start)
    q = q[:start] + q[end:]
    q = replace_line(q, 'site->shape == object->shape', [
        '            site->shape_id[0] == object->shape->shape_id) {'])
    q = replace_line(q, 'object->prop[site->prop_offset]', [
        '            *sp++ = JS_DupValue(ctx, object->prop[site->offset[0]].u.value);'])
    q = once(q, 'site->shape == p->shape && !site->holder_shape)',
             'site->shape_id[0] == p->shape->shape_id &&\n'
             '                        site->offset[1] != RDI_PROTO_MARK)')
    q = once(q, 'uint32_t offset = site->prop_offset;', 'uint32_t offset = site->offset[0];')
    d['quickjs.c'] = q
    d['edge_strong_helpers.inc'] = once(d['edge_strong_helpers.inc'],
        'sizeof(JSShape)==56,"shape layout unchanged"',
        'sizeof(JSShape)==64,"64-bit shape with inline ID"')

    types = d['read_ic_types.h']
    start = types.index('#if RDI_CAPACITY')
    end = types.index('typedef struct RDIFunctionDiag', start)
    d['read_ic_types.h'] = types[:start] + '''/* keep=0: two own entries. keep=1: one own entry, or receiver/holder IDs.
   The sentinel also lets put_field_shared reject prototype records. */
#define RDI_PROTO_MARK UINT16_MAX
typedef struct ReadICSite {
    uint32_t shape_id[2];
    uint16_t offset[2];
    JSAtom atom;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 16, "compact read record");
''' + types[end:]

    runtime = d['read_ic_runtime.inc']
    start = runtime.index('static force_inline uint32_t rdi_probe')
    end = runtime.index('static void rdi_free', start)
    runtime = runtime[:start] + '''static force_inline uint32_t rdi_probe(ReadICSite *s, uint32_t id RDI_DPARAM)
{
    RDI_COUNT(comparisons);
    return s->shape_id[0] == id ? s->offset[0] : UINT32_MAX;
}

static force_inline uint32_t rdi_promote_secondary(ReadICSite *s)
{
    uint32_t id = s->shape_id[1];
    uint16_t offset = s->offset[1];
    s->shape_id[1] = s->shape_id[0];
    s->offset[1] = s->offset[0];
    s->shape_id[0] = id;
    s->offset[0] = offset;
    return offset;
}

static force_inline void rdi_update(JSContext *ctx, ReadICSite *s,
                                    JSShape *shape, uint32_t offset, BOOL keep RDI_DPARAM)
{
    RDI_COUNT(updates);
    if (keep) {
        s->shape_id[1] = 0;
        s->offset[1] = 0;
    } else if (s->shape_id[0] != shape->shape_id) {
        s->shape_id[1] = s->shape_id[0];
        s->offset[1] = s->offset[0];
    }
    s->shape_id[0] = shape->shape_id;
    s->offset[0] = offset;
}

static force_inline void v6_proto_update(JSContext *ctx, ReadICSite *s, JSShape *receiver,
                                        JSShape *holder, uint32_t offset)
{
    s->shape_id[0] = receiver->shape_id;
    s->shape_id[1] = holder->shape_id;
    s->offset[0] = offset;
    s->offset[1] = RDI_PROTO_MARK;
}

''' + runtime[end:]
    start = runtime.index('#if RDI_CAPACITY', runtime.index('static void rdi_free'))
    end = runtime.index('#endif\n', start) + len('#endif\n')
    d['read_ic_runtime.inc'] = runtime[:start] + runtime[end:]

    r = d['read_ic_opcodes.inc']
    for old, new in [
        ('keep && site->holder_shape', 'keep && site->offset[1] == RDI_PROTO_MARK'),
        ('site->shape == p->shape', 'site->shape_id[0] == p->shape->shape_id'),
        ('site->holder_shape == holder->shape', 'site->shape_id[1] == holder->shape->shape_id'),
        ('holder->prop[site->prop_offset]', 'holder->prop[site->offset[0]]'),
        ('rdi_probe(site, p->shape RDI_DARG(d))', 'rdi_probe(site, p->shape->shape_id RDI_DARG(d))'),
    ]:
        r = once(r, old, new)
    start = r.index('                if (!keep && site->shape &&')
    end = r.index('\n            } ', start) + 1
    side = [
        '                if (!keep && site->shape_id[1] == p->shape->shape_id) {',
        '                    offset = rdi_promote_secondary(site);',
        '                    val = JS_DupValue(ctx, p->prop[offset].u.value);',
        '                    goto name ## _done;',
        '                }',
    ]
    r = r[:start] + ''.join(line.ljust(76) + '\\\n' for line in side) + r[end:]
    r = replace_line(r, 'origin->shape->is_hashed && p->shape->is_hashed)', [
        '                            origin->shape->shape_id != SHAPE_ID_UNCACHEABLE &&',
        '                            p->shape->shape_id != SHAPE_ID_UNCACHEABLE &&',
        '                            pr - p->prop < RDI_PROTO_MARK)'])
    r = replace_line(r, 'else if (!p->shape->is_hashed)', [
        '                    else if (p->shape->shape_id == SHAPE_ID_UNCACHEABLE) { RDI_REASON(unhashed); }'])
    start = r.index('                    else {', r.index('RDI_REASON(unhashed)'))
    end = r.index('\n                    }', r.index('rdi_update_own', start)) + 1
    r = r[:start] + ''.join(line.ljust(76) + '\\\n' for line in [
        '                    else if (pr - p->prop < RDI_PROTO_MARK) {',
        '                        RDI_REASON(own_miss);',
        '                        rdi_update(ctx, site, p->shape, pr - p->prop, keep RDI_DARG(d));',
    ]) + r[end:]
    d['read_ic_opcodes.inc'] = r


def sources(mode):
    before = common.base('READ_IC_2SLOT')
    candidate.apply(before)
    parent_stamp = PARENT/'builds/READ_IC_2SLOT.release.json'
    if parent_stamp.exists():
        import hashlib
        import json
        expected = json.loads(parent_stamp.read_text())['sources']
        assert expected == {k: hashlib.sha256(v.encode()).hexdigest() for k,v in before.items()}
    d = before.copy()
    apply(d)
    if mode == 'counts':
        parent_build.counters(d, LABEL)
        extra_counts.apply(d, LABEL)
        r = d['read_ic_opcodes.inc']
        d['read_ic_opcodes.inc'] = replace_line(r, 'if (!keep && site->shape_id[1]', [
            '                if (!keep) WB_ADD(W_SECOND_PROBE);',
            '                if (!keep && site->shape_id[1] == p->shape->shape_id) {',
            '                    WB_ADD(W_SECOND_HIT);',
        ])
    return before, d


def build(mode):
    import json
    import subprocess
    before, d = sources(mode)
    out = HERE/'builds'
    work = out/'work'/mode
    stamp = out/(mode+'.json')
    if stamp.exists():
        m = json.loads(stamp.read_text())
        assert common.sha(work/'qjs') == m['binary_sha256']
        assert all((work/n).read_text() == contents for n,contents in d.items())
        return
    for n, contents in d.items():
        p = work/n
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(contents)
    if mode == 'release':
        patch = ''.join(''.join(difflib.unified_diff(before[n].splitlines(keepends=True),
                d[n].splitlines(keepends=True), fromfile='a/'+n, tofile='b/'+n))
                for n in d if before[n] != d[n])
        (HERE/(LABEL+'.patch')).write_text(patch)
    cmd = ['make', '-j2', '-o', 'repl.c', 'qjs', 'qjsc']
    if mode == 'sanitize':
        cmd += ['CONFIG_ASAN=y', 'CONFIG_UBSAN=y']
    with (out/(mode+'.log')).open('w') as log:
        subprocess.run(cmd, cwd=work, env=common.ENV, stdout=log, stderr=subprocess.STDOUT, check=True)
    common.save(stamp, dict(binary=str(work/'qjs'), binary_sha256=common.sha(work/'qjs'),
               sources={n:common.sha(work/n) for n in d}, command=cmd,
               compiler=subprocess.check_output(['gcc','--version'], text=True).splitlines()[0]))
    print('BUILD_PASS', mode, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modes', nargs='+', choices=['release','counts','sanitize'])
    for mode in parser.parse_args().modes:
        build(mode)
