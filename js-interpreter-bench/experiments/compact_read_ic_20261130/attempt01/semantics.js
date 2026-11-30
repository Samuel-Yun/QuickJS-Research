(function () {
    function expect(actual, expected) {
        if (actual !== expected) throw Error('expected ' + expected + ', got ' + actual);
    }
    function read(o) { return o.x; }
    function method(o) { return o.f(); }
    function readWrite(o, value) { var prev = o.x; o.x = value; return prev; }
    function methodWrite(o, value) { var prev = o.f(); o.f = value; return prev; }
    function getThis() { return this.value; }
    function getNew() { return this.value + 10; }

    // Test offset changes and redefinition on the same cache site.
    var a = {x: 3, a: 0}, b = {pad: 99, x: 5};
    for (var i = 0; i < 100; i++) expect(read(i & 1 ? b : a), i & 1 ? 5 : 3);
    expect(readWrite(a, 11), 3);
    expect(readWrite(a, 12), 11);
    expect(read(a), 12);
    delete a.x;
    a.other = 99;
    expect(read(a), undefined);
    var calls = 0;
    Object.defineProperty(b, 'x', {get: function () { calls++; return 7; }});
    expect(read(b), 7);
    expect(read(b), 7);
    expect(calls, 2);
    var ro = {x: 13};
    expect(readWrite(ro, 14), 13);
    Object.defineProperty(ro, 'x', {writable: false});
    expect(readWrite(ro, 15), 14);
    expect(read(ro), 14);

    // The same keep=1 site alternates between prototype and own records.
    var proto = {f: getThis};
    var child = {__proto__: proto, value: 4};
    for (var k = 0; k < 16; k++) expect(method(child), 4);
    proto.f = getNew;
    expect(method(child), 14);
    expect(methodWrite(child, getThis), 14);
    expect(methodWrite(child, getNew), 4);
    expect(method(child), 14);
    delete child.f;
    expect(method(child), 14);
    Object.defineProperty(proto, 'f', {get: function () {
        expect(this, child);
        calls++;
        return getThis;
    }});
    expect(method(child), 4);
    expect(calls, 3);
    Object.setPrototypeOf(child, {pad: 99, f: getNew});
    expect(method(child), 14);

    // Full uint32 atom operand, independent from the prototype marker.
    function numeric(o) { return o[12345]; }
    var numbered = {12345: 61};
    expect(numeric(numbered), 61);
    expect(numeric(numbered), 61);
    expect(numeric(new Proxy(numbered, {get: function () { return 62; }})), 62);

    // An offset at or beyond the reserved 16-bit value has to fall back.
    function wideRead(o) { return o.x; }
    function wideCall(o) { return o.f(); }
    var large = Object.create(null);
    for (var j = 0; j < 65535; j++) large['k' + j] = 99;
    large.x = 41;
    large.f = function () { return 43; };
    for (var w = 0; w < 8; w++) {
        expect(wideRead(large), 41);
        expect(wideCall(Object.create(large)), 43);
    }

    if (typeof std !== 'undefined') std.gc();
    print('COMPACT_SEMANTICS_PASS');
})();
