
var isQjs = (typeof std !== 'undefined');
var _readFile = isQjs ? std.loadFile : read;
var _args = isQjs ? scriptArgs.slice(1) : (typeof arguments !== 'undefined' ? Array.prototype.slice.call(arguments) : []);
var _base = "/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/modern_benchmarks_20261203/attempt01/repos/awfy/benchmarks/JavaScript";
var _cache = Object.create(null);

function require(id) {
  var name = id.replace(/^\.\//, '');
  if (!name.endsWith('.js')) name += '.js';
  if (_cache[name]) return _cache[name].exports;
  var mod = { exports: {} };
  _cache[name] = mod;
  var src = _readFile(_base + '/' + name);
  var fn = new Function('require', 'module', 'exports', src);
  fn(require, mod, mod.exports);
  return mod.exports;
}

var process = {
  argv: ['js', 'harness.js'].concat(_args),
  stdout: { write: function(s) { print(String(s).replace(/\n+$/, '')); } },
  exit: function(c) { throw new Error('exit ' + c); },
  hrtime: function(prev) {
    var ms = performance.now();
    if (!prev) {
      var sec = Math.floor(ms / 1000);
      return [sec, Math.round((ms - sec * 1000) * 1e6)];
    }
    var prevMs = prev[0] * 1000 + prev[1] / 1e6;
    var diffMs = ms - prevMs;
    var sec = Math.floor(diffMs / 1000);
    return [sec, Math.round((diffMs - sec * 1000) * 1e6)];
  }
};

var Run = require('./run').Run;
var run = new Run(_args[0]);
run.numIterations = parseInt(_args[1] || '1', 10);
run.innerIterations = parseInt(_args[2] || '1', 10);
var t0 = performance.now();
run.runBenchmark();
var dt = performance.now() - t0;
print('AWFY_RESULT:' + JSON.stringify({name: _args[0], iters: run.numIterations, inner: run.innerIterations, total_us: run.total, ms: run.total / 1000.0 / run.numIterations}));
