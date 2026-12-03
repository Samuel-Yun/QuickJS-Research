(function () {
    function check(ok) { if (!ok) throw Error("cache result"); }
    function readU8(a, i) { return a[i]; }
    function readI32(a, i) { return a[i]; }
    function readF64(a, i) { return a[i]; }
    function putU8(a, i, v) { a[i] = v; }
    function putI32(a, i, v) { a[i] = v; }
    function putF64(a, i, v) { a[i] = v; }
    function read(o) { return o.x; }
    function occasional(o) { return o.x; }
    function write(o, v) { o.x = v; }
    function call(o) { return o.method(); }
    var u8 = new Uint8Array(2), i32 = new Int32Array(2), f64 = new Float64Array(2);
    var a = { x: 1, a: 0 }, b = { b: 0, x: 2 };
    var proto = { method: function () { return this.x; } };
    var objects = [];
    for (var j = 0; j < 5; ++j) {
        var o = Object.create(proto);
        o["pad" + j] = 0;
        o.x = j;
        objects.push(o);
    }
    var diag = typeof __wb_begin === "function";
    if (diag) __wb_begin();
    for (var i = 0; i < 65; ++i) {
        putU8(u8, 0, i + 195);
        putI32(i32, 0, -100000 - i);
        putF64(f64, 0, i + .125);
        check(readU8(u8, 0) === ((i + 195) & 255));
        check(readI32(i32, 0) === -100000 - i);
        check(readF64(f64, 0) === i + .125);
        var k = i % 5;
        check(read(objects[k]) === k);
        k = i % 4;
        check(call(objects[k]) === k);
        check(occasional(objects[(i >> 4) % 5]) === ((i >> 4) % 5));
    }
    for (var i = 0; i < 100; ++i) {
        var o = i < 30 || i >= 70 ? a : b;
        write(o, i);
        check(o.x === i);
    }
    if (diag) __wb_end();
    check(a.x === 99 && b.x === 69);
    if (typeof std !== "undefined") std.gc();
    print("PROMOTION_PASS");
})();
