
var isQjs = (typeof std !== 'undefined');
var loadScript = isQjs ? std.loadScript : load;
var loadFile = isQjs ? std.loadFile : read;
var argN = isQjs ? scriptArgs[1] : (typeof arguments !== 'undefined' ? arguments[0] : 256);
var N = Number(argN || 256);
var now = performance.now.bind(performance);
loadScript("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/builtin_site_ic_20261126/attempt01/external/markdown-it-14.1.0/dist/markdown-it.js");
var input = loadFile("/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/builtin_site_ic_20261126/attempt01/external/markdown-it-14.1.0/README.md");
var md = markdownit();
var result;
var t = now();
for (var n = 0; n < N; n++)
  result = md.render(input);
var stop = now();
var hash = 2166136261;
for (var i = 0; i < result.length; i++)
  hash = Math.imul(hash ^ result.charCodeAt(i), 16777619) >>> 0;
if (result.length !== 12329 || hash !== 3322973581)
  throw Error('HTML validation failed: ' + result.length + '/' + hash);
print('EXTERNAL_RESULT:' + JSON.stringify({case:'MarkdownIt', N:N, elapsed_ms:stop-t, ms:(stop-t)/N, length:result.length, hash:hash}));
