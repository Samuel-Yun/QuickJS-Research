#!/usr/bin/env python3
"""Run V8 Ignition --use-ic vs --no-use-ic on full Octane (17) + SunSpider (26) on native i9-14900."""
import collections
import csv
import hashlib
import json
import math
import os
from pathlib import Path
import statistics
import subprocess
import time

ROOT = Path(__file__).resolve().parent
PACKAGE = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache')
TESTS = PACKAGE / 'tests'
V8_DIR = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/native_octane_20261107/attempt01/work/V8_ON')
D8 = V8_DIR / 'd8'
SNAP = V8_DIR / 'snapshot_blob.bin'

CONDITIONS = {
    'V8_ON': ['--jitless', '--no-lazy', '--use-ic'],
    'V8_OFF': ['--jitless', '--no-lazy', '--no-use-ic'],
}


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate(payload, case):
    if (payload.get('case'), payload.get('N'), payload.get('phase'),
            payload.get('correctness'), payload.get('warmup_calls')) != (
            case['case'], case['N'], 'measure', 'PASS', 0):
        raise ValueError(f'Invalid result metadata for {case["case"]}: {payload}')
    elapsed = payload.get('elapsed_ms')
    if not isinstance(elapsed, (int, float)) or not math.isfinite(elapsed) or elapsed <= 0:
        raise ValueError('Invalid elapsed_ms')
    if not math.isclose(elapsed, payload['stop_ms'] - payload['start_ms'], abs_tol=1e-6):
        raise ValueError('Mismatched start/stop/elapsed')
    if 'checksums' in case and payload.get('checksum') not in case['checksums']:
        raise ValueError(f'Checksum mismatch: {payload.get("checksum")}')
    return elapsed / case['N']


def suite_gm(values_by_case, suite_cases):
    logs = collections.defaultdict(list)
    for c in suite_cases:
        logs[c['group']].append(math.log(values_by_case[c['case']]))
    return math.exp(statistics.mean(statistics.mean(v) for v in logs.values()))


