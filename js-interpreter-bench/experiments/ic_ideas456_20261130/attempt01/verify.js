(function () {
    function eq(x, expected) {
        if (!Object.is(x, expected)) throw Error('expected ' + expected + ', got ' + x);
    }
    var diag = typeof __wb_begin === 'function';
    var label = scriptArgs[1], i;
    if (label === 'STORE_EPOCH') {
        function put(o, x) { "use strict"; o.testField = x; }
        var top = Object.create(null), middle = Object.create(top);
        function create() {
            var o = Object.create(middle);
            o.pad = 1;
            return o;
        }
        var keepFrom = create(), keepTo = create();
        put(keepTo, 1);
        var ref = {};
        if (diag) __wb_begin();
        for (i = 0; i < 32; i++) {
            var next = create();
            put(next, ref);
            eq(next.testField, ref);
        }
        var setterCalls = 0;
        Object.defineProperty(top, 'testField', {configurable: true, set: function (v) {
            eq(v, 19);
            setterCalls++;
        }});
        var withSetter = create();
        put(withSetter, 19);
        eq(setterCalls, 1);
        eq(Object.hasOwn(withSetter, 'testField'), false);
        Object.defineProperty(top, 'testField', {value: 51, writable: false});
        var blocked = false;
        try { put(create(), 23); } catch (e) { blocked = e instanceof TypeError; }
        eq(blocked, true);
        Object.setPrototypeOf(middle, null);
        var allowed = create();
        put(allowed, 23);
        eq(allowed.testField, 23);
        blocked = false;
        try { put(Object.preventExtensions(create()), 29); } catch (e) { blocked = e instanceof TypeError; }
        eq(blocked, true);
        eq(keepFrom.pad, 1);
        if (diag) __wb_end();
    } else if (label === 'KEYED_QUICKEN') {
        function read(a, k) { return a[k]; }
        function write(a, k, value) { a[k] = value; }
        function denseRead(a, k) { return a[k]; }
        function denseWrite(a, k, value) { a[k] = value; }
        var u8 = new Uint8Array(3), i32 = new Int32Array(3), f64 = new Float64Array(3);
        if (diag) __wb_begin();
        for (i = 0; i < 16; i++) {
            write(u8, 0, -1); eq(read(u8, 0), 255);
            write(i32, 1, -7); eq(read(i32, 1), -7);
            write(f64, 2, -0); eq(read(f64, 2), -0);
            write(f64, 1, 1.25); eq(read(f64, 1), 1.25);
        }
        var convert = 0;
        write(u8, 15, {valueOf: function () { convert++; return 19; }});
        eq(read(u8, 15), undefined);
        eq(convert, 1);
        write(i32, 1, {valueOf: function () { convert++; return 31; }});
        eq(read(i32, 1), 31);
        eq(convert, 2);
        var values = [3,4,5], ref = {};
        denseWrite(values, 1, ref); eq(denseRead(values, 1), ref);
        denseWrite(values, 3, 7); eq(denseRead(values, 3), 7);
        var getterCalls = 0;
        Object.defineProperty(values, '0', {get: function () { getterCalls++; return 21; }});
        eq(denseRead(values, 0), 21);
        eq(denseRead(values, 0), 21);
        eq(getterCalls, 2);
        eq(read([13], 0), 13); // Typed read site becomes terminal generic.
        write([17], 0, 19);
        eq(read(u8, 0), 255);
        if (typeof ArrayBuffer.prototype.transfer === 'function') {
            var detached = new Uint8Array(1);
            detached.buffer.transfer();
            eq(read(detached, 0), undefined);
        }
        var keyCalls = 0;
        eq(read({key: 11}, {toString: function () { keyCalls++; return 'key'; }}), 11);
        eq(keyCalls, 1);
        if (diag) __wb_end();
    } else if (label === 'GLOBAL_SLOT') {
        function read() { return xicTestGlobal; }
        function write(v) { "use strict"; xicTestGlobal = v; }
        function conditionalRead() { return typeof xicTestGlobal; }
        globalThis.xicTestGlobal = 13;
        if (diag) __wb_begin();
        for (i = 0; i < 32; i++) {
            write(i);
            eq(read(), i);
        }
        var calls = 0;
        Object.defineProperty(globalThis, 'xicTestGlobal', {configurable: true,
            get: function () { calls++; return 71; },
            set: function (v) { eq(v, 23); calls++; }});
        eq(read(), 71);
        write(23);
        eq(calls, 2);
        Object.defineProperty(globalThis, 'xicTestGlobal', {configurable: true, value: 37, writable: false});
        eq(read(), 37);
        var rejected = false;
        try { write(47); } catch (e) { rejected = e instanceof TypeError; }
        eq(rejected, true);
        delete globalThis.xicTestGlobal;
        eq(conditionalRead(), 'undefined');
        rejected = false;
        try { write(47); } catch (e) { rejected = e instanceof ReferenceError; }
        eq(rejected, true);
        globalThis.xicTestGlobal = 59;
        eq(read(), 59);
        function localTDZ() { return name; let name = 77; }
        rejected = false;
        try { localTDZ(); } catch (e) { rejected = e instanceof ReferenceError; }
        eq(rejected, true);
        if (diag) __wb_end();
    } else {
        throw Error('missing test name');
    }
    if (typeof std !== 'undefined') std.gc();
    print('IC_IDEA_PASS', label);
})();
