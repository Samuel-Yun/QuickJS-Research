
const isInBrowser = false;
var _isQjs = (typeof std !== 'undefined');
var _loadScript = _isQjs ? std.loadScript : load;
globalThis.readFile = _isQjs ? std.loadFile : read;
globalThis.read = globalThis.readFile;
var _now = (typeof performance !== 'undefined' && performance.now) ? performance.now.bind(performance) : Date.now.bind(Date);


_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/ast.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/basic.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/caseless_map.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/lexer.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/number.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/parser.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/random.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/state.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/util.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/ARES-6/Basic/benchmark.js");
let __benchmark = new Benchmark(2);
let __times = [];
for (let __i = 0; __i < 2; __i++) {
  if (__benchmark.prepareForNextIteration) __benchmark.prepareForNextIteration();
  let __s = _now();
  __benchmark.runIteration();
  let __e = _now();
  __times.push(__e - __s);
}
if (__benchmark.validate) __benchmark.validate();
let __tot = __times.reduce((a, b) => a + b, 0);
print('JS2_RESULT:' + JSON.stringify({name: "Basic", iters: 2, total_ms: __tot, ms: __tot / 2, times: __times}));
