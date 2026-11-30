(function () {
    function readX(o) { return o.x; }
    function check(value, expected) {
        if (value !== expected) throw Error('value ' + value + ' expected ' + expected);
    }
    var a = {x: 3, a: 0}, b = {pad: 99, x: 5};
    for (var i = 0; i < 100; i++) check(readX(i & 1 ? a : b), i & 1 ? 3 : 5);
    a.x = 13; b.x = 15;
    check(readX(a), 13); check(readX(b), 15);
    delete a.x; a.z = 99;
    check(readX(a), undefined);
    var getterCalls = 0;
    Object.defineProperty(b, 'x', {get: function () {getterCalls++; return 17;}, configurable: true});
    check(readX(b), 17); check(readX(b), 17); check(getterCalls, 2);
    Object.defineProperty(b, 'x', {value: 23, writable: true, configurable: true});
    check(readX(b), 23);
    var proto = {x: 29}; Object.setPrototypeOf(a, proto);
    check(readX(a), 29); proto.x = 31; check(readX(a), 31);
    var proxyCalls = 0;
    var proxy = new Proxy({x: 37}, {get: function (t, k) {proxyCalls++; return t[k];}});
    check(readX(proxy), 37); check(proxyCalls, 1);

    // Populate both slots with shapes whose prototype refers to the reader.
    // Drop the entire cycle and force collection in the --std lifecycle run.
    for (var j = 0; j < 100; j++) {
        (function () {
            function cyclicRead(o) { return o.x; }
            var p = {reader: cyclicRead};
            var left = Object.create(p), right = Object.create(p);
            left.x = 41; left.a = 0;
            right.pad = 99; right.x = 43;
            for (var k = 0; k < 20; k++) check(cyclicRead(k & 1 ? left : right), k & 1 ? 41 : 43);
        })();
    }
    if (typeof std !== 'undefined') std.gc();
    print('TWO_SLOT_SEMANTICS_PASS');
})();
