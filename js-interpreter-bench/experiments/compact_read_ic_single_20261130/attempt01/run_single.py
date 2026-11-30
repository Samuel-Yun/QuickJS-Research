"""Validate and time the compact single-slot engine with the previous harness."""
import argparse
from collections import defaultdict
import csv
import importlib.util
import json
import subprocess

from build_single import DUAL, HERE, LABEL, common

spec = importlib.util.spec_from_file_location('dual_runner', DUAL/'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
runner.HERE = HERE
runner.LABEL = LABEL


def validate():
    out = HERE/'validation'
    tests = runner.TESTS
    semantics = DUAL/'semantics.js'
    for script in [tests/'property_reads.js', tests/'safety.js', runner.PARENT/'semantics.js', semantics]:
        name = script.stem + ('_old' if script.parent == runner.PARENT else '')
        row = runner.invoke('release', ['--std', script], out/(name+'.json'))
        if script.parent == tests:
            ref = runner.PARENT/'validation01'/f'{script.stem}.SPARSE.release.json'
            assert row['stdout'] == json.loads(ref.read_text())['stdout']
        if script == semantics:
            assert row['stdout'].strip() == 'COMPACT_SEMANTICS_PASS'

    for kind, pick, expected_sum, hits, falls in [
        ('stable', 'a', 360, 120, 0),
        ('alternating', 'i & 1 ? b : a', 480, 0, 120),
    ]:
        text = '''(function() {
function read(o) { return o.x; }
var a = {x: 3, a: 0}, b = {pad: 99, x: 5};
for (var i = 0; i < 24; i++) read(@PICK@);
var total = 0;
__wb_begin();
for (var i = 0; i < 120; i++) total += read(@PICK@);
__wb_end();
if (total !== @SUM@) throw Error('wrong checksum');
})();
'''
        p = out/f'{kind}.js'
        p.write_text(text.replace('@PICK@', pick).replace('@SUM@', str(expected_sum)))
        c = runner.counts(runner.invoke('counts', [p], out/f'{kind}.json'))
        assert c['arg0_fuse_attempt'] == 120 and c['arg0_fuse_hit'] == hits
        assert c['rdi_fallback'] == c['rdi_own_update'] == falls
        assert c['secondary_probe'] == c['secondary_hit'] == 0
        print('MICRO_PASS', kind, hits, falls, flush=True)
    work = HERE/'builds/work/release'
    objects = [work/'.obj'/f'{name}.o' for name in ('quickjs','dtoa','libregexp','libunicode','cutils')]
    exe = out/'serialization'
    subprocess.run(['gcc', '-I', str(work), str(tests/'serialization.c'), *map(str, objects),
                    '-lm','-lpthread','-ldl','-o', str(exe)], check=True)
    result = subprocess.check_output([str(exe)], text=True)
    assert result.strip() == 'PREPARED_SERIALIZATION_ROM_PASS'
    common.save(out/'gate.json', dict(status='PASS', serialization=result.strip()))


def lifecycle():
    # Run the same ID checks against the single-slot field names.
    text = (DUAL/'shape_ids.c').read_text()
    text = text.replace('site->shape_id[0]', 'site->shape_id').replace('site->offset[0]', 'site->prop_offset')
    (HERE/'shape_ids.c').write_text(text)
    (HERE/'semantics.js').write_text((DUAL/'semantics.js').read_text())
    runner.lifecycle()


def report():
    history = runner.PARENT/'analysis/comparison.csv'
    with history.open() as f:
        parent = {(r['suite'], r['case']):r for r in csv.DictReader(f)}
    new = json.loads((HERE/'release/samples.json').read_text())
    assert len({(r['suite'], r['case']) for r in new}) == len(new) == 43
    rows = []
    for r in new:
        old = parent[r['suite'], r['case']]
        assert r['N'] == int(old['N'])
        baseline, single = float(old['SPARSE_ms']), r['ms']
        rows.append(dict(suite=r['suite'], case=r['case'], name=r['name'], group=r['group'], N=r['N'],
                         SPARSE_ms=baseline, compact_single_ms=single,
                         change_percent=100*(single/baseline-1)))
    lines = ['# 单槽 shape ID 与冻结 SPARSE', '',
             'SPARSE 用上一轮 40B 双槽实验中现场测得的历史单轮成绩。新版 Release 每项一个新进程。本表为跨批次单轮筛选。',
             '相同 CPU 2、GCC、输入、N、校验和计时边界。单位为 ms/Run，负数表示耗时下降。', '']
    summary = {}
    for suite in runner.SUITES:
        subset = [r for r in rows if r['suite'] == suite]
        common.csvout(HERE/f'{suite}.csv', subset)
        columns = ('SPARSE_ms','compact_single_ms')
        values = {}
        for col in columns:
            groups = defaultdict(list)
            for r in subset:
                groups[r['group'] if suite == 'octane' else r['case']].append(r[col])
            assert len(groups) == (14 if suite == 'octane' else 26)
            values[col] = runner.gm(runner.gm(v) for v in groups.values())
        values['change_percent'] = 100*(values['compact_single_ms']/values['SPARSE_ms']-1)
        summary[suite] = values
        lines += [f'## {suite}', '', '| 项目 | SPARSE | 16B 单槽 | 耗时变化 |', '|---|---:|---:|---:|']
        for r in subset + [dict(name='**整体 GM**', **values)]:
            lines.append(f'|{r["name"]}|{r["SPARSE_ms"]:.4f}|{r["compact_single_ms"]:.4f}|{r["change_percent"]:+.2f}%|')
        lines.append('')
    cfile = HERE/'counts/samples.json'
    if cfile.exists():
        lines += ['## 重点项目的独立计数', '',
                  '| 项目 | 融合命中 父→新 | handler 单槽命中 父→新 | 回退 父→新 | 更新 父→新 |',
                  '|---|---:|---:|---:|---:|']
        for r in json.loads(cfile.read_text()):
            c = r['counters']
            old = parent[r['suite'],r['case']]
            changes = [('fused_hits', c['arg0_fuse_hit']+c['loc0_fuse_hit']),
                       ('handler_main_hits', c['rdi_own_hit']),
                       ('normal_lookups', c['rdi_fallback']), ('updates',c['rdi_own_update'])]
            lines.append(f'|{r["name"]}|'+'|'.join(f'{int(old["SPARSE_"+k]):,} → {v:,}' for k,v in changes)+'|')
    (HERE/'results.md').write_text('\n'.join(lines)+'\n')
    common.save(HERE/'summary.json', dict(suites=summary, parent_source=str(history),
        parent_sha256=common.sha(history)))
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['validate','release','counts','lifecycle','report'])
    mode = parser.parse_args().mode
    actions = {'validate':validate, 'lifecycle':lifecycle, 'report':report}
    if mode in actions:
        actions[mode]()
    else:
        runner.bench(mode)
