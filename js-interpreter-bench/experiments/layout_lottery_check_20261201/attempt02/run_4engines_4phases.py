#!/usr/bin/env python3
"""Same-batch 4-engine x 4-phase (64B cache-line shift) lottery-free benchmark campaign."""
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
ENGINES = ['A', 'SPARSE', 'ORTHO_3_STORE', 'NEST_COMBINED']
DEFAULT_PHASE = json.loads((ROOT / 'default_phases.json').read_text())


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
    base_env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')
    base_env.pop('QJS_NEST_MODE', None)

    keys = [(eng, ph) for ph in PHASES for eng in ENGINES]  # 16 variants
    raw_path = ROOT / 'raw.jsonl'
    if raw_path.exists():
        raw_path.unlink()

    protocol = {
        'cpu': 2,
        'env': {'TZ': 'Asia/Shanghai', 'LANG': 'C', 'LC_ALL': 'C', 'NEST_COMBINED_extra': {'QJS_NEST_MODE': 'combined'}},
        'engines': ENGINES,
        'phases': PHASES,
        'default_phase': DEFAULT_PHASE,
        'binaries': {f'{e}_m{p:02d}': {'path': str(b), 'sha256': sha(b)} for (e, p), b in binaries.items()},
    }
    (ROOT / 'protocol.json').write_text(json.dumps(protocol, indent=2) + '\n')

    samples = []
    t0 = time.perf_counter()
    for idx, (suite, case) in enumerate(selected):
        rot = idx % len(keys)
        order = keys[rot:] + keys[:rot]
        print(f'[{idx+1:2d}/{len(selected)}] {suite}/{case["name"]} (N={case["N"]})', flush=True)
        for eng, ph in order:
            b = binaries[(eng, ph)]
            cmd = [str(b)]
            if case['case'] == 'zlib.zlib':
                cmd += ['--std', '-I', str(TESTS / 'support/zlib_read.js')]
            cmd.append(str(TESTS / case['path']))
            env = dict(base_env, QJS_NEST_MODE='combined') if eng == 'NEST_COMBINED' else base_env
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

        meds = {}
        for eng in ENGINES:
            vs = [r['ms_per_Run'] for r in samples if r['case'] == case['case'] and r['engine'] == eng]
            meds[eng] = statistics.median(vs)
        print('   ' + '  |  '.join(
            f'{e}={meds[e]:.4f}' + ('' if e == 'A' else f'({100*(meds[e]/meds["A"]-1):+.2f}%)')
            for e in ENGINES
        ), flush=True)

    # Verify binaries unchanged
    for (e, p), b in binaries.items():
        if sha(b) != protocol['binaries'][f'{e}_m{p:02d}']['sha256']:
            raise RuntimeError(f'Binary hash changed during run: {b}')

    data = {(r['case'], r['engine'], r['phase']): r['ms_per_Run'] for r in samples}
    summary_json = {'total_wall_s': time.perf_counter() - t0, 'engines': ENGINES, 'default_phase': DEFAULT_PHASE, 'suites': {}}

    md = [
        '# 四版（A / SPARSE / ORTHO_3_STORE / NEST_COMBINED）4 相位去布局彩票正式对照表',
        '',
        '四版保持各自默认 `-O2` 编译参数与核心指令完全不变，仅在 `JS_CallInternal` 前插入不可达 NOP 填充，',
        '使每个引擎精确覆盖 64B 缓存行内全部 4 个 16B 对齐相位（`mod 64 = 0, 16, 32, 48`）。',
        f'默认未填充相位：`A@m{DEFAULT_PHASE["A"]}`、`SPARSE@m{DEFAULT_PHASE["SPARSE"]}`、`ORTHO_3_STORE@m{DEFAULT_PHASE["ORTHO_3_STORE"]}`、`NEST_COMBINED@m{DEFAULT_PHASE["NEST_COMBINED"]}`。',
        '',
        '同批次严格轮换：43 项 × 16 个二进制 = **688 个独立新进程**，固定 CPU 2、Asia/Shanghai、C locale，首次 Run 计入，原校验全通过。',
        '单位 `ms/Run`，负数表示耗时下降（更快）。Octane 为 14 suite 分层等权 GM，SunSpider 为 26 项等权 GM。',
        '',
        '## 一、核心总表：去彩票（4 相位中位数 / 4 相位几何均值） vs 默认单二进制',
        '',
        '| 套件 | 版本 | 默认单二进制 GM (vs A / vs SPARSE) | **4 相位中位数 GM (vs A / vs SPARSE)** | 4 相位几何均值 GM (vs A / vs SPARSE) |',
        '|---|---|---:|---:|---:|',
    ]

    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        def_gm, med_gm, g4_gm, per_phase = {}, {}, {}, {}
        for eng in ENGINES:
            def_vals = {c['case']: data[(c['case'], eng, DEFAULT_PHASE[eng])] for c in scases}
            med_vals = {c['case']: statistics.median([data[(c['case'], eng, p)] for p in PHASES]) for c in scases}
            g4_vals = {c['case']: math.exp(statistics.mean([math.log(data[(c['case'], eng, p)]) for p in PHASES])) for c in scases}
            def_gm[eng] = suite_gm(def_vals, scases)
            med_gm[eng] = suite_gm(med_vals, scases)
            g4_gm[eng] = suite_gm(g4_vals, scases)
            per_phase[eng] = {p: suite_gm({c['case']: data[(c['case'], eng, p)] for c in scases}, scases) for p in PHASES}

        summary_json['suites'][suite] = {
            'default_gm': def_gm, 'median4_gm': med_gm, 'geomean4_gm': g4_gm, 'per_phase_gm': per_phase,
        }

        def fmt(gmap, e):
            v = gmap[e]
            if e == 'A':
                return f'{v:.4f} (基线 / —)'
            pa = 100 * (v / gmap['A'] - 1)
            ps = 100 * (v / gmap['SPARSE'] - 1)
            s_str = '基线' if e == 'SPARSE' else f'{ps:+.2f}%'
            return f'{v:.4f} ({pa:+.2f}% / {s_str})'

        for eng in ENGINES:
            md.append(f'| {suite} | **{eng}** | {fmt(def_gm, eng)} | **{fmt(med_gm, eng)}** | {fmt(g4_gm, eng)} |')

    md += [
        '',
        '## 二、各独立相位 GM 一览（加粗为默认未填充位置）',
        '',
        '| 套件 | 版本 | mod64=0 | mod64=16 | mod64=32 | mod64=48 | 相位极差 (max/min−1) |',
        '|---|---|---:|---:|---:|---:|---:|',
    ]
    for suite in ['octane', 'sunspider']:
        for eng in ENGINES:
            g = summary_json['suites'][suite]['per_phase_gm'][eng]
            vals = [g[p] for p in PHASES]
            spread = 100 * (max(vals) / min(vals) - 1)
            dp = DEFAULT_PHASE[eng]
            cells = [f'**{g[p]:.4f}**' if p == dp else f'{g[p]:.4f}' for p in PHASES]
            md.append(f'| {suite} | {eng} | ' + ' | '.join(cells) + f' | {spread:.2f}% |')

    csv_rows = []
    for suite in ['octane', 'sunspider']:
        scases = catalog['cases'][suite]
        md += [
            '',
            f'## 三、{suite} 逐项明细（4 相位中位数，括号为相对 A / 相对 SPARSE）',
            '',
            '| 项目 | A 中位 | SPARSE 中位 (vs A) | ORTHO_3_STORE 中位 (vs A / vs SPARSE) | NEST_COMBINED 中位 (vs A / vs SPARSE) | 4版相位极差 (A/SP/OR/NE) |',
            '|---|---:|---:|---:|---:|---|',
        ]
        for c in scases:
            ck = c['case']
            meds, spreads = {}, {}
            row_csv = {'suite': suite, 'case': ck, 'name': c['name'], 'group': c['group'], 'N': c['N']}
            for eng in ENGINES:
                vs = [data[(ck, eng, p)] for p in PHASES]
                meds[eng] = statistics.median(vs)
                spreads[eng] = 100 * (max(vs) / min(vs) - 1)
                for p, v in zip(PHASES, vs):
                    row_csv[f'{eng}_m{p:02d}'] = v
                row_csv[f'{eng}_med4'] = meds[eng]
                row_csv[f'{eng}_spread_pct'] = spreads[eng]
            for eng in ENGINES[1:]:
                row_csv[f'{eng}_vs_A_pct'] = 100 * (meds[eng] / meds['A'] - 1)
                row_csv[f'{eng}_vs_SPARSE_pct'] = 100 * (meds[eng] / meds['SPARSE'] - 1)
            csv_rows.append(row_csv)

            def cell(e):
                va = 100 * (meds[e] / meds['A'] - 1)
                vs = 100 * (meds[e] / meds['SPARSE'] - 1)
                if e == 'SPARSE':
                    return f'{meds[e]:.4f} ({va:+.2f}%)'
                return f'{meds[e]:.4f} ({va:+.2f}% / {vs:+.2f}%)'

            sp_txt = ' / '.join(f'{spreads[e]:.1f}%' for e in ENGINES)
            md.append(f'| {c["name"]} | {meds["A"]:.4f} | {cell("SPARSE")} | {cell("ORTHO_3_STORE")} | {cell("NEST_COMBINED")} | {sp_txt} |')

    with (ROOT / 'summary.csv').open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(csv_rows[0].keys()))
        w.writeheader()
        w.writerows(csv_rows)
    (ROOT / 'summary.json').write_text(json.dumps(summary_json, indent=2) + '\n')
    (ROOT / 'results.md').write_text('\n'.join(md) + '\n')

    print('\nALL DONE in', round(time.perf_counter() - t0, 1), 's', flush=True)
    for suite in ['octane', 'sunspider']:
        m = summary_json['suites'][suite]['median4_gm']
        print(f'=== {suite} (4-phase median GM) ===')
        for e in ENGINES:
            pa = 100 * (m[e] / m['A'] - 1)
            ps = 100 * (m[e] / m['SPARSE'] - 1)
            print(f'  {e:14s}: {m[e]:.4f}  (vs A: {pa:+.2f}%, vs SPARSE: {ps:+.2f}%)')


if __name__ == '__main__':
    main()
