"""Build and validate the keep=1-only four-slot experiment."""
import argparse
import json
import math
import os
from pathlib import Path
import statistics
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'attempt01'
sys.path.insert(0, str(PREVIOUS))
import build_poly4 as build

LABELS = ('COMPACT_SINGLE_IC', 'METHOD_PIC4')
build.HERE, build.LABELS = HERE, LABELS
build.PATCH = HERE / 'COMPACT_SINGLE_IC-to-METHOD_PIC4.patch'
build.FROZEN = HERE.parents[2] / 'compact_single_ic'
import run as previous
runner, common = previous.runner, previous.common

MODERN = HERE.parents[1] / 'modern_benchmarks_20261203/attempt01'
AWFY = (
    ('DeltaBlue', 12000), ('Richards', 100), ('Json', 100), ('CD', 250),
    ('Havlak', 1500), ('Bounce', 1500), ('List', 1500), ('Mandelbrot', 500),
    ('NBody', 250000), ('Permute', 1000), ('Queens', 1000), ('Sieve', 3000),
    ('Storage', 1000), ('Towers', 600),
)
WTB = ('acorn', 'babylon', 'chai', 'coffeescript', 'espree', 'jshint',
       'lebab', 'prepack', 'uglify-js')


def external_sample(label, suite, name, inner=None):
    engine = runner.engine('release')
    if suite == 'awfy':
        script = MODERN / 'awfy_driver.js'
        args = [name, '1', str(inner)]
        cwd = MODERN
        prefix = 'AWFY_RESULT:'
    else:
        script = MODERN / 'js2_drivers' / f'{name}.js'
        args = []
        cwd = MODERN / 'repos/jetstream2'
        prefix = 'JS2_RESULT:'
    path = runner.HERE / 'release' / f'{suite}.{name}.json'
    stamp = dict(script_sha256=build.digest(script), binary_sha256=engine['binary_sha256'])
    if path.is_file():
        row = json.loads(path.read_text())
        if 'ms' in row:
            assert all(row[k] == v for k, v in stamp.items())
            return row

    command = [engine['binary'], '--std', str(script), *args]
    proc = subprocess.run(command, cwd=cwd, env=common.ENV, timeout=300,
                          text=True, capture_output=True)
    row = dict(label=label, suite=suite, name=name, case=name, group=name, N=1,
               command=command, cwd=str(cwd), stdout=proc.stdout, stderr=proc.stderr,
               exit_code=proc.returncode, **stamp)
    build.save(path, row)
    proc.check_returncode()
    payload, = (json.loads(line[len(prefix):]) for line in proc.stdout.splitlines()
                if line.startswith(prefix))
    assert payload['name'] == name and payload['iters'] == 1
    if suite == 'awfy':
        assert payload['inner'] == inner
    assert not proc.stderr and math.isfinite(payload['ms']) and payload['ms'] > 0
    row.update(ms=payload['ms'], payload=payload)
    build.save(path, row)
    print(label, suite, name, f"{row['ms']:.5f}", flush=True)
    return row


def cases():
    for suite in runner.SUITES:
        for case in common.CATALOG['cases'][suite]:
            yield suite, case['case'], case
    for name, inner in AWFY:
        yield 'awfy', name, inner
    for prefix in WTB:
        yield 'wtb', f'{prefix}-wtb', None


def compare(records, labels, output, plans):
    totals = {}
    markdown = ['# METHOD_PIC4 对照结果', '',
                '同批交错，每项每版一个新进程。单位为 ms/Run。', '']
    lookup = {(r['suite'], r['case'], r['label']): r for r in records}
    for suite in dict.fromkeys(s for s, _, _ in plans):
        rows = []
        groups = {}
        for s, case_id, _ in plans:
            if s != suite:
                continue
            pair = [lookup[suite, case_id, label] for label in labels]
            values = {row['label']: row['ms'] for row in pair}
            delta = 100 * (pair[1]['ms'] / pair[0]['ms'] - 1)
            rows.append(dict(name=pair[0]['name'], N=pair[0]['N'], **values, change_pct=delta))
            groups.setdefault(pair[0]['group'], []).append(values)

        def group_log(group, label):
            return statistics.mean(math.log(r[label]) for r in group)

        gm = {label: math.exp(statistics.mean(group_log(g, label) for g in groups.values()))
              for label in labels}
        pct = 100 * (gm[labels[1]] / gm[labels[0]] - 1)
        totals[suite] = dict(gm, change_pct=pct, count=len(rows), faster=sum(r['change_pct'] < 0 for r in rows))
        common.csvout(output / f'{suite}.csv', rows)
        markdown.extend([f'## {suite}', '', f'| 项目 | {labels[0]} | {labels[1]} | 变化 |',
                         '|---|---:|---:|---:|'])
        for r in [*rows, dict(name='**GM**', **gm, change_pct=pct)]:
            markdown.append(f"| {r['name']} | {r[labels[0]]:.5f} | {r[labels[1]]:.5f} | {r['change_pct']:+.2f}% |")
        markdown.append('')
    build.save(output / 'summary.json', totals)
    (output / 'results.md').write_text('\n'.join(markdown))
    print('RESULT', totals, flush=True)


def measure():
    os.sched_setaffinity(0, {2})
    assert (HERE / LABELS[1] / 'validation/sanitize.gate.json').is_file()
    for path, digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS / path) == digest
    records = []
    plans = list(cases())
    for i, (suite, case, config) in enumerate(plans):
        print('CASE', suite, case, flush=True)
        for label in LABELS if i % 2 == 0 else reversed(LABELS):
            previous.select(label)
            if suite in runner.SUITES:
                records.append(runner.sample(suite, config, 'release'))
            else:
                records.append(external_sample(label, suite, case, config))
    build.save(HERE / 'samples.json', records)
    build.save(HERE / 'protocol.json', dict(cpu=2, TZ=common.ENV['TZ'], LC_ALL=common.ENV['LC_ALL'],
        repeats=1, order=[[r['suite'], r['case'], r['label']] for r in records]))
    compare(records, LABELS, HERE, plans)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('actions', nargs='+', choices=('release', 'sanitize', 'assembly', 'verify', 'measure'))
    for action in p.parse_args().actions:
        if action == 'release':
            for label in LABELS:
                build.build(label, action)
        elif action == 'sanitize':
            build.build(LABELS[1], action)
        elif action == 'assembly':
            build.assembly()
        elif action == 'verify':
            for mode in ('release', 'sanitize'):
                previous.validate(mode)
        else:
            measure()
