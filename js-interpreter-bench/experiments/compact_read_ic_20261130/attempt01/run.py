"""Run the child once per case and compare with the archived parent batch."""
import argparse
import collections
import csv
import json
import math
import os
import statistics
import subprocess
import time

from build import HERE, LABEL, PARENT, common, once

TESTS = common.TESTS
SUITES = ('octane', 'sunspider')
FOCUS = {'DeltaBlue', 'Splay', '3d-raytrace', 'RayTrace', 'Typescript', 'Crypto.Decrypt'}


def engine(mode):
    m = json.loads((HERE/'builds'/f'{mode}.json').read_text())
    assert common.sha(m['binary']) == m['binary_sha256']
    return m


def invoke(mode, args, output, env=None):
    m = engine(mode)
    command = [m['binary'], *map(str, args)]
    start = time.monotonic()
    p = subprocess.run(command, env=env or common.ENV, capture_output=True, text=True, timeout=600)
    row = dict(label=LABEL, mode=mode, command=command, exit_code=p.returncode,
               stdout=p.stdout, stderr=p.stderr, wall_ms=(time.monotonic()-start)*1000,
               binary_sha256=m['binary_sha256'])
    common.save(output, row)
    if p.returncode != 0:
        raise RuntimeError(f'{output}: exit {p.returncode}\n{p.stderr[-3000:]}')
    return row


def counts(row):
    raw = [line.split(':', 1)[1] for line in row['stderr'].splitlines() if line.startswith('WB_COUNTS:')]
    assert len(raw) == 1, row
    d = json.loads(raw[0]); c = d['counters']
    assert d['total_dispatch'] == sum(d['opcodes'].values())
    for prefix in ['arg0', 'loc0']:
        assert c[prefix+'_fuse_attempt'] == c[prefix+'_fuse_hit'] + c[prefix+'_fuse_miss']
    assert c['rdi_enter'] == c['rdi_own_hit'] + c['secondary_hit'] + c['rdi_fallback']
    assert c['rdi2_enter'] == c['rdi2_own_hit'] + c['rdi2_proto_hit'] + c['rdi2_fallback']
    return c


def validate():
    out = HERE/'validation'
    for script in [TESTS/'property_reads.js', TESTS/'safety.js', PARENT/'semantics.js', HERE/'semantics.js']:
        row = invoke('release', ['--std', script], out/(script.stem + ('_parent' if script.parent == PARENT else '') + '.json'))
        if script.parent == TESTS:
            expected = json.loads((PARENT/'validation01'/f'{script.stem}.READ_IC_2SLOT.release.json').read_text())
            assert row['stdout'] == expected['stdout']
        if script.parent == HERE:
            assert row['stdout'].strip() == 'COMPACT_SEMANTICS_PASS'

    for kind, sequence, check, expected in [
        ('stable', '[a]', 360, (120, 0, 0)),
        ('alternating', '[a,b]', 480, (0, 120, 0)),
        ('three_shapes', '[a,b,c]', 600, (0, 0, 120)),
        ('phase', '[a]', 360, (119, 1, 0)),
    ]:
        warmup = ('for(var j=0;j<24;j++)readX(a); readX(b);' if kind == 'phase' else
                  'for(var j=0;j<24;j++)readX(seq[j%seq.length]);')
        script = out/f'{kind}.js'
        script.write_text(f'''(function() {{
function readX(o) {{ return o.x; }}
var a={{x:3,a:0}}, b={{pad:99,x:5}}, c={{pad:99,pad2:88,x:7}};
var seq={sequence};
{warmup}
var total=0;
__wb_begin();
for(var i=0;i<120;i++)total+=readX(seq[i%seq.length]);
__wb_end();
if(total!=={check})throw Error('wrong sum '+total);
}})();\n''')
        c = counts(invoke('counts', [script], out/f'{kind}.json'))
        actual = c['arg0_fuse_hit'], c['secondary_hit'], c['rdi_fallback']
        assert actual == expected, (kind, actual, expected)
        assert c['rdi_own_update'] == c['rdi_fallback']
        print('MICRO_PASS', kind, 'fusion/side/lookup', *actual, flush=True)

    work = HERE/'builds/work/release'
    exe = out/'serialization'
    objects = [work/'.obj'/f'{name}.o' for name in ('quickjs','dtoa','libregexp','libunicode','cutils')]
    subprocess.run(['gcc', '-I', str(work), str(TESTS/'serialization.c'),
                    *map(str, objects), '-lm','-lpthread','-ldl','-o', str(exe)], check=True)
    subprocess.run([str(exe)], check=True)
    common.save(out/'gate.json', {'status':'PASS'})


