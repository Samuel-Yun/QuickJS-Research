(function () {
    function equal(got, expected) {
        if (got !== expected) throw Error('expected ' + expected + ', got ' + got);
    }
    function readWrite(o, value) { var previous = o.x; o.x = value; return previous; }
    function both(o) { return o.x + o.y; }
    var a = {pad: 99, x: 3, y: 4}, b = {a: 0, b: 0, x: 5, y: 6};
    equal(readWrite(a, 7), 3);
    equal(readWrite(b, 8), 5);
    equal(readWrite(a, 9), 7);
    equal(readWrite(b, 10), 8);
    equal(readWrite(b, 11), 10);
    equal(readWrite(a, 13), 9);
    equal(readWrite(b, 15), 11);
    Object.defineProperty(b, 'x', {writable: false});
    equal(readWrite(b, 17), 15);
    equal(b.x, 15);

    var b2 = {x: 21, y: 22};
    for (var i = 0; i < 4; i++) equal(both(a), 17);
    equal(both(b2), 43);
    equal(both(b2), 43);  // Allocate two entries and move the pool.
    equal(both(a), 17);
    equal(both(b2), 43);
    delete b2.x;
    equal(Number.isNaN(both(b2)), true);
    var getters = 0;
    Object.defineProperty(b2, 'x', {get: function () { getters++; return 10; }});
    equal(both(b2), 32);
    equal(getters, 1);

    var methodCalls = 0;
    function method(o) { return o.f(); }
    var inherited = {f: function () { methodCalls++; return this.x; }};
    var child = Object.create(inherited);
    child.x = 43;
    equal(method(child), 43);
    equal(method(child), 43);
    equal(methodCalls, 2);
    var traps = 0;
    var proxy = new Proxy({}, {get: function () { traps++; return 23; }});
    equal(both(proxy), 46);
    equal(traps, 2);
    if (typeof std !== 'undefined') std.gc();
    print('LAZY_POLY_SEMANTICS_PASS');
})();
