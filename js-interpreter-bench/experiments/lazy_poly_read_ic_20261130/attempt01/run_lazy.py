"""One full Release pass and separate IC path counts."""
import argparse
from collections import defaultdict
import csv
import importlib.util
import json
import os
import subprocess

from build_lazy import HERE, LABEL, single, common

spec = importlib.util.spec_from_file_location('prior_harness', single.DUAL/'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
runner.HERE = HERE
runner.LABEL = LABEL
runner.FOCUS = {'Richards', 'DeltaBlue', 'RayTrace', 'Splay', 'PdfJS', 'Typescript', '3d-raytrace', 'Gameboy'}

MICRO = {
    # (fusion hits, eligible slow-path entries, strike sets, clears, upgrades, side hits, MEGA)
    'stable': (120,0,0,0,0,0,0),
    'rare': (1000,1,1,1,0,0,0),
    'alternating': (60,60,60,59,0,0,0),
    'poly4': (30,4,1,0,1,90,0),
    'mega': (0,125,1,0,1,0,1),
}
KEYS = ['arg0_fuse_hit','rdi_fallback','strike_set','strike_clear','poly_upgrade','poly_hit','mega_enter']


def check_counts(row):
    lines = [l.split(':',1)[1] for l in row['stderr'].splitlines() if l.startswith('WB_COUNTS:')]
    assert len(lines) == 1, row
    payload = json.loads(lines[0])
    c = payload['counters']
    assert payload['total_dispatch'] == sum(payload['opcodes'].values())
    assert c['rdi_enter'] == c['rdi_own_hit'] + c['poly_hit'] + c['rdi_fallback']
    assert c['rdi2_enter'] == c['rdi2_own_hit'] + c['rdi2_proto_hit'] + c['rdi2_fallback']
    assert c['poly_hit'] <= c['poly_probe']
    return c


runner.counts = check_counts


def validate():
    os.sched_setaffinity(0, {2})
    out = HERE/'validation'
    for name, expected in MICRO.items():
        r = runner.invoke('counts', [HERE/'paths.js', name], out/f'{name}.json')
        counts = check_counts(r)
        actual = tuple(counts[k] for k in KEYS)
        assert actual == expected, (name, counts)
        print('PATH_PASS', name, actual, flush=True)

    for script in [HERE/'semantics.js', runner.TESTS/'property_reads.js', runner.TESTS/'safety.js',
                   runner.PARENT/'semantics.js']:
        name = script.stem + ('_parent' if script.parent == runner.PARENT else '')
        r = runner.invoke('release', ['--std', script], out/f'{name}.json')
        if script.parent == runner.TESTS:
            prev = runner.PARENT/'validation01'/f'{script.stem}.SPARSE.release.json'
            assert r['stdout'] == json.loads(prev.read_text())['stdout']
        if script.parent == HERE:
            assert r['stdout'].strip() == 'LAZY_POLY_SEMANTICS_PASS'

    work = HERE/'builds/work/release'
    objs = [work/'.obj'/f'{name}.o' for name in ('dtoa','libregexp','libunicode','cutils')]
    exe = out/'allocator'
    cmd = ['gcc', '-O0', '-g', '-fwrapv', '-D_GNU_SOURCE', '-DHAVE_CLOSEFROM',
           '-DCONFIG_VERSION="'+(work/'VERSION').read_text().strip()+'"',
           '-I', str(work), str(HERE/'allocator.c'), *map(str, objs),
           '-lm','-lpthread','-ldl','-o', str(exe)]
    for test, command in [('allocator_build', cmd), ('allocator', [str(exe)])]:
        result = subprocess.run(command, env=common.ENV, capture_output=True, text=True, timeout=120)
        common.save(out/f'{test}.json', dict(command=command, exit_code=result.returncode,
                                            stdout=result.stdout, stderr=result.stderr))
        result.check_returncode()
        if test == 'allocator':
            print(result.stdout.strip(), flush=True)
    common.save(out/'gate.json', dict(status='PASS', oom='PASS', serialization='PASS', rom='PASS'))


def sanitize():
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for script in [HERE/'semantics.js', runner.TESTS/'property_reads.js', runner.TESTS/'safety.js',
                   runner.PARENT/'semantics.js']:
        name = script.stem + ('_parent' if script.parent == runner.PARENT else '')
        result = runner.invoke('sanitize', ['--std', script], HERE/'validation'/f'{name}.sanitizer.json', env=env)
        assert not result['stderr']
    common.save(HERE/'validation/sanitizer_gate.json', dict(ASan='PASS', UBSan='PASS', LSan='not run'))


def report():
    history = runner.PARENT/'analysis/comparison.csv'
    with history.open() as f:
        prev = {(r['suite'],r['case']):r for r in csv.DictReader(f)}
    single_history = {}
    for suite in runner.SUITES:
        with (single.HERE/f'{suite}.csv').open() as f:
            single_history.update({(r['suite'],r['case']):r for r in csv.DictReader(f)})
    new = json.loads((HERE/'release/samples.json').read_text())
    old_timed = {(r['suite'],r['case']):r for r in json.loads((runner.PARENT/'timing01/samples.json').read_text())
                 if r['label'] == 'SPARSE'}
    assert len({(r['suite'],r['case']) for r in new}) == len(new) == 43
    rows = []
    for r in new:
        key = r['suite'], r['case']
        baseline, same_id = prev[key], single_history[key]
        assert r['N'] == int(baseline['N']) == int(same_id['N'])
        assert r['script_sha256'] == old_timed[key]['script_sha256']
        rows.append(dict(suite=r['suite'], case=r['case'], name=r['name'], group=r['group'], N=r['N'],
                         SPARSE_ms=float(baseline['SPARSE_ms']), single_ms=float(same_id['compact_single_ms']),
                         lazy_ms=r['ms'], vs_SPARSE_pct=100*(r['ms']/float(baseline['SPARSE_ms'])-1),
                         vs_single_pct=100*(r['ms']/float(same_id['compact_single_ms'])-1)))
    lines = ['# 惰性多态读 IC 与两次失配策略', '',
             '新版每项一个无插桩 Release 进程。SPARSE 与 16B 单槽取自历史批次。比较为跨批次单轮筛选。',
             '固定 CPU 2，输入哈希与 N 和 SPARSE 相同。耗时单位 ms/Run，负数表示更快。', '']
    summary = {}
    for suite in runner.SUITES:
        subset = [r for r in rows if r['suite'] == suite]
        common.csvout(HERE/f'{suite}.csv', subset)
        values = {}
        for field in ['SPARSE_ms','single_ms','lazy_ms']:
            groups = defaultdict(list)
            for r in subset:
                groups[r['group'] if suite == 'octane' else r['case']].append(r[field])
            assert len(groups) == (14 if suite == 'octane' else 26)
            values[field] = runner.gm(runner.gm(v) for v in groups.values())
        values['vs_SPARSE_pct'] = 100*(values['lazy_ms']/values['SPARSE_ms']-1)
        values['vs_single_pct'] = 100*(values['lazy_ms']/values['single_ms']-1)
        summary[suite] = values
        lines += [f'## {suite}', '',
                  '| 项目 | SPARSE | 16B 单槽 | 惰性多态 | 相对 SPARSE | 相对 16B 单槽 |',
                  '|---|---:|---:|---:|---:|---:|']
        for r in subset + [dict(name='**整体 GM**', **values)]:
            lines.append(f'|{r["name"]}|{r["SPARSE_ms"]:.4f}|{r["single_ms"]:.4f}|{r["lazy_ms"]:.4f}|'
                         f'{r["vs_SPARSE_pct"]:+.2f}%|{r["vs_single_pct"]:+.2f}%|')
        lines.append('')
    lines += ['## 定向诊断', '', '| 输入 | 融合命中 | 回退 | strike 置位 | strike 清除 | 升级 | 侧池命中 | 进入 MEGA |',
              '|---|---:|---:|---:|---:|---:|---:|---:|']
    for name in MICRO:
        c = check_counts(json.loads((HERE/'validation'/f'{name}.json').read_text()))
        lines.append(f'|{name}|'+'|'.join(f'{c[k]:,}' for k in KEYS)+'|')
    lines += ['', '每个样例计时或计数之前先用 A 预热。rare 是一次 B 后跟 1000 次 A。严格 A/B 轮转会由每次 A 命中清除 strike。',
              'poly4 的前缀为 B、B、C、D，升级后 A 保留融合并缓存 B/C/D。第五种布局触发 MEGA。', '']
    cfile = HERE/'counts/samples.json'
    if cfile.exists():
        counters = ['strike_set','strike_clear','poly_upgrade','poly_hit','mega_enter','mega_bypass','pool_grow']
        lines += ['## 基准独立计数（区间合计）', '',
                  '| 项目 | 置位 | 清除 | 升级 | 侧池命中 | 进入 MEGA | MEGA 合格回退 | 池扩容 |',
                  '|---|---:|---:|---:|---:|---:|---:|---:|']
        counted = json.loads(cfile.read_text())
        for r in counted:
            lines.append(f'|{r["name"]}|'+'|'.join(f'{r["counters"][k]:,}' for k in counters)+'|')
        lines += ['', '计数仅覆盖 Run，升级、MEGA、扩容是区间内的事件次数。Setup 已发生的状态迁移不在这些列内。']
        archive = json.loads((runner.PARENT/'counts01/samples.json').read_text())
        ref = {(r['suite'],r['case']):r['counts']['counters'] for r in archive if r['label'] == 'SPARSE'}
        lines += ['', '| 项目 | 融合命中 SPARSE→新版 | 普通回退 SPARSE→新版 |',
                  '|---|---:|---:|']
        for r in counted:
            a, b = ref[r['suite'],r['case']], r['counters']
            hits = [c['arg0_fuse_hit']+c['loc0_fuse_hit'] for c in (a,b)]
            lines.append(f'|{r["name"]}|{hits[0]:,} → {hits[1]:,}|'
                         f'{a["rdi_fallback"]:,} → {b["rdi_fallback"]:,}|')
        lines += ['', 'DeltaBlue、Gameboy 和 3d-raytrace 的大部分回退发生在进入 MEGA 之后。'
                  'Splay 的侧池实际减少了大量普通回退，但单轮耗时接近 SPARSE。'
                  '这些计数不能逐项解释跨批次 Release 的时间差。']
    (HERE/'results.md').write_text('\n'.join(lines)+'\n')
    common.save(HERE/'summary.json', dict(suites=summary, SPARSE_source=str(history),
                                         SPARSE_sha256=common.sha(history)))
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['validate','release','counts','sanitize','report'])
    mode = parser.parse_args().mode
    actions = {'validate':validate,'sanitize':sanitize,'report':report}
    if mode in actions:
        actions[mode]()
    else:
        runner.bench(mode)