def lifecycle():
    out = HERE/'validation'
    out.mkdir(exist_ok=True)
    work = HERE/'builds/work/release'
    objects = [work/'.obj'/f'{name}.o' for name in ('dtoa','libregexp','libunicode','cutils')]
    exe = out/'shape_ids'
    build = ['gcc', '-O0', '-g', '-fwrapv', '-D_GNU_SOURCE', '-DHAVE_CLOSEFROM',
             '-DCONFIG_VERSION="'+(work/'VERSION').read_text().strip()+'"',
             '-I', str(work), str(HERE/'shape_ids.c'), *map(str, objects),
             '-lm', '-lpthread', '-ldl', '-o', str(exe)]
    for name, command in [('shape_ids_build', build), ('shape_ids', [str(exe)])]:
        result = subprocess.run(command, capture_output=True, text=True, env=common.ENV, timeout=120)
        common.save(out/(name+'.json'), dict(command=command, exit_code=result.returncode,
            stdout=result.stdout, stderr=result.stderr))
        result.check_returncode()
        if name == 'shape_ids':
            print(result.stdout.strip(), flush=True)
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for name, script in [('compact', HERE/'semantics.js'), ('cycles', PARENT/'semantics.js'),
                         ('property_reads', TESTS/'property_reads.js'), ('safety', TESTS/'safety.js')]:
        row = invoke('sanitize', ['--std', script], out/(name+'.sanitizer.json'), env=env)
        assert not row['stderr']
    common.save(out/'lifecycle_gate.json', dict(shape_ids='PASS', ASan='PASS', UBSan='PASS', LSan='not run'))


def sample(suite, case, mode):
    out = HERE/mode
    path = out/f'{suite}.{case["case"]}.json'
    original = TESTS/case['path']
    assert common.sha(original) == case['sha256']
    script = original
    if mode == 'counts':
        script = out/'scripts'/case['path']
        text = original.read_text()
        start, stop = (('  var started=now();','  var stopped=now();') if suite == 'octane' else
                       ('    __tebStarted = benchNow();','    __tebStopped = benchNow();'))
        text = once(text, start, start+'\n__wb_begin();')
        text = once(text, stop, '__wb_end();\n'+stop)
        script.parent.mkdir(parents=True, exist_ok=True)
        script.write_text(text)
    if path.exists():
        row = json.loads(path.read_text())
        if 'ms' in row:
            assert row['script_sha256'] == common.sha(script)
            assert row['binary_sha256'] == engine(mode)['binary_sha256']
            return row
        raise RuntimeError(f'Failed or incomplete record at {path}')
    args = ['--std', '-I', TESTS/'support/zlib_read.js'] if case['case'] == 'zlib.zlib' else []
    row = invoke(mode, [*args, script], path)
    prefix = 'OCTANE_IC_RESULT:' if suite == 'octane' else 'TEB_RESULT:'
    payloads = [json.loads(line[len(prefix):]) for line in row['stdout'].splitlines() if line.startswith(prefix)]
    assert len(payloads) == 1
    row.update(suite=suite, case=case['case'], name=case['name'], group=case['group'], N=case['N'],
               ms=common.validator.validate(payloads[0], suite, case),
               script_sha256=common.sha(script), original_sha256=case['sha256'])
    if mode == 'counts':
        row['counters'] = counts(row)
    common.save(path, row)
    print(mode, suite, case['name'], f'{row["ms"]:.5f}', flush=True)
    return row


def bench(mode):
    assert json.loads((HERE/'validation/gate.json').read_text())['status'] == 'PASS'
    os.sched_setaffinity(0, {2})
    for path, digest in common.CATALOG['support'].items():
        assert common.sha(TESTS/path) == digest
    cases = [(suite,c) for suite in SUITES for c in common.CATALOG['cases'][suite]
             if mode == 'release' or c['name'] in FOCUS]
    common.save(HERE/mode/'protocol.json', dict(CPU=2, compiler=engine(mode)['compiler'],
        timezone='Asia/Shanghai', locale='C', repetitions=1, warmup_calls=0,
        first_Run_included=True, cases=[(suite,c['case'],c['N']) for suite,c in cases]))
    rows = [sample(suite,c,mode) for suite,c in cases]
    common.save(HERE/mode/'samples.json', rows)


def gm(numbers):
    return math.exp(statistics.mean(math.log(n) for n in numbers))


