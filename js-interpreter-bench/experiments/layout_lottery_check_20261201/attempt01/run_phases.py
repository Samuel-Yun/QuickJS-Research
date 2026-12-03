#!/usr/bin/env python3
"""Measure A and SPARSE across all four 16B phases inside a 64B cache line (mod64 = 0, 16, 32, 48)."""
import collections
import csv
import hashlib
import json
import math
import os
from pathlib import Path
import statistics
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent
PACKAGE = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache')
TESTS = PACKAGE / 'tests'
PHASES = [0, 16, 32, 48]
ENGINES = ['A', 'SPARSE']
DEFAULT_PHASE = {'A': 48, 'SPARSE': 16}


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate(payload, case):
    if (payload.get('case'), payload.get('N'), payload.get('phase'),
            payload.get('correctness'), payload.get('warmup_calls')) != (
            case['case'], case['N'], 'measure', 'PASS', 0):
        raise ValueError(f'Invalid result metadata for {case["case"]}')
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

    binaries = {}
    for eng in ENGINES:
        for ph in PHASES:
            p = ROOT / f'qjs_{eng}_m{ph:02d}'
            if not p.is_file():
                raise SystemExit(f'Missing binary: {p}')
            binaries[(eng, ph)] = p

    os.sched_setaffinity(0, {2})
    env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')

    keys = [(eng, ph) for ph in PHASES for eng in ENGINES]  # 8 variants
    raw_path = ROOT / 'raw.jsonl'
    if raw_path.exists():
        raw_path.unlink()

    protocol = {
        'cpu': 2,
        'env': {'TZ': 'Asia/Shanghai', 'LANG': 'C', 'LC_ALL': 'C'},
        'phases': PHASES,
        'default_phase': DEFAULT_PHASE,
        'binaries': {f'{e}_m{p:02d}': {'path': str(b), 'sha256': sha(b)} for (e, p), b in binaries.items()},
    }
    (ROOT / 'protocol.json').write_text(json.dumps(protocol, indent=2) + '\n')

    samples = []
    t0 = time.perf_counter()
    for idx, (suite, case) in enumerate(selected):
        # Rotate starting position across cases to avoid ordering bias
        rot = idx % len(keys)
        order = keys[rot:] + keys[:rot]
        print(f'[{idx+1:2d}/{len(selected)}] {suite}/{case["name"]} (N={case["N"]})', flush=True)
        for eng, ph in order:
            b = binaries[(eng, ph)]
            cmd = [str(b)]
            if case['case'] == 'zlib.zlib':
                cmd += ['--std', '-I', str(TESTS / 'support/zlib_read.js')]
            cmd.append(str(TESTS / case['path']))
            s0 = time.perf_counter()
            r = subprocess.run(cmd, cwd=PACKAGE, env=env, capture_output=True, text=True, timeout=600)
            wall_ms = 1000 * (time.perf_counter() - s0)
            if r.returncode != 0:
                raise RuntimeError(f'{eng}_m{ph:02d} failed on {case["case"]}: {r.stderr[-1000:]}')
            prefix = 'OCTANE_IC_RESULT:' if suite == 'octane' else 'TEB_RESULT:'
            lines = [ln[len(prefix):] for ln in r.stdout.splitlines() if ln.startswith(prefix)]
            if len(lines) != 1:
                raise RuntimeError(f'No unique result line for {case["case"]}')
            payload = json.loads(lines[0])
            ms = validate(payload, case)
            row = {
                'suite': suite, 'case': case['case'], 'name': case['name'], 'group': case['group'],
                'N': case['N'], 'engine': eng, 'phase': ph, 'ms_per_Run': ms,
                'elapsed_ms': payload['elapsed_ms'], 'wall_ms': wall_ms,
            }
            samples.append(row)
            with raw_path.open('a') as f:
                f.write(json.dumps(row) + '\n')
        # Print quick summary for this case
        a_vals = [r['ms_per_Run'] for r in samples if r['case'] == case['case'] and r['engine'] == 'A']
        s_vals = [r['ms_per_Run'] for r in samples if r['case'] == case['case'] and r['engine'] == 'SPARSE']
        print(f'   A med={statistics.median(a_vals):.4f} [{min(a_vals):.4f}..{max(a_vals):.4f}]  '
              f'SPARSE med={statistics.median(s_vals):.4f} [{min(s_vals):.4f}..{max(s_vals):.4f}]  '
              f'med Δ={100*(statistics.median(s_vals)/statistics.median(a_vals)-1):+.2f}%', flush=True)

    # Aggregate
    data = {(r['case'], r['engine'], r['phase']): r['ms_per_Run'] for r in samples}
    csv_rows = []
    md = [
        '# A 与 SPARSE 的 4 相位（64B 缓存行平移）去布局彩票对照',
        '',
        '保持默认 `-O2` 编译参数与源码指令完全不变，仅在 `JS_CallInternal` 之前插入不可达 NOP 填充，',
        '使 `A` 与 `SPARSE` 各自精确覆盖 64B 缓存行内全部 4 个 16B 对齐相位（`mod 64 = 0, 16, 32, 48`）。',
        '默认未填充二进制中：`A` 位于 `mod64=48`，`SPARSE` 位于 `mod64=16`。',
        '',
        '每项每版（共 8 个二进制）一个独立新进程，固定 CPU 2、Asia/Shanghai、C locale，按项目轮换顺序。',
        '单位 `ms/Run`，负数表示 `SPARSE` 更快。',
        '',
        '## 整体 GM 汇总',
        '',
        '| 套件 | 口径 | A GM | SPARSE GM | SPARSE 相对 A | 说明 |',
        '|---|---|---:|---:|---:|---|',
    ]

    summary_json = {'total_wall_s': time.perf_counter() - t0, 'suites': {}}

    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        # Default single binary pair: A_m48 vs SPARSE_m16
        a_def = {c['case']: data[(c['case'], 'A', DEFAULT_PHASE['A'])] for c in scases}
        s_def = {c['case']: data[(c['case'], 'SPARSE', DEFAULT_PHASE['SPARSE'])] for c in scases}
        gm_a_def = suite_gm(a_def, scases)
        gm_s_def = suite_gm(s_def, scases)

        # Per-case 4-phase median
        a_med = {c['case']: statistics.median([data[(c['case'], 'A', p)] for p in PHASES]) for c in scases}
        s_med = {c['case']: statistics.median([data[(c['case'], 'SPARSE', p)] for p in PHASES]) for c in scases}
        gm_a_med = suite_gm(a_med, scases)
        gm_s_med = suite_gm(s_med, scases)

        # Per-case 4-phase geometric mean
        a_g4 = {c['case']: math.exp(statistics.mean([math.log(data[(c['case'], 'A', p)]) for p in PHASES])) for c in scases}
        s_g4 = {c['case']: math.exp(statistics.mean([math.log(data[(c['case'], 'SPARSE', p)]) for p in PHASES])) for c in scases}
        gm_a_g4 = suite_gm(a_g4, scases)
        gm_s_g4 = suite_gm(s_g4, scases)

        # Each individual phase GM
        a_ph_gm = {p: suite_gm({c['case']: data[(c['case'], 'A', p)] for c in scases}, scases) for p in PHASES}
        s_ph_gm = {p: suite_gm({c['case']: data[(c['case'], 'SPARSE', p)] for c in scases}, scases) for p in PHASES}

        md.append(f'| {suite} | **默认单二进制** (`A@m48` vs `SPARSE@m16`) | {gm_a_def:.4f} | {gm_s_def:.4f} | **{100*(gm_s_def/gm_a_def-1):+.2f}%** | 原版冻结默认对齐 |')
        md.append(f'| {suite} | **4 相位中位数（去彩票）** | {gm_a_med:.4f} | {gm_s_med:.4f} | **{100*(gm_s_med/gm_a_med-1):+.2f}%** | 逐项取 4 相位中位数再算 GM |')
        md.append(f'| {suite} | **4 相位几何均值（去彩票）** | {gm_a_g4:.4f} | {gm_s_g4:.4f} | **{100*(gm_s_g4/gm_a_g4-1):+.2f}%** | 逐项取 4 相位 GM 再算总 GM |')

        summary_json['suites'][suite] = {
            'default': {'A': gm_a_def, 'SPARSE': gm_s_def, 'pct': 100 * (gm_s_def / gm_a_def - 1)},
            'median4': {'A': gm_a_med, 'SPARSE': gm_s_med, 'pct': 100 * (gm_s_med / gm_a_med - 1)},
            'geomean4': {'A': gm_a_g4, 'SPARSE': gm_s_g4, 'pct': 100 * (gm_s_g4 / gm_a_g4 - 1)},
            'per_phase_gm': {'A': a_ph_gm, 'SPARSE': s_ph_gm},
        }

    md += ['', '## 各独立相位 GM 一览', '',
           '| 套件 | 引擎 | mod64=0 | mod64=16 | mod64=32 | mod64=48 | 相位极差 (max/min−1) |',
           '|---|---|---:|---:|---:|---:|---:|']
    for suite in ['octane', 'sunspider']:
        for eng in ENGINES:
            g = summary_json['suites'][suite]['per_phase_gm'][eng]
            vals = [g[p] for p in PHASES]
            spread = 100 * (max(vals) / min(vals) - 1)
            def_p = DEFAULT_PHASE[eng]
            cells = [f'**{g[p]:.4f}**' if p == def_p else f'{g[p]:.4f}' for p in PHASES]
            md.append(f'| {suite} | {eng} | ' + ' | '.join(cells) + f' | {spread:.2f}% |')

    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        md += ['', f'## {suite} 逐项明细', '',
               '| 项目 | A 默认(m48) | SPARSE 默认(m16) | 默认 Δ | A 4相位中位 | SPARSE 4相位中位 | **去彩票 Δ** | SPARSE 4相位 [m00 / m16 / m32 / m48] | SPARSE 极差 |',
               '|---|---:|---:|---:|---:|---:|---:|---|---:|']
        for c in scases:
            ck = c['case']
            ad = data[(ck, 'A', 48)]
            sd = data[(ck, 'SPARSE', 16)]
            av = [data[(ck, 'A', p)] for p in PHASES]
            sv = [data[(ck, 'SPARSE', p)] for p in PHASES]
            am = statistics.median(av)
            sm = statistics.median(sv)
            sp_spread = 100 * (max(sv) / min(sv) - 1)
            s_str = ' / '.join(f'{v:.2f}' for v in sv)
            md.append(f'| {c["name"]} | {ad:.4f} | {sd:.4f} | {100*(sd/ad-1):+.2f}% | {am:.4f} | {sm:.4f} | **{100*(sm/am-1):+.2f}%** | {s_str} | {sp_spread:.1f}% |')
            csv_rows.append({
                'suite': suite, 'case': ck, 'name': c['name'], 'group': c['group'], 'N': c['N'],
                'A_m00': av[0], 'A_m16': av[1], 'A_m32': av[2], 'A_m48_default': av[3], 'A_med4': am,
                'SPARSE_m00': sv[0], 'SPARSE_m16_default': sv[1], 'SPARSE_m32': sv[2], 'SPARSE_m48': sv[3], 'SPARSE_med4': sm,
                'default_pct': 100 * (sd / ad - 1), 'median4_pct': 100 * (sm / am - 1),
                'SPARSE_spread_pct': sp_spread,
            })

    with (ROOT / 'summary.csv').open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(csv_rows[0].keys()))
        w.writeheader()
        w.writerows(csv_rows)
    (ROOT / 'summary.json').write_text(json.dumps(summary_json, indent=2) + '\n')
    (ROOT / 'results.md').write_text('\n'.join(md) + '\n')
    print('\nDONE in', round(time.perf_counter() - t0, 1), 's')
    for suite in ['octane', 'sunspider']:
        s = summary_json['suites'][suite]
        print(f'{suite:10s}: default={s["default"]["pct"]:+.2f}%  median4={s["median4"]["pct"]:+.2f}%  geomean4={s["geomean4"]["pct"]:+.2f}%')


if __name__ == '__main__':
    main()
