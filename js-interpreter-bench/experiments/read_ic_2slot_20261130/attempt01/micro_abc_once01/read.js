(function () {
    var now = performance.now.bind(performance);
    var n = +scriptArgs[1];
    if (n <= 0 || n % 3) throw Error('N must be a positive multiple of 3');
    function readX(o) { return o.x; }
    var a = {x: 3, a: 0};
    var b = {pad: 99, x: 5};
    var c = {pad: 99, other: 88, x: 7};
    var sequence = [a, b, c];
    for (var j = 0; j < 24; j++) readX(sequence[j % 3]);
    var sum = 0;
    var start = now();
    // COUNT_BEGIN
    for (var i = 0; i < n; i++) sum += readX(sequence[i % 3]);
    // COUNT_END
    var stop = now();
    if (sum !== n * 5) throw Error('wrong sum: ' + sum);
    print('READ_MICRO_RESULT:' + JSON.stringify({N: n, sum: sum, elapsed_ms: stop - start}));
})();
