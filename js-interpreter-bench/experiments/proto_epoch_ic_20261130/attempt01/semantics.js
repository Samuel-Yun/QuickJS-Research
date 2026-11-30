(function () {
    function eq(actual, expected) {
        if (actual !== expected) throw Error('expected ' + expected + ' got ' + actual);
    }
    function value(o) { return o.x; }
    function method(o) { return o.f(); }
    function absent(o) { return o.missing; }
    function remove(o) { return o.removable; }
    function C(x) { this.x = x; }
    function make(x) { return new C(x); }

    var top = {x: 11, f: function () { return this.y + 1; }};
    var middle = {__proto__: top};
    var first = {__proto__: middle};
    var o = Object.create(first);
    o.y = 5;
    C.prototype = {__proto__: first};
    var empty = Object.create(C.prototype); // Keep the initial shape available.
    for (var i = 0; i < 24; i++) {
        eq(value(o), 11);
        eq(method(o), 6);
        eq(absent(o), undefined);
        eq(make(i).x, i);
    }
    var diagnostic = typeof __wb_begin === 'function';
    if (diagnostic) __wb_begin();
    for (var j = 0; j < 120; j++) {
        eq(value(o), 11);
        eq(method(o), 6);
        eq(absent(o), undefined);
        eq(make(j).x, j);
    }
    if (diagnostic) __wb_end();

    top.x = 13;
    top.f = function () { return this.y + 2; };
    eq(value(o), 13);
    eq(method(o), 7);
    top.missing = 19;
    eq(absent(o), 19);
    middle.x = 23;
    eq(value(o), 23);
    delete middle.x;
    eq(value(o), 13);
    delete top.missing;
    eq(absent(o), undefined);
    o.missing = 29;
    eq(absent(o), 29);
    delete o.missing;
    eq(absent(o), undefined);

    var getterCalls = 0;
    Object.defineProperty(top, 'x', {configurable: true, get: function () {
        getterCalls++;
        return this.y;
    }});
    eq(value(o), 5);
    eq(value(o), 5);
    eq(getterCalls, 2);
    var setterCalls = 0;
    Object.defineProperty(top, 'x', {configurable: true, set: function (n) {
        setterCalls++;
        this.setterValue = n;
    }});
    var obj = make(31);
    eq(obj.x, undefined);
    eq(obj.setterValue, 31);
    eq(setterCalls, 1);
    Object.defineProperty(top, 'x', {configurable: true, value: 37, writable: false});
    eq(make(41).x, 37);
    Object.defineProperty(top, 'x', {writable: true});
    eq(make(43).x, 43);

    // The new chain contains a Proxy. Its trap must run on each read.
    var traps = 0;
    var proxy = new Proxy({}, {get: function (t, key) { traps++; return key === 'x' ? 47 : 53; }});
    Object.setPrototypeOf(first, proxy);
    eq(value(o), 47);
    eq(value(o), 47);
    eq(absent(o), 53);
    eq(absent(o), 53);
    eq(traps, 4);
    Object.setPrototypeOf(first, top);
    eq(value(o), 37);
    eq(absent(o), undefined);
    C.prototype = {x: 59};
    eq(Object.getPrototypeOf(make(61)), C.prototype);
    eq(make(67).x, 67);

    // Deletion of unrelated names eventually compacts and moves the live slot.
    var many = {};
    for (var k = 0; k < 18; k++) many['k' + k] = 99;
    many.removable = 71;
    var child = Object.create(many);
    for (var k = 0; k < 5; k++) eq(remove(child), 71);
    for (var k = 0; k < 16; k++) {
        delete many['k' + k];
        eq(remove(child), 71);
    }
    delete many.removable;
    eq(remove(child), undefined);
    many.removable = 73;
    eq(remove(child), 73);

    for (var j = 0; j < 100; j++) {
        (function () {
            function read(o) { return o.fn; }
            var holder = {fn: read};
            var receiver = Object.create({__proto__: holder});
            eq(read(receiver), read);
            eq(read(receiver), read);
        })();
    }
    if (typeof std !== 'undefined') std.gc();
    print('PROTO_EPOCH_SEMANTICS_PASS');
})();
