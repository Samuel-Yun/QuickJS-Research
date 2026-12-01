(function () {
    function check(x) { if (!x) throw Error("orthogonal IC semantics"); }
    function read(o) { return o.x; }
    function call(o) { return o.run(); }
    function assign(o, v) { "use strict"; o.x = v; }
    function load(a, i) { return a[i]; }
    function Pair(x) { this.x = x; }
    function pair(x) { return new Pair(x); }

    var a = {x: 1, a: 0}, b = {pad: 2, x: 3};
    var top = {run: function () { return this.x + 1; }};
    var child = Object.create(Object.create(top));
    child.x = 7;
    var u8 = new Uint8Array(3), f64 = new Float64Array(3);
    u8[0] = 5;
    f64[0] = -0;
    var count = typeof __wb_begin === 'function';
    if (count) __wb_begin();
    check(load(u8, 0) === 5);
    for (var i = 0; i < 32; i++) {
        check(load(u8, 0) === 5);
        check(read(a) === 1 && read(b) === 3);
        check(call(child) === 8);
        assign(child, 7);
        check(pair(i).x === i);
    }
    check(Object.is(load(f64, 0), -0));
    for (var i = 0; i < 16; i++) {
        check(load(u8, 0) === 5 && Object.is(load(f64, 0), -0));
    }
    if (count) __wb_end();

    top.run = function () { return this.x + 3; };
    check(call(child) === 10);
    var getter = 0;
    Object.defineProperty(top, 'run', {get: function () {
        getter++;
        return function () { return this.x + 5; };
    }});
    check(call(child) === 12 && getter === 1);
    delete a.x;
    check(read(a) === undefined && read(b) === 3);
    Object.defineProperty(child, 'x', {writable: false});
    var blocked = false;
    try { assign(child, 1); } catch (e) { blocked = e instanceof TypeError; }
    check(blocked && child.x === 7);
    if (typeof std !== 'undefined') std.gc();
    print("ORTHO_SEMANTICS_PASS");
})();
