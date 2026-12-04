#!/usr/bin/env python3
"""Head-to-head 4-phase (m00/m16/m32/m48) benchmark: TYPED_EVAL_LAZY_v3 (24B 2-slot MRU) vs SINGLE16_v3 (16B 1-slot)."""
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

ATT = Path(__file__).resolve().parent
PACKAGE = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache')
TESTS = PACKAGE / 'tests'
PHASES = ('m00', 'm16', 'm32', 'm48')
ENGINES = ('2SLOT_v3', 'SINGLE16_v3')


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate(payload, case):
    if (payload.get('case'), payload.get('N'), payload.get('phase'),
            payload.get('correctness'), payload.get('warmup_calls')) != (
            case['case'], case['N'], 'measure', 'PASS', 0):
        raise ValueError(f'Invalid metadata for {case["case"]}: {payload}')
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
    manifest = json.loads((ATT / 'manifest.json').read_text())
    catalog = json.loads((TESTS / 'benchmarks.json').read_text())
    selected = [(s, c) for s in ('octane', 'sunspider') for c in catalog['cases'][s]]

    os.sched_setaffinity(0, {2})
    env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')

    raw_path = ATT / 'raw.jsonl'
    if raw_path.exists():
        raw_path.unlink()

    bins = {}
    for eng in ENGINES:
        bins[eng] = {}
        for ph in PHASES:
            p = ATT / f'qjs_{eng}_{ph}'
            assert p.exists(), f'Missing binary: {p}'
            bins[eng][ph] = p

    t0 = time.perf_counter()
    # Map: data[eng][ph][case_id] = ms_per_Run
    data = {eng: {ph: {} for ph in PHASES} for eng in ENGINES}

    total_runs = len(selected) * len(PHASES) * len(ENGINES)
    done = 0
    for ph_idx, ph in enumerate(PHASES):
        print(f'=== Phase {ph} ({ph_idx+1}/4) ===', flush=True)
        for idx, (suite, case) in enumerate(selected):
            order = ENGINES if (idx + ph_idx) % 2 == 0 else ENGINES[::-1]
            for eng in order:
                cmd = [str(bins[eng][ph])]
                if case['case'] == 'zlib.zlib':
                    cmd += ['--std', '-I', str(TESTS / 'support/zlib_read.js')]
                cmd.append(str(TESTS / case['path']))
                s0 = time.perf_counter()
                r = subprocess.run(cmd, cwd=PACKAGE, env=env, capture_output=True, text=True, timeout=600)
                wall_ms = 1000 * (time.perf_counter() - s0)
                if r.returncode != 0:
                    raise RuntimeError(f'{eng}/{ph} failed on {case["case"]}: {r.stderr[-800:]}')
                prefix = 'OCTANE_IC_RESULT:' if suite == 'octane' else 'TEB_RESULT:'
                lines = [ln[len(prefix):] for ln in r.stdout.splitlines() if ln.startswith(prefix)]
                if len(lines) != 1:
                    raise RuntimeError(f'No unique result line for {eng}/{ph} {case["case"]}: {r.stdout[-500:]}')
                payload = json.loads(lines[0])
                ms = validate(payload, case)
                data[eng][ph][case['case']] = ms
                row = {
                    'suite': suite, 'case': case['case'], 'name': case['name'],
                    'group': case['group'], 'N': case['N'],
                    'engine': eng, 'phase': ph, 'ms_per_Run': ms,
                    'elapsed_ms': payload['elapsed_ms'], 'wall_ms': wall_ms,
                }
                with raw_path.open('a') as f:
                    f.write(json.dumps(row) + '\n')
                done += 1
            if (idx + 1) % 10 == 0 or idx + 1 == len(selected):
                print(f'  [{ph}] {idx+1:2d}/{len(selected)} done ({done}/{total_runs}, {time.perf_counter()-t0:.1f}s)', flush=True)

    # Load historical 4-phase A for reference
    A_ref = {}
    for fn in [
        '/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/ortho_nest_20261201/attempt01/phases/octane.csv',
        '/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/ortho_nest_20261201/attempt01/phases/sunspider.csv',
    ]:
        with open(fn) as f:
            for r in csv.DictReader(f):
                if r['case'] not in ('GM', 'GEOMEAN', 'Summary'):
                    A_ref[r['case']] = float(r['A'])

    summary = {'default_phases': {e: f"m{manifest[e]['default_phase']:02d}" for e in ENGINES}, 'asm': manifest['asm'], 'suites': {}}
    md = [
        '# 单槽 16B (`SINGLE16_v3`) vs 双槽 24B MRU (`TYPED_EVAL_LAZY_v3`) 四相位同批对照',
        '',
        f'- 总耗时：{time.perf_counter()-t0:.1f}s，共 {done} 个独立进程（CPU 2，43 项 × 2 引擎 × 4 相位，逐项轮换先后）。',
        f'- 默认相位：`2SLOT_v3` = `{summary["default_phases"]["2SLOT_v3"]}`，`SINGLE16_v3` = `{summary["default_phases"]["SINGLE16_v3"]}`。',
        f'- `JS_CallInternal` 反汇编：`2SLOT_v3` 栈帧 `{manifest["asm"]["2SLOT_v3"]["frame"]}` / `{manifest["asm"]["2SLOT_v3"]["instructions"]}` 指令 / `{manifest["asm"]["2SLOT_v3"]["jumps"]}` 跳转；'
        f'`SINGLE16_v3` 栈帧 `{manifest["asm"]["SINGLE16_v3"]["frame"]}` / `{manifest["asm"]["SINGLE16_v3"]["instructions"]}` 指令 / `{manifest["asm"]["SINGLE16_v3"]["jumps"]}` 跳转。',
        '',
    ]

    for suite in ('octane', 'sunspider'):
        scases = catalog['cases'][suite]
        ph_gms = {eng: {} for eng in ENGINES}
        for eng in ENGINES:
            for ph in PHASES:
                ph_gms[eng][ph] = suite_gm(data[eng][ph], scases)
        med = {eng: {c['case']: statistics.median(data[eng][ph][c['case']] for ph in PHASES) for c in scases} for eng in ENGINES}
        med_gm = {eng: suite_gm(med[eng], scases) for eng in ENGINES}
        a_gm = suite_gm(A_ref, scases)

        def_gm = {eng: ph_gms[eng][summary['default_phases'][eng]] for eng in ENGINES}
        summary['suites'][suite] = {
            'A_4ph_gm': a_gm,
            'default_gm': def_gm,
            'default_diff_pct': (def_gm['SINGLE16_v3'] / def_gm['2SLOT_v3'] - 1) * 100,
            'phase_gms': ph_gms,
            'median4_gm': med_gm,
            'median4_diff_pct': (med_gm['SINGLE16_v3'] / med_gm['2SLOT_v3'] - 1) * 100,
            '2SLOT_vs_A_pct': (med_gm['2SLOT_v3'] / a_gm - 1) * 100,
            'SINGLE16_vs_A_pct': (med_gm['SINGLE16_v3'] / a_gm - 1) * 100,
        }

        md.append(f'## {suite}')
        md.append('')
        md.append('| 相位 | 2SLOT_v3 (24B双槽) | SINGLE16_v3 (16B单槽) | SINGLE16 vs 2SLOT |')
        md.append('|---|---:|---:|---:|')
        for ph in PHASES:
            v2, v1 = ph_gms['2SLOT_v3'][ph], ph_gms['SINGLE16_v3'][ph]
            md.append(f'| {ph} | {v2:.4f} | {v1:.4f} | {(v1/v2-1)*100:+.2f}% |')
        md.append(f'| **默认相位** | **{def_gm["2SLOT_v3"]:.4f}** ({summary["default_phases"]["2SLOT_v3"]}) | **{def_gm["SINGLE16_v3"]:.4f}** ({summary["default_phases"]["SINGLE16_v3"]}) | **{(def_gm["SINGLE16_v3"]/def_gm["2SLOT_v3"]-1)*100:+.2f}%** |')
        md.append(f'| **四相位中位数 GM** | **{med_gm["2SLOT_v3"]:.4f}** ({(med_gm["2SLOT_v3"]/a_gm-1)*100:+.2f}% vs A) | **{med_gm["SINGLE16_v3"]:.4f}** ({(med_gm["SINGLE16_v3"]/a_gm-1)*100:+.2f}% vs A) | **{(med_gm["SINGLE16_v3"]/med_gm["2SLOT_v3"]-1)*100:+.2f}%** |')
        md.append('')

        md.append('| 项目 | A (4相位) | 2SLOT_v3 (4相位) | SINGLE16_v3 (4相位) | SINGLE16 vs 2SLOT | 单槽更快相位数 |')
        md.append('|---|---:|---:|---:|---:|---:|')
        csv_rows = []
        for c in scases:
            cid = c['case']
            m2, m1, a = med['2SLOT_v3'][cid], med['SINGLE16_v3'][cid], A_ref[cid]
            faster = sum(data['SINGLE16_v3'][ph][cid] < data['2SLOT_v3'][ph][cid] for ph in PHASES)
            pct = (m1 / m2 - 1) * 100
            md.append(f'| {c["name"]} | {a:.2f} | {m2:.2f} | {m1:.2f} | {pct:+.2f}% | {faster}/4 |')
            row = {'case': cid, 'name': c['name'], 'group': c['group'], 'N': c['N'],
                   'A_med4': a, '2SLOT_med4': m2, 'SINGLE16_med4': m1,
                   'SINGLE16_vs_2SLOT_pct': pct, 'SINGLE16_faster_phases': faster}
            for ph in PHASES:
                row[f'2SLOT_{ph}'] = data['2SLOT_v3'][ph][cid]
                row[f'SINGLE16_{ph}'] = data['SINGLE16_v3'][ph][cid]
            csv_rows.append(row)
        md.append('')

        with (ATT / f'{suite}.csv').open('w', newline='') as f:
            w = csv.DictWriter(f, fieldnames=list(csv_rows[0].keys()))
            w.writeheader()
            w.writerows(csv_rows)

    (ATT / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
    (ATT / 'results.md').write_text('\n'.join(md) + '\n')
    print('\n=== SUMMARY ===', flush=True)
    for suite in ('octane', 'sunspider'):
        s = summary['suites'][suite]
        print(f"{suite:10s} default: 2SLOT={s['default_gm']['2SLOT_v3']:.4f} vs SINGLE16={s['default_gm']['SINGLE16_v3']:.4f} ({s['default_diff_pct']:+.2f}%)")
        print(f"{suite:10s} 4-phase: 2SLOT={s['median4_gm']['2SLOT_v3']:.4f} ({s['2SLOT_vs_A_pct']:+.2f}% vs A) vs SINGLE16={s['median4_gm']['SINGLE16_v3']:.4f} ({s['SINGLE16_vs_A_pct']:+.2f}% vs A) | SINGLE16 vs 2SLOT = {s['median4_diff_pct']:+.2f}%")


if __name__ == '__main__':
    main()
