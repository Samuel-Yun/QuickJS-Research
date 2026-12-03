(function () {
    var count = typeof __wb_begin === 'function';
    function check(ok) { if (!ok) throw Error("overwrite cache mismatch"); }
    if (scriptArgs[1] === 'phases') {
        function put(o, x) { "use strict"; o.x = x; }
        if (count) __wb_begin();
        for (var phase = 0; phase < 16; ++phase) {
            var proto = {};
            var o = Object.create(proto);
            if (phase & 1) o.before = 199;
            o.x = -1;
            for (var i = 0; i < 50; ++i) put(o, i);
            check(o.x === 49 && Object.getPrototypeOf(o) === proto);
            if (phase & 1) check(o.before === 199);
        }
        if (count) __wb_end();
        Object.defineProperty(o, 'x', {writable:false});
        var rejected = false;
        try { put(o, 97); } catch (e) { rejected = e instanceof TypeError; }
        check(rejected && o.x === 49);
        var called = 0;
        Object.defineProperty(o, 'x', {get:function () { return 100; },
                                      set:function (v) { called += v; }});
        put(o, 3);
        check(called === 3 && o.x === 100);
    } else {
        function put(o, x) { o.x = x; }
        var proto = Object.create(null);
        function make() { var o = Object.create(proto); o.pad = 9; return o; }
        var keep = make(), a = make(), b = make(), c = make();
        put(a,1); put(b,2);
        var other = {x: 0, pad: 7};
        if (count) __wb_begin();
        put(other,17);
        put(c,23);
        if (count) __wb_end();
        check(other.x === 17 && c.x === 23 && keep.pad === 9);
    }
    if (typeof std !== 'undefined') std.gc();
    print("STORE_RELEARN_SEMANTICS_PASS");
})();
