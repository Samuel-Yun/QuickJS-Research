(function () {
    function readX(o) { return o.x; }
    var a = {pad: 99, x: 3};
    var b = {padding: 1, other: 2, x: 5};
    var c = {x: 7, c: 0}, d = {d: 0, x: 9}, e = {x: 11, e: 0};
    var modes = {
        stable: [[], [a], 120, 360],
        rare: [[b].concat(Array(1000).fill(a)), [a], 0, 3005],
        alternating: [[], [a,b], 120, 480],
        poly4: [[b,b,c,d], [a,b,c,d], 120, 746],
        mega: [[b,b,c,d,e], [a,b,c,d,e], 120, 877]
    };
    var m = modes[scriptArgs[1]];
    if (!m) throw Error('unknown input mode');
    for (var i = 0; i < 24; i++) readX(a);
    var diagnose = typeof __wb_begin === 'function';
    if (diagnose) __wb_begin();
    var sum = 0;
    for (var i = 0; i < m[0].length; i++) sum += readX(m[0][i]);
    for (var i = 0; i < m[2]; i++) sum += readX(m[1][i % m[1].length]);
    if (diagnose) __wb_end();
    if (sum !== m[3]) throw Error('wrong sum: ' + sum);
    print('PATH_PASS', scriptArgs[1], sum);
})();