def main():
    catalog = json.loads((TESTS / 'benchmarks.json').read_text())
    selected = [(s, c) for s in ['octane', 'sunspider'] for c in catalog['cases'][s]]

    os.sched_setaffinity(0, {2})
    env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')

    raw_path = ROOT / 'raw.jsonl'
    if raw_path.exists():
        raw_path.unlink()

    protocol = {
        'cpu': 2,
        'env': {'TZ': 'Asia/Shanghai', 'LANG': 'C', 'LC_ALL': 'C'},
        'd8': {'path': str(D8), 'sha256': sha(D8)},
        'snapshot_blob': {'path': str(SNAP), 'sha256': sha(SNAP)},
        'conditions': CONDITIONS,
        'repeats': 1,
    }
    (ROOT / 'protocol.json').write_text(json.dumps(protocol, indent=2) + '\n')

    samples = []
    t0 = time.perf_counter()
    for idx, (suite, case) in enumerate(selected):
        order = ['V8_ON', 'V8_OFF'] if idx % 2 == 0 else ['V8_OFF', 'V8_ON']
        print(f'[{idx+1:2d}/{len(selected)}] {suite}/{case["name"]} (N={case["N"]})', flush=True)
        for cond in order:
            cmd = [str(D8), f'--snapshot_blob={SNAP}', *CONDITIONS[cond], str(TESTS / case['path'])]
            s0 = time.perf_counter()
            r = subprocess.run(cmd, cwd=PACKAGE, env=env, capture_output=True, text=True, timeout=600)
            wall_ms = 1000 * (time.perf_counter() - s0)
            if r.returncode != 0:
                raise RuntimeError(f'{cond} failed on {case["case"]}: {r.stderr[-1000:]}')
            prefix = 'OCTANE_IC_RESULT:' if suite == 'octane' else 'TEB_RESULT:'
            lines = [ln[len(prefix):] for ln in r.stdout.splitlines() if ln.startswith(prefix)]
            if len(lines) != 1:
                raise RuntimeError(f'No unique result line for {case["case"]}: {r.stdout[-500:]}')
            payload = json.loads(lines[0])
            ms = validate(payload, case)
            row = {
                'suite': suite, 'case': case['case'], 'name': case['name'], 'group': case['group'],
                'N': case['N'], 'condition': cond, 'ms_per_Run': ms,
                'elapsed_ms': payload['elapsed_ms'], 'wall_ms': wall_ms,
            }
            samples.append(row)
            with raw_path.open('a') as f:
                f.write(json.dumps(row) + '\n')

        on_ms = [r['ms_per_Run'] for r in samples if r['case'] == case['case'] and r['condition'] == 'V8_ON'][0]
        off_ms = [r['ms_per_Run'] for r in samples if r['case'] == case['case'] and r['condition'] == 'V8_OFF'][0]
        ratio = off_ms / on_ms
        save_pct = 100 * (on_ms / off_ms - 1)
        print(f'   V8_ON={on_ms:.4f} ms  |  V8_OFF={off_ms:.4f} ms  |  OFF/ON={ratio:.2f}x  |  ON vs OFF={save_pct:+.2f}%', flush=True)

    data = {(r['case'], r['condition']): r['ms_per_Run'] for r in samples}
    summary = {'total_wall_s': time.perf_counter() - t0, 'suites': {}}
    md = [
        '# Native i9-14900：V8 Ignition `--use-ic` vs `--no-use-ic`（全套 Octane + SunSpider）',
        '',
        '同一官方 `d8 15.6.21`（`--jitless --no-lazy`），仅切换 `--use-ic` / `--no-use-ic`。',
        '固定 CPU 2、Asia/Shanghai、C locale，与仓库 QuickJS 基准完全相同的输入文件、固定 N、校验与计时边界；每项两条件各跑 1 个独立新进程，逐项交替先后顺序。',
        '',
        '## 整体 GM 汇总',
        '',
        '| 套件 | V8_ON (`--use-ic`) GM | V8_OFF (`--no-use-ic`) GM | OFF / ON | 开启 IC 耗时降幅 (`ON/OFF − 1`) |',
        '|---|---:|---:|---:|---:|',
    ]

    csv_rows = []
    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        on_map = {c['case']: data[(c['case'], 'V8_ON')] for c in scases}
        off_map = {c['case']: data[(c['case'], 'V8_OFF')] for c in scases}
        gm_on = suite_gm(on_map, scases)
        gm_off = suite_gm(off_map, scases)
        summary['suites'][suite] = {
            'V8_ON_gm': gm_on, 'V8_OFF_gm': gm_off,
            'OFF_over_ON': gm_off / gm_on,
            'ON_vs_OFF_pct': 100 * (gm_on / gm_off - 1),
        }
        md.append(f'| {suite} | {gm_on:.4f} | {gm_off:.4f} | **{gm_off/gm_on:.2f}x** | **{100*(gm_on/gm_off-1):+.2f}%** |')

    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        md += [
            '',
            f'## {suite} 逐项明细',
            '',
            '| 项目 | N | V8_ON (ms/Run) | V8_OFF (ms/Run) | OFF / ON | 开启 IC 耗时降幅 (`ON/OFF − 1`) |',
            '|---|---:|---:|---:|---:|---:|',
        ]
        for c in scases:
            ck = c['case']
            on_ms = data[(ck, 'V8_ON')]
            off_ms = data[(ck, 'V8_OFF')]
            ratio = off_ms / on_ms
            save = 100 * (on_ms / off_ms - 1)
            md.append(f'| {c["name"]} | {c["N"]} | {on_ms:.4f} | {off_ms:.4f} | {ratio:.2f}x | {save:+.2f}% |')
            csv_rows.append({
                'suite': suite, 'case': ck, 'name': c['name'], 'group': c['group'], 'N': c['N'],
                'V8_ON_ms': on_ms, 'V8_OFF_ms': off_ms, 'OFF_over_ON': ratio, 'ON_vs_OFF_pct': save,
            })
        s = summary['suites'][suite]
        md.append(f'| **GM** | — | **{s["V8_ON_gm"]:.4f}** | **{s["V8_OFF_gm"]:.4f}** | **{s["OFF_over_ON"]:.2f}x** | **{s["ON_vs_OFF_pct"]:+.2f}%** |')

    with (ROOT / 'summary.csv').open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(csv_rows[0].keys()))
        w.writeheader()
        w.writerows(csv_rows)
    (ROOT / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
    (ROOT / 'results.md').write_text('\n'.join(md) + '\n')
    print('\nDONE in', round(time.perf_counter() - t0, 1), 's', flush=True)
    for suite in ['octane', 'sunspider']:
        s = summary['suites'][suite]
        print(f'{suite:10s}: V8_ON={s["V8_ON_gm"]:.4f}  V8_OFF={s["V8_OFF_gm"]:.4f}  OFF/ON={s["OFF_over_ON"]:.2f}x  ON/OFF={s["ON_vs_OFF_pct"]:+.2f}%')


if __name__ == '__main__':
    main()
