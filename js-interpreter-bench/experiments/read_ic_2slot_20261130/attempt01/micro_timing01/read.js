(function () {
    var now = performance.now.bind(performance);
    var mode = scriptArgs[1];
    var n = +scriptArgs[2];
    if ((mode !== 'stable' && mode !== 'alternating') || n <= 0 || n % 2)
        throw Error('usage: read.js stable|alternating even_iterations');
    function readX(o) { return o.x; }
    var a = {x: 3, a: 0};
    var b = {pad: 99, x: 5};
    var sequence = mode === 'stable' ? [a, a] : [a, b];
    for (var j = 0; j < 24; j++) readX(sequence[j & 1]);
    var sum = 0;
    var start = now();
    // COUNT_BEGIN
    for (var i = 0; i < n; i++) sum += readX(sequence[i & 1]);
    // COUNT_END
    var stop = now();
    var expected = n * (mode === 'stable' ? 3 : 4);
    if (sum !== expected) throw Error('wrong sum: ' + sum);
    print('READ_MICRO_RESULT:' + JSON.stringify({
        mode: mode, N: n, sum: sum, elapsed_ms: stop - start
    }));
})();
