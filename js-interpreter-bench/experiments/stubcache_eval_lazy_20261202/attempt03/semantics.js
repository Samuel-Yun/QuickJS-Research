(function () {
    function check(ok) { if (!ok) throw Error("StubCache result"); }
    function read(o) { return o.x; }
    function field(o) { return o.deep; }
    function invoke(o) { return o.method(); }
    function absent(o) { return o.optional; }
    function recursive(o, n) { return n ? recursive(o, n - 1) + o.x : 0; }
    var own = [{x: 3, a: 0}, {b: 0, x: 5}, {c: 0, d: 0, x: 7}, {x: 9, e: 0}];
    var holder = {deep: 11, method: function () { return this.local; }};
    var mid = Object.create(holder);
    function receiver(n) {
        var o = Object.create(mid);
        o["slot" + n] = null;
        o.local = n;
        return o;
    }
    var objects = [receiver(1), receiver(2), receiver(3), receiver(4)];
    var diag = typeof __wb_begin === "function";
    if (diag) __wb_begin();
    check(absent({optional:21, a:0}) === 21);
    check(absent({b:0, optional:22}) === 22);
    for (var i = 0; i < 512; ++i) {
        var k = i % 4, o = objects[k];
        check(read(own[k]) === 3 + k * 2);
        check(field(o) === 11 && invoke(o) === k + 1);
        check(absent(o) === undefined);
    }
    check(recursive(own[0], 20) === 60);
    holder.deep = 13;
    holder.method = function () { return this.local + 10; };
    check(field(objects[0]) === 13 && invoke(objects[0]) === 11);
    mid.optional = 15;
    check(absent(objects[0]) === 15);
    delete mid.optional;
    check(absent(objects[0]) === undefined);
    var gets = 0;
    Object.defineProperty(holder, "deep", {get: function () {
        ++gets;
        return this.local + 17;
    }, configurable: true});
    check(field(objects[0]) === 18 && gets === 1);
    Object.setPrototypeOf(mid, {deep: 19});
    check(field(objects[0]) === 19 && gets === 1);
    Object.setPrototypeOf(mid, new Proxy({}, {get: function (t, p) {
        ++gets;
        if (p === "optional") return 23;
        throw Error("proxy getter");
    }}));
    check(absent(objects[0]) === 23 && gets === 2);
    var thrown = false;
    try { field(objects[0]); } catch (e) { thrown = e.message === "proxy getter"; }
    check(thrown && gets === 3);
    if (diag) __wb_end();
    if (typeof std !== "undefined") std.gc();
    print("STUB_SEMANTICS_PASS");
})();
