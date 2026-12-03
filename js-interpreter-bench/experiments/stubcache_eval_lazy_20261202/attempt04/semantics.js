(function () {
    function check(ok) { if (!ok) throw Error("indexed access result"); }
    function read(o, k) { return o[k]; }
    function write(o, k, v) { "use strict"; o[k] = v; }
    function nativeRead(o, k) { return o[k]; }
    function nativeWrite(o, k, v) { o[k] = v; }
    function update(o, k) { return o[k] += 3; }

    var a = [2, 4];
    var log = [];
    var key = {toString: function () { log.push("key"); return "0"; }};
    var receiver = new Proxy(a, {
        get: function (t, p) { log.push("get"); return t[p]; },
        set: function (t, p, v) { log.push("set"); t[p] = v; return true; }
    });
    check(read(receiver, key) === 2);
    write(receiver, key, 5);
    check(update(receiver, key) === 8 && a[0] === 8);
    check(log.join(",") === "key,get,key,set,key,get,set");
    a[-1] = 17;
    check(read(a, -1) === 17 && read(a, 20) === undefined);

    var t = new Float32Array(2);
    var v = {valueOf: function () { log.push("valueOf"); return 1.25; }};
    write(t, 0, v);
    check(read(t, 0) === 1.25 && log.pop() === "valueOf");
    var signed = new Int8Array(1);
    var wide = new Uint32Array(1);
    var native = new Int32Array(1);
    for (var i = 0; i < 64; ++i) {
        nativeWrite(native, 0, i - 100);
        check(nativeRead(native, 0) === i - 100);
    }
    nativeWrite(t, 0, -0);
    check(Object.is(nativeRead(t, 0), -0));
    write(signed, 0, -7);
    write(wide, 0, -2);
    check(read(signed, 0) === -7 && read(wide, 0) === 4294967294);

    var threw = false;
    try {
        write(t, 0, {valueOf: function () { throw Error("coercion"); }});
    } catch (e) {
        threw = e.message === "coercion";
    }
    check(threw && Object.is(read(t, 0), -0));
    threw = false;
    try {
        read(receiver, {toString: function () { throw Error("key"); }});
    } catch (e) {
        threw = e.message === "key";
    }
    check(threw && read(a, 0) === 8);
    print("INDEXED_OUTLINE_PASS");
})();
