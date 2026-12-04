
var isQjs = (typeof std !== 'undefined');
var loadScript = isQjs ? std.loadScript : load;
var loadFile = isQjs ? std.loadFile : read;
var argN = isQjs ? scriptArgs[1] : (typeof arguments !== 'undefined' ? arguments[0] : 1);
var N = Number(argN || 1);
var now = performance.now.bind(performance);
loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/builtin_site_ic_20261126/attempt01/external/acorn-8.14.1/dist/acorn.js");
var input = loadFile("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/builtin_site_ic_20261126/attempt01/external/lodash-4.17.21/lodash.js");
var result;
var t = now();
for (var n = 0; n < N; n++)
  result = acorn.parse(input, {ecmaVersion: 2022, sourceType: 'script'});
var stop = now();
var nodes = 0, stack = [result];
while (stack.length) {
  var o = stack.pop();
  if (!o || typeof o !== 'object') continue;
  if (typeof o.type === 'string') nodes++;
  for (var k in o) if (o[k] && typeof o[k] === 'object') stack.push(o[k]);
}
if (result.type !== 'Program' || result.end !== 544096 || nodes !== 29507)
  throw Error('AST validation failed: ' + result.type + '/' + result.end + '/' + nodes);
var payload = JSON.stringify(result);
var hash = 2166136261;
for (var i = 0; i < payload.length; i++)
  hash = Math.imul(hash ^ payload.charCodeAt(i), 16777619) >>> 0;
print('EXTERNAL_RESULT:' + JSON.stringify({case:'Acorn', N:N, elapsed_ms:stop-t, ms:(stop-t)/N, nodes:nodes, hash:hash}));
