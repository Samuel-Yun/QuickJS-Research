
const isInBrowser = false;
var _isQjs = (typeof std !== 'undefined');
var _loadScript = _isQjs ? std.loadScript : load;
globalThis.readFile = _isQjs ? std.loadFile : read;
globalThis.read = globalThis.readFile;
var _now = (typeof performance !== 'undefined' && performance.now) ? performance.now.bind(performance) : Date.now.bind(Date);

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


_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/RexBench/UniPoker/poker.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/RexBench/UniPoker/expected.js");
_loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/jetstream2/RexBench/UniPoker/benchmark.js");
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
print('JS2_RESULT:' + JSON.stringify({name: "UniPoker", iters: 2, total_ms: __tot, ms: __tot / 2, times: __times}));
