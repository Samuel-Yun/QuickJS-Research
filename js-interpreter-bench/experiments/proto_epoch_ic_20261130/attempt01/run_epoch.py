"""Measure one Release process per case and compare archived SPARSE times."""
import argparse
from collections import defaultdict
import csv
import importlib.util
import json
import os
import subprocess

from build_epoch import HERE, LABEL, single, common

spec = importlib.util.spec_from_file_location('prior_harness', single.DUAL/'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
runner.HERE = HERE
runner.LABEL = LABEL
runner.FOCUS = {'Richards', 'DeltaBlue', 'EarleyBoyer.Earley', 'EarleyBoyer.Boyer',
                'Typescript', 'PdfJS', 'RayTrace', 'NavierStokes', 'access-binary-trees'}


def check_counts(row):
    stats = [json.loads(line.split(':',1)[1]) for line in row['stderr'].splitlines()
             if line.startswith('WB_COUNTS:')]
    assert len(stats) == 1, row
    report = stats[0]
    assert report['total_dispatch'] == sum(report['opcodes'].values())
    c = report['counters']
    assert c['rdi_enter'] + c['rdi2_enter'] == (
        c['rdi_own_hit'] + c['rdi2_own_hit'] + c['rdi_fallback'] + c['rdi2_fallback'] +
        c['epoch_proto_hit'] + c['epoch_absent_hit'])
    assert c['ctor_reject'] <= c['ctor_recheck']
    return c


runner.counts = check_counts


def validate():
    os.sched_setaffinity(0, {2})
    out = HERE/'validation'
    tests = runner.TESTS
    script = HERE/'semantics.js'
    r = runner.invoke('release', ['--std', script], out/'semantic.json')
    assert r['stdout'].strip() == 'PROTO_EPOCH_SEMANTICS_PASS'
    ref_path = out/'semantic.SPARSE.json'
    if ref_path.exists():
        ref = json.loads(ref_path.read_text())
        assert ref['exit_code'] == 0 and ref['script_sha256'] == common.sha(script)
    else:
        ref = common.capture('SPARSE', script, ref_path)
    assert ref['stdout'] == r['stdout']
    c = check_counts(runner.invoke('counts', ['--std', script], out/'semantic.counts.json'))
    assert c['epoch_proto_hit'] >= 240 and c['epoch_absent_hit'] >= 120, c
    assert c['ctor_ticket'] >= 120, c
    print('COUNTS_PASS', c['epoch_proto_hit'], c['epoch_absent_hit'], c['ctor_ticket'], flush=True)
    for source in [tests/'property_reads.js', tests/'safety.js', single.DUAL/'semantics.js']:
        row = runner.invoke('release', ['--std', source], out/(source.stem+'.release.json'))
        if source.parent == tests:
            old = runner.PARENT/'validation01'/f'{source.stem}.SPARSE.release.json'
            assert row['stdout'] == json.loads(old.read_text())['stdout']

    work = HERE/'builds/work/release'
    objects = [work/'.obj'/f'{name}.o' for name in ('quickjs','dtoa','libregexp','libunicode','cutils')]
    exe = out/'serialization'
    subprocess.run(['gcc', '-I', str(work), str(tests/'serialization.c'), *map(str, objects),
                    '-lm','-lpthread','-ldl','-o', str(exe)], check=True)
    result = subprocess.check_output([str(exe)], text=True)
    assert result.strip() == 'PREPARED_SERIALIZATION_ROM_PASS'
    common.save(out/'gate.json', dict(status='PASS', serialization=result.strip()))


def lifecycle():
    out = HERE/'validation'
    work = HERE/'builds/work/release'
    objs = [work/'.obj'/f'{name}.o' for name in ('dtoa','libregexp','libunicode','cutils')]
    exe = out/'epoch_lifecycle'
    cmd = ['gcc', '-O0', '-g', '-fwrapv', '-D_GNU_SOURCE', '-DHAVE_CLOSEFROM',
           '-DCONFIG_VERSION="'+(work/'VERSION').read_text().strip()+'"',
           '-I', str(work), str(HERE/'epoch_lifecycle.c'), *map(str, objs),
           '-lm', '-lpthread', '-ldl', '-o', str(exe)]
    for name, command in [('epoch_lifecycle_build', cmd), ('epoch_lifecycle', [str(exe)])]:
        result = subprocess.run(command, env=common.ENV, capture_output=True, text=True, timeout=120)
        common.save(out/(name+'.json'), dict(command=command, exit_code=result.returncode,
                    stdout=result.stdout, stderr=result.stderr))
        result.check_returncode()
        if name == 'epoch_lifecycle':
            print(result.stdout.strip(), flush=True)
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for name, script in [('epoch', HERE/'semantics.js'), ('compact', single.DUAL/'semantics.js'),
                         ('property_reads', runner.TESTS/'property_reads.js'), ('safety', runner.TESTS/'safety.js')]:
        r = runner.invoke('sanitize', ['--std', script], out/(name+'.sanitizer.json'), env=env)
        assert not r['stderr']
    common.save(out/'lifecycle_gate.json', dict(ASan='PASS', UBSan='PASS', LSan='not run',
                                              epoch_saturation='PASS', cross_realm='PASS'))


def report():
    history = runner.PARENT/'analysis/comparison.csv'
    with history.open() as f:
        old = {(r['suite'], r['case']):r for r in csv.DictReader(f)}
    rows = []
    for r in json.loads((HERE/'release/samples.json').read_text()):
        p = old[r['suite'], r['case']]
        assert r['N'] == int(p['N'])
        baseline = float(p['SPARSE_ms'])
        rows.append(dict(suite=r['suite'], case=r['case'], name=r['name'], group=r['group'], N=r['N'],
                         SPARSE_ms=baseline, epoch_ms=r['ms'], change_percent=100*(r['ms']/baseline-1)))
    assert len({(r['suite'], r['case']) for r in rows}) == len(rows) == 43
    lines = ['# PROTO_EPOCH_IC', '',
             '跨批次单轮筛选。新版 Release 每项一个新进程，SPARSE 用历史单轮成绩。',
             '固定 CPU 2，沿用同一输入、N、校验和 Run 边界。单位为 ms/Run，负数表示耗时下降。', '']
    summary = {}
    for suite in runner.SUITES:
        subset = [r for r in rows if r['suite'] == suite]
        common.csvout(HERE/f'{suite}.csv', subset)
        values = {}
        for col in ['SPARSE_ms','epoch_ms']:
            groups = defaultdict(list)
            for r in subset:
                groups[r['group'] if suite == 'octane' else r['case']].append(r[col])
            assert len(groups) == (14 if suite == 'octane' else 26)
            values[col] = runner.gm(runner.gm(v) for v in groups.values())
        values['change_percent'] = 100*(values['epoch_ms']/values['SPARSE_ms']-1)
        summary[suite] = values
        lines += [f'## {suite}', '', '| 项目 | SPARSE | PROTO_EPOCH_IC | 耗时变化 |', '|---|---:|---:|---:|']
        for r in subset + [dict(name='**整体 GM**', **values)]:
            lines.append(f'|{r["name"]}|{r["SPARSE_ms"]:.4f}|{r["epoch_ms"]:.4f}|{r["change_percent"]:+.2f}%|')
        lines.append('')
    cfile = HERE/'counts/samples.json'
    if cfile.exists():
        counters = ['epoch_proto_hit','epoch_absent_hit','epoch_proto_fill','epoch_absent_fill',
                    'ctor_ticket','ctor_recheck','ctor_reject']
        lines += ['## 独立诊断（统计覆盖区间全部 N 次 Run）', '',
                  '| 项目 | 原型命中 | 不存在命中 | 原型填槽 | 不存在填槽 | 构造跳过链检查 | 构造重新检查 | 构造链拒绝 |',
                  '|---|---:|---:|---:|---:|---:|---:|---:|']
        counted = json.loads(cfile.read_text())
        for r in counted:
            lines.append(f'|{r["name"]}|'+'|'.join(f'{r["counters"][k]:,}' for k in counters)+'|')
        lines += ['', '原型命中包含原版已有的一层原型读与新增的多层读取。计数进程未用于正式计时。']
        archived = json.loads((runner.PARENT/'counts01/samples.json').read_text())
        by_name = {r['name']:r['counts'] for r in archived if r['label'] == 'SPARSE'}
        observed = {r['name']:r for r in counted}
        lines += ['', '同口径原型命中对照：']
        for name in ['Richards', 'DeltaBlue']:
            before = by_name[name]['counters']['rdi2_proto_hit']
            after = observed[name]['counters']['epoch_proto_hit']
            lines.append(f'- {name}：{before:,} → {after:,}。')
        tree = 'access-binary-trees'
        tree_row = observed[tree]
        tree_wb = json.loads(next(s.split(':',1)[1] for s in tree_row['stderr'].splitlines()
                                   if s.startswith('WB_COUNTS:')))
        lines += ['', f'{tree} 的独立诊断中，Run 总分派 {by_name[tree]["total_dispatch"]:,} → {tree_wb["total_dispatch"]:,}。'
                  '诊断版触发了大量构造快路，正式 Release 依然回退，两组数据不能当作同一进程的行为。'
                  'NavierStokes 的三条新增快路命中为零。单轮时间不足以确定这些回退来源。']
    (HERE/'results.md').write_text('\n'.join(lines)+'\n')
    common.save(HERE/'summary.json', dict(suites=summary,parent_source=str(history),
                                         parent_sha256=common.sha(history)))
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['validate','release','counts','lifecycle','report'])
    mode = parser.parse_args().mode
    actions = {'validate':validate,'lifecycle':lifecycle,'report':report}
    if mode in actions:
        actions[mode]()
    else:
        runner.bench(mode)
