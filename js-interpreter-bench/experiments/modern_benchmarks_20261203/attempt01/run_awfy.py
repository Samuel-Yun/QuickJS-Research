#!/usr/bin/env python3
"""Run Are We Fast Yet (AWFY, all 14 JS benchmarks) on QuickJS A, COMPACT_SINGLE_IC, and V8_ON (--jitless)."""
import csv, json, math, os, re, subprocess, time
from pathlib import Path

ATT = Path(__file__).resolve().parent
AWFY_DIR = ATT / 'repos/awfy/benchmarks/JavaScript'
V8_DIR = Path('/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/native_octane_20261107/attempt01/work/V8_ON')

# Official AWFY inner-iteration parameters from rebench.conf
# For slow interpreter runs, keep numIterations=1 (exact 1 full official AWFY iteration per benchmark)
BENCHMARKS = [
    ('DeltaBlue',  1, 12000),
    ('Richards',   1, 100),
    ('Json',       1, 100),
    ('CD',         1, 250),
    ('Havlak',     1, 1500),
    ('Bounce',     1, 1500),
    ('List',       1, 1500),
    ('Mandelbrot', 1, 500),
    ('NBody',      1, 250000),
    ('Permute',    1, 1000),
    ('Queens',     1, 1000),
    ('Sieve',      1, 3000),
    ('Storage',    1, 1000),
    ('Towers',     1, 600),
]

ENGINES = [
    ('A', ['/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/layout_lottery_check_20261201/attempt02/qjs_A_m48', '--std'], 'qjs'),
    ('COMPACT_SINGLE_IC', ['/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/single_vs_2slot_v3_20261203/attempt01/qjs_SINGLE16_v3_default', '--std'], 'qjs'),
    ('V8_ON', [str(V8_DIR / 'd8'), f'--snapshot_blob={V8_DIR / "snapshot_blob.bin"}', '--jitless', '--no-lazy', '--use-ic'], 'v8'),
]

# Create tiny cross-engine CommonJS shim + driver for AWFY
driver = ATT / 'awfy_driver.js'
driver.write_text(f"""
var isQjs = (typeof std !== 'undefined');
var _readFile = isQjs ? std.loadFile : read;
var _args = isQjs ? scriptArgs.slice(1) : (typeof arguments !== 'undefined' ? Array.prototype.slice.call(arguments) : []);
var _base = {json.dumps(str(AWFY_DIR))};
var _cache = Object.create(null);

function require(id) {{
  var name = id.replace(/^\\.\\//, '');
  if (!name.endsWith('.js')) name += '.js';
  if (_cache[name]) return _cache[name].exports;
  var mod = {{ exports: {{}} }};
  _cache[name] = mod;
  var src = _readFile(_base + '/' + name);
  var fn = new Function('require', 'module', 'exports', src);
  fn(require, mod, mod.exports);
  return mod.exports;
}}

var process = {{
  argv: ['js', 'harness.js'].concat(_args),
  stdout: {{ write: function(s) {{ print(String(s).replace(/\\n+$/, '')); }} }},
  exit: function(c) {{ throw new Error('exit ' + c); }},
  hrtime: function(prev) {{
    var ms = performance.now();
    if (!prev) {{
      var sec = Math.floor(ms / 1000);
      return [sec, Math.round((ms - sec * 1000) * 1e6)];
    }}
    var prevMs = prev[0] * 1000 + prev[1] / 1e6;
    var diffMs = ms - prevMs;
    var sec = Math.floor(diffMs / 1000);
    return [sec, Math.round((diffMs - sec * 1000) * 1e6)];
  }}
}};

var Run = require('./run').Run;
var run = new Run(_args[0]);
run.numIterations = parseInt(_args[1] || '1', 10);
run.innerIterations = parseInt(_args[2] || '1', 10);
var t0 = performance.now();
run.runBenchmark();
var dt = performance.now() - t0;
print('AWFY_RESULT:' + JSON.stringify({{name: _args[0], iters: run.numIterations, inner: run.innerIterations, total_us: run.total, ms: run.total / 1000.0 / run.numIterations}}));
""")

os.sched_setaffinity(0, {2})
env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')

results = {}
t0 = time.perf_counter()
for idx, (bname, iters, inner) in enumerate(BENCHMARKS):
    results[bname] = {}
    print(f'[{idx+1:2d}/{len(BENCHMARKS)}] {bname} (inner={inner})', flush=True)
    for ename, base_cmd, kind in ENGINES:
        if kind == 'qjs':
            cmd = [*base_cmd, str(driver), bname, str(iters), str(inner)]
        else:
            cmd = [*base_cmd, str(driver), '--', bname, str(iters), str(inner)]
        r = subprocess.run(cmd, env=env, capture_output=True, text=True, timeout=300)
        if r.returncode != 0:
            raise RuntimeError(f'{ename} failed on {bname}: {r.stderr[-600:]} | {r.stdout[-400:]}')
        lines = [l[len('AWFY_RESULT:'):] for l in r.stdout.splitlines() if l.startswith('AWFY_RESULT:')]
        assert len(lines) == 1, f'bad output for {ename}/{bname}: {r.stdout[-400:]}'
        payload = json.loads(lines[0])
        results[bname][ename] = payload['ms']
    a, c, v = results[bname]['A'], results[bname]['COMPACT_SINGLE_IC'], results[bname]['V8_ON']
    print(f'    A={a:8.2f} ms | COMPACT_SINGLE_IC={c:8.2f} ms ({(c/a-1)*100:+6.2f}%) | V8_ON={v:8.2f} ms', flush=True)

def gm(vs): return math.exp(sum(math.log(x) for x in vs) / len(vs))
ag = gm([results[b]['A'] for b, _, _ in BENCHMARKS])
cg = gm([results[b]['COMPACT_SINGLE_IC'] for b, _, _ in BENCHMARKS])
vg = gm([results[b]['V8_ON'] for b, _, _ in BENCHMARKS])
print(f'\nAWFY 14-item GM ({time.perf_counter()-t0:.1f}s): A={ag:.2f} ms | COMPACT_SINGLE_IC={cg:.2f} ms ({(cg/ag-1)*100:+.2f}%) | V8_ON={vg:.2f} ms ({(vg/ag-1)*100:+.2f}%)')

(ATT / 'awfy_results.json').write_text(json.dumps({'benchmarks': results, 'gm': {'A': ag, 'COMPACT_SINGLE_IC': cg, 'V8_ON': vg, 'ic_vs_A_pct': (cg/ag-1)*100}}, indent=2) + '\n')
