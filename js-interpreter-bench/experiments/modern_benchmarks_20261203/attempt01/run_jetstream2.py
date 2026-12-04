#!/usr/bin/env python3
"""Run JetStream 2.2 modern pure-JS CLI subset (9 WTB + 19 modern ES6+ benchmarks) on A, COMPACT_SINGLE_IC, and V8_ON."""
import json, math, os, subprocess, time
from pathlib import Path

ATT = Path(__file__).resolve().parent
JS2 = ATT / 'repos/jetstream2'
V8_DIR = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/native_octane_20261107/attempt01/work/V8_ON')

ENGINES = [
    ('A', ['/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/layout_lottery_check_20261201/attempt02/qjs_A_m48', '--std'], 'qjs'),
    ('COMPACT_SINGLE_IC', ['/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/single_vs_2slot_v3_20261203/attempt01/qjs_SINGLE16_v3_default', '--std'], 'qjs'),
    ('V8_ON', [str(V8_DIR / 'd8'), f'--snapshot_blob={V8_DIR / "snapshot_blob.bin"}', '--jitless', '--no-lazy', '--use-ic'], 'v8'),
]

# Pure-JS modern JetStream 2.2 workloads (excluding Octane 17 & SunSpider 26 already benchmarked, WASM, Workers, async-fs)
# Format: (group, name, files, preload, deterministic_random, iters)
PLANS = [
    # --- Group 1: Web Tooling Benchmark (all 9 modern real-world JS dev tools) ---
    ('WTB', 'acorn-wtb',        ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/acorn.js'],        {}, False, 1),
    ('WTB', 'babylon-wtb',      ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/babylon.js'],      {}, False, 1),
    ('WTB', 'chai-wtb',         ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/chai.js'],         {}, False, 1),
    ('WTB', 'coffeescript-wtb', ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/coffeescript.js'], {}, False, 1),
    ('WTB', 'espree-wtb',       ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/espree.js'],       {}, False, 1),
    ('WTB', 'jshint-wtb',       ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/jshint.js'],       {}, False, 1),
    ('WTB', 'lebab-wtb',        ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/lebab.js'],        {}, False, 1),
    ('WTB', 'prepack-wtb',      ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/prepack.js'],      {}, False, 1),
    ('WTB', 'uglify-js-wtb',    ['web-tooling-benchmark/cli.js', 'web-tooling-benchmark/uglify-js.js'],    {}, False, 1),

    # --- Group 2: Modern ES6+ / JetStream 2.2 Applications & Algorithms ---
    ('JS2-Modern', 'Air', [
        'ARES-6/Air/symbols.js', 'ARES-6/Air/tmp_base.js', 'ARES-6/Air/arg.js', 'ARES-6/Air/basic_block.js',
        'ARES-6/Air/code.js', 'ARES-6/Air/frequented_block.js', 'ARES-6/Air/inst.js', 'ARES-6/Air/opcode.js',
        'ARES-6/Air/reg.js', 'ARES-6/Air/stack_slot.js', 'ARES-6/Air/tmp.js', 'ARES-6/Air/util.js',
        'ARES-6/Air/custom.js', 'ARES-6/Air/liveness.js', 'ARES-6/Air/insertion_set.js', 'ARES-6/Air/allocate_stack.js',
        'ARES-6/Air/payload-gbemu-executeIteration.js', 'ARES-6/Air/payload-imaging-gaussian-blur-gaussianBlur.js',
        'ARES-6/Air/payload-airjs-ACLj8C.js', 'ARES-6/Air/payload-typescript-scanIdentifier.js', 'ARES-6/Air/benchmark.js',
    ], {}, False, 2),
    ('JS2-Modern', 'Basic', [
        'ARES-6/Basic/ast.js', 'ARES-6/Basic/basic.js', 'ARES-6/Basic/caseless_map.js', 'ARES-6/Basic/lexer.js',
        'ARES-6/Basic/number.js', 'ARES-6/Basic/parser.js', 'ARES-6/Basic/random.js', 'ARES-6/Basic/state.js',
        'ARES-6/Basic/util.js', 'ARES-6/Basic/benchmark.js',
    ], {}, False, 2),
    ('JS2-Modern', 'ML', ['ARES-6/ml/index.js', 'ARES-6/ml/benchmark.js'], {}, False, 2),
    ('JS2-Modern', 'Babylon', ['ARES-6/Babylon/index.js', 'ARES-6/Babylon/benchmark.js'], {
        'airBlob': 'ARES-6/Babylon/air-blob.js',
        'basicBlob': 'ARES-6/Babylon/basic-blob.js',
        'inspectorBlob': 'ARES-6/Babylon/inspector-blob.js',
        'babylonBlob': 'ARES-6/Babylon/babylon-blob.js',
    }, False, 2),
    ('JS2-Modern', 'cdjs', [
        'cdjs/constants.js', 'cdjs/util.js', 'cdjs/red_black_tree.js', 'cdjs/call_sign.js',
        'cdjs/vector_2d.js', 'cdjs/vector_3d.js', 'cdjs/motion.js', 'cdjs/reduce_collision_set.js',
        'cdjs/simulator.js', 'cdjs/collision.js', 'cdjs/collision_detector.js', 'cdjs/benchmark.js',
    ], {}, False, 2),
    ('JS2-Modern', 'Box2D', ['Octane/box2d.js'], {}, True, 2),
    ('JS2-Modern', 'FlightPlanner', [
        'RexBench/FlightPlanner/airways.js', 'RexBench/FlightPlanner/waypoints.js',
        'RexBench/FlightPlanner/flight_planner.js', 'RexBench/FlightPlanner/expectations.js',
        'RexBench/FlightPlanner/benchmark.js',
    ], {}, False, 2),
    ('JS2-Modern', 'OfflineAssembler', [
        'RexBench/OfflineAssembler/registers.js', 'RexBench/OfflineAssembler/instructions.js',
        'RexBench/OfflineAssembler/ast.js', 'RexBench/OfflineAssembler/parser.js',
        'RexBench/OfflineAssembler/file.js', 'RexBench/OfflineAssembler/LowLevelInterpreter.js',
        'RexBench/OfflineAssembler/LowLevelInterpreter32_64.js', 'RexBench/OfflineAssembler/LowLevelInterpreter64.js',
        'RexBench/OfflineAssembler/InitBytecodes.js', 'RexBench/OfflineAssembler/expected.js',
        'RexBench/OfflineAssembler/benchmark.js',
    ], {}, False, 2),
    ('JS2-Modern', 'UniPoker', [
        'RexBench/UniPoker/poker.js', 'RexBench/UniPoker/expected.js', 'RexBench/UniPoker/benchmark.js',
    ], {}, True, 2),
    ('JS2-Modern', 'float-mm.c', ['simple/float-mm.c.js'], {}, False, 2),
    ('JS2-Modern', 'hash-map', ['simple/hash-map.js'], {}, False, 3),
    ('JS2-Modern', 'ai-astar', ['SeaMonster/ai-astar.js'], {}, False, 2),
    ('JS2-Modern', 'gaussian-blur', ['SeaMonster/gaussian-blur.js'], {}, False, 2),
    ('JS2-Modern', 'stanford-crypto-aes', ['SeaMonster/sjlc.js', 'SeaMonster/stanford-crypto-aes.js'], {}, False, 2),
    ('JS2-Modern', 'stanford-crypto-pbkdf2', ['SeaMonster/sjlc.js', 'SeaMonster/stanford-crypto-pbkdf2.js'], {}, False, 2),
    ('JS2-Modern', 'stanford-crypto-sha256', ['SeaMonster/sjlc.js', 'SeaMonster/stanford-crypto-sha256.js'], {}, False, 2),
    ('JS2-Modern', 'json-stringify-inspector', ['SeaMonster/inspector-json-payload.js', 'SeaMonster/json-stringify-inspector.js'], {}, False, 2),
    ('JS2-Modern', 'json-parse-inspector', ['SeaMonster/inspector-json-payload.js', 'SeaMonster/json-parse-inspector.js'], {}, False, 2),
    ('JS2-Modern', 'first-inspector-code-load', ['code-load/code-first-load.js'], {
        'inspectorPayloadBlob': 'code-load/inspector-payload-minified.js',
    }, False, 2),
]

DETERMINISTIC_RNG = """
Math.random = (function() {
  var seed = 49734321;
  return function() {
    seed = ((seed + 0x7ed55d16) + (seed << 12))  & 0xffffffff;
    seed = ((seed ^ 0xc761c23c) ^ (seed >>> 19)) & 0xffffffff;
    seed = ((seed + 0x165667b1) + (seed << 5))   & 0xffffffff;
    seed = ((seed + 0xd3a2646c) ^ (seed << 9))   & 0xffffffff;
    seed = ((seed + 0xfd7046c5) + (seed << 3))   & 0xffffffff;
    seed = ((seed ^ 0xb55a4f09) ^ (seed >>> 16)) & 0xffffffff;
    return (seed & 0xfffffff) / 0x10000000;
  };
})();
"""

os.sched_setaffinity(0, {2})
env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')
drivers_dir = ATT / 'js2_drivers'
drivers_dir.mkdir(exist_ok=True)

results = []
skipped = []
t0 = time.perf_counter()

for idx, (group, name, files, preload, det_rng, iters) in enumerate(PLANS):
    drv = drivers_dir / f'{name}.js'
    preload_lines = []
    for k, rel in preload.items():
        preload_lines.append(f'const {k} = {json.dumps(str(JS2 / rel))};')
    load_lines = [f'_loadScript({json.dumps(str(JS2 / f))});' for f in files]
    drv.write_text(f"""
const isInBrowser = false;
var _isQjs = (typeof std !== 'undefined');
var _loadScript = _isQjs ? std.loadScript : load;
globalThis.readFile = _isQjs ? std.loadFile : read;
globalThis.read = globalThis.readFile;
var _now = (typeof performance !== 'undefined' && performance.now) ? performance.now.bind(performance) : Date.now.bind(Date);
{DETERMINISTIC_RNG if det_rng else ''}
{chr(10).join(preload_lines)}
{chr(10).join(load_lines)}
let __benchmark = new Benchmark({iters});
let __times = [];
for (let __i = 0; __i < {iters}; __i++) {{
  if (__benchmark.prepareForNextIteration) __benchmark.prepareForNextIteration();
  let __s = _now();
  __benchmark.runIteration();
  let __e = _now();
  __times.push(__e - __s);
}}
if (__benchmark.validate) __benchmark.validate();
let __tot = __times.reduce((a, b) => a + b, 0);
print('JS2_RESULT:' + JSON.stringify({{name: {json.dumps(name)}, iters: {iters}, total_ms: __tot, ms: __tot / {iters}, times: __times}}));
""")

    print(f'[{idx+1:2d}/{len(PLANS)}] ({group}) {name} (iters={iters})', flush=True)
    row = {'group': group, 'name': name, 'iters': iters}
    ok = True
    for ename, base_cmd, kind in ENGINES:
        cmd = [*base_cmd, str(drv)]
        try:
            r = subprocess.run(cmd, cwd=JS2, env=env, capture_output=True, text=True, timeout=90)
        except subprocess.TimeoutExpired:
            print(f'    TIMEOUT on {ename} (>90s), skipping {name}', flush=True)
            skipped.append((name, f'timeout on {ename}'))
            ok = False
            break
        if r.returncode != 0:
            err = (r.stderr or r.stdout)[-300:].replace('\n', ' ')
            print(f'    FAIL on {ename}: {err}', flush=True)
            skipped.append((name, f'{ename}: {err}'))
            ok = False
            break
        lines = [l[len('JS2_RESULT:'):] for l in r.stdout.splitlines() if l.startswith('JS2_RESULT:')]
        if len(lines) != 1:
            print(f'    BAD OUTPUT on {ename}, skipping {name}', flush=True)
            skipped.append((name, f'bad output on {ename}'))
            ok = False
            break
        payload = json.loads(lines[0])
        row[ename] = payload['ms']
    if ok:
        a, c, v = row['A'], row['COMPACT_SINGLE_IC'], row['V8_ON']
        print(f'    A={a:8.2f} ms | COMPACT_SINGLE_IC={c:8.2f} ms ({(c/a-1)*100:+6.2f}%) | V8_ON={v:8.2f} ms', flush=True)
        results.append(row)

def gm(vs): return math.exp(sum(math.log(x) for x in vs) / len(vs))
print(f'\n=== JetStream 2.2 Summary ({len(results)}/{len(PLANS)} passed, {time.perf_counter()-t0:.1f}s) ===')
summary = {'passed': results, 'skipped': skipped, 'groups': {}}
for grp in ('WTB', 'JS2-Modern', 'ALL'):
    sub = results if grp == 'ALL' else [r for r in results if r['group'] == grp]
    if not sub: continue
    ag = gm([r['A'] for r in sub])
    cg = gm([r['COMPACT_SINGLE_IC'] for r in sub])
    vg = gm([r['V8_ON'] for r in sub])
    summary['groups'][grp] = {'count': len(sub), 'A': ag, 'COMPACT_SINGLE_IC': cg, 'V8_ON': vg, 'ic_vs_A_pct': (cg/ag-1)*100, 'v8_vs_A_pct': (vg/ag-1)*100}
    print(f'  {grp:12s} ({len(sub):2d} items): A={ag:7.2f} ms | COMPACT_SINGLE_IC={cg:7.2f} ms ({(cg/ag-1)*100:+6.2f}%) | V8_ON={vg:7.2f} ms ({(vg/ag-1)*100:+6.2f}%)')

(ATT / 'jetstream2_results.json').write_text(json.dumps(summary, indent=2) + '\n')
