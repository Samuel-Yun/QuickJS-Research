"""Validate real PIC states and measure one interleaved pass of both suites."""
import argparse
from collections import defaultdict
import csv
import math
import os
from pathlib import Path
import statistics
import subprocess
import sys

sys.dont_write_bytecode = True
from build_poly4 import FROZEN, HERE, LABELS, save

EXPERIMENTS = HERE.parents[1]
# Reuse the original catalog, script signatures, timer protocol, and validators.
import importlib.util
runner_path = EXPERIMENTS / 'compact_read_ic_20261130/attempt01'
sys.path.insert(0, str(runner_path))
spec = importlib.util.spec_from_file_location('frozen_runner', runner_path / 'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
common = runner.common


def select(label):
    runner.HERE = HERE / label
    runner.LABEL = label


def validate(mode):
    output = HERE / LABELS[1] / 'validation'
    output.mkdir(parents=True, exist_ok=True)
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')

    def checked(name, argv, *, allow_warnings=False):
        proc = subprocess.run(list(map(str, argv)), env=env, capture_output=True, text=True)
        save(output / f'{name}.{mode}.json', dict(command=list(map(str, argv)), exit_code=proc.returncode,
             stdout=proc.stdout, stderr=proc.stderr))
        assert proc.returncode == 0 and (allow_warnings or not proc.stderr), (name, proc.stderr)
        return proc.stdout

    select(LABELS[0])
    parent = runner.engine('release')['binary']
    select(LABELS[1])
    candidate = runner.engine(mode)['binary']
    for script in (FROZEN / 'tests/single_slot.js', runner.TESTS / 'property_reads.js',
                   runner.TESTS / 'safety.js', HERE / 'portable.js'):
        expected = checked(f'{script.stem}.parent', [parent, '--std', script])
        assert checked(script.stem, [candidate, '--std', script]) == expected

    source = Path(candidate).parent
    obj = source / ('.obj/asan/ubsan' if mode == 'sanitize' else '.obj')
    sanitizer = ['-fsanitize=address,undefined', '-fno-omit-frame-pointer', '-no-pie'] if mode == 'sanitize' else []
    libraries = [obj / f'{name}.o' for name in ('dtoa', 'libregexp', 'libunicode', 'cutils')]
    common_args = [*sanitizer, '-I', source]
    fixture = output / f'poly_state_{mode}'
    checked('poly_state_build', ['gcc', '-O0', '-g', '-fwrapv', '-D_GNU_SOURCE', '-DHAVE_CLOSEFROM',
            '-DCONFIG_VERSION="'+(source/'VERSION').read_text().strip()+'"',
            *common_args, HERE / 'poly_state.c', *libraries, '-lm', '-lpthread', '-ldl', '-o', fixture], allow_warnings=True)
    print(checked('poly_state', [fixture]), end='', flush=True)
    serialized = output / f'portable_{mode}.c'
    checked('qjsc', [source / 'qjsc', '-e', '-o', serialized, HERE / 'portable.js'])
    exe = output / f'portable_{mode}'
    checked('portable_build', ['gcc', *common_args, serialized, obj / 'quickjs-libc.o',
            obj / 'quickjs.o', *libraries, '-lm', '-lpthread', '-ldl', '-o', exe], allow_warnings=True)
    assert checked('portable_run', [exe]).strip() == 'PORTABLE_PASS'
    save(output / f'{mode}.gate.json', dict(status='PASS', qjsc='PASS', leak_sanitizer='not run'))
    print('VALIDATION PASS', mode, flush=True)


def measure():
    assert (HERE / LABELS[1] / 'validation/sanitize.gate.json').is_file()
    os.sched_setaffinity(0, {2})
    for path, digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS / path) == digest
    records, order = [], []
    for suite in runner.SUITES:
        for i, case in enumerate(common.CATALOG['cases'][suite]):
            print('CASE', suite, case['name'], flush=True)
            for label in LABELS if i % 2 == 0 else reversed(LABELS):
                select(label)
                records.append(runner.sample(suite, case, 'release'))
                order.append([suite, case['case'], label])
    save(HERE / 'samples.json', records)
    save(HERE / 'protocol.json', dict(cpu=2, TZ='Asia/Shanghai', LC_ALL='C',
         repeats=1, first_Run_included=True, order=order))
    reference, candidate = LABELS
    totals = {}
    doc = ['# TAGGED_POLY4_IC 单轮结果', '',
           '同批交错，每项每版一个进程。耗时为 ms/Run，负值表示候选更快。', '']
    for suite in runner.SUITES:
        groups = defaultdict(list)
        rows = []
        for case in common.CATALOG['cases'][suite]:
            src = [r for r in records if r['suite'] == suite and r['case'] == case['case']]
            values = {row['label']: row['ms'] for row in src}
            row = dict(name=case['name'], N=case['N'], **values,
                       change_pct=100 * (values[candidate] / values[reference] - 1))
            rows.append(row)
            groups[case['group']].append(values)
        assert len(rows) == (17 if suite=='octane' else 26)
        assert len(groups) == (14 if suite=='octane' else 26)
        with (HERE / f'{suite}.csv').open('w', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=rows[0].keys())
            writer.writeheader()
            writer.writerows(rows)
        gm = {label: math.exp(statistics.mean(statistics.mean(math.log(r[label]) for r in group)
                                 for group in groups.values())) for label in LABELS}
        totals[suite] = dict(**gm, change_pct=100 * (gm[candidate] / gm[reference] - 1),
                             best=min(rows, key=lambda r: r['change_pct']),
                             worst=max(rows, key=lambda r: r['change_pct']))
        doc.extend([f'## {suite}', '', f'| 项目 | {reference} | {candidate} | 变化 |',
                    '|---|---:|---:|---:|'])
        for row in [*rows, dict(name='**GM**', **totals[suite])]:
            doc.append(f"| {row['name']} | {row[reference]:.5f} | {row[candidate]:.5f} | {row['change_pct']:+.2f}% |")
        doc.append('')
    save(HERE / 'summary.json', totals)
    (HERE / 'results.md').write_text('\n'.join(doc))
    print('RESULT', totals, flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('command', choices=('verify', 'verify-sanitize', 'measure'))
    cmd = p.parse_args().command
    if cmd == 'measure':
        measure()
    else:
        validate('release' if cmd == 'verify' else 'sanitize')