def report():
    history = PARENT/'analysis/comparison.csv'
    with history.open() as f:
        old = {(r['suite'],r['case']):r for r in csv.DictReader(f)}
    rows = []
    for r in json.loads((HERE/'release/samples.json').read_text()):
        parent = old[r['suite'],r['case']]
        assert r['N'] == int(parent['N'])
        s, p, n = float(parent['SPARSE_ms']), float(parent['READ_IC_2SLOT_ms']), r['ms']
        rows.append(dict(suite=r['suite'],case=r['case'],name=r['name'],group=r['group'],N=r['N'],
            SPARSE_ms=s, READ_IC_2SLOT_ms=p, COMPACT_READ_IC_MRU_ms=n,
            vs_READ_IC_2SLOT_percent=100*(n/p-1),vs_SPARSE_percent=100*(n/s-1)))
    assert len(rows) == 43
    fields = ['SPARSE_ms','READ_IC_2SLOT_ms','COMPACT_READ_IC_MRU_ms']
    lines = ['# COMPACT_READ_IC_MRU', '',
        '与历史 READ_IC_2SLOT 及 SPARSE 的比较为跨批次单轮筛选。只运行了新版 Release。每项一个新进程。',
        '固定 CPU 2。沿用仓库输入、N、校验及计时边界。数值为 ms/Run，负数表示耗时下降。', '']
    summaries = {}
    for suite in SUITES:
        selected = [r for r in rows if r['suite'] == suite]
        common.csvout(HERE/(suite+'.csv'), selected)
        values = {}
        for field in fields:
            grouped = collections.defaultdict(list)
            for r in selected:
                grouped[r['group'] if suite == 'octane' else r['case']].append(r[field])
            assert len(grouped) == (14 if suite == 'octane' else 26)
            values[field] = gm(gm(v) for v in grouped.values())
        lines += [f'## {suite}', '', '| 项目 | 历史 SPARSE | 历史双槽父版 | 新版 | 相对双槽 | 相对 SPARSE |',
                  '|---|---:|---:|---:|---:|---:|']
        for r in selected + [dict(name='**GM**', **values,
             vs_READ_IC_2SLOT_percent=100*(values[fields[2]]/values[fields[1]]-1),
             vs_SPARSE_percent=100*(values[fields[2]]/values[fields[0]]-1))]:
            lines.append(f'|{r["name"]}|'+'|'.join(f'{r[f]:.4f}' for f in fields)
                +f'|{r["vs_READ_IC_2SLOT_percent"]:+.2f}%|{r["vs_SPARSE_percent"]:+.2f}%|')
        summaries[suite] = dict(GM=values,
            vs_READ_IC_2SLOT_percent=100*(values[fields[2]]/values[fields[1]]-1),
            vs_SPARSE_percent=100*(values[fields[2]]/values[fields[0]]-1))
        lines.append('')
    count_file = HERE/'counts/samples.json'
    if count_file.exists():
        lines += ['## 独立诊断', '',
            '| 项目 | 融合命中 父→新 | handler 主槽命中 父→新 | 副槽命中 父→新 | 普通回退 父→新 | 更新 父→新 |',
            '|---|---:|---:|---:|---:|---:|']
        for r in json.loads(count_file.read_text()):
            c = r['counters']
            p = old[r['suite'],r['case']]
            changes = [(int(p['READ_IC_2SLOT_'+field]),new) for field,new in [
                ('fused_hits',c['arg0_fuse_hit']+c['loc0_fuse_hit']),
                ('handler_main_hits',c['rdi_own_hit']),
                ('secondary_hits',c['secondary_hit']),('normal_lookups',c['rdi_fallback']),
                ('updates',c['rdi_own_update'])]]
            lines.append(f'|{r["name"]}|'+'|'.join(f'{prev:,} → {cur:,}' for prev,cur in changes)+'|')
        lines += ['', '每次副槽命中都执行一次提升。阶段切换微测中，切回副槽布局后连续读 120 次，第一次命中副槽，后 119 次融合命中。严格 A/B 交替的 120 次读取则全走副槽，两组都没有普通查找或填槽。',
                  '', 'DeltaBlue 的融合命中恢复到接近单槽 SPARSE 的水平，同时保留了副槽能力。3d-raytrace 的副槽命中主要转为 handler 主槽命中。耗时来自三处改动一起启用的版本。']
    common.save(HERE/'summary.json', dict(parent_source=str(history),parent_sha256=common.sha(history),suites=summaries))
    (HERE/'results.md').write_text('\n'.join(lines)+'\n')
    print(json.dumps(summaries, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['validate','lifecycle','release','counts','report'])
    mode = parser.parse_args().mode
    if mode == 'validate':
        validate()
    elif mode == 'lifecycle':
        lifecycle()
    elif mode == 'report':
        report()
    else:
        bench(mode)
