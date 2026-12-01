(function () {
    function eq(a,b) { if (!Object.is(a,b)) throw Error('expected '+b+' got '+a); }
    function u8get(a,i) { return a[i]; }
    function i32get(a,i) { return a[i]; }
    function f64get(a,i) { return a[i]; }
    function u8put(a,i,v) { a[i]=v; }
    function i32put(a,i,v) { a[i]=v; }
    function f64put(a,i,v) { a[i]=v; }
    var u8=new Uint8Array(2), i32=new Int32Array(2), f64=new Float64Array(2);
    var diag=typeof __wb_begin==='function';
    if (diag) __wb_begin();
    for (var i=0;i<30;i++) {
        u8put(u8,0,-1); eq(u8get(u8,0),255);
        i32put(i32,0,-7); eq(i32get(i32,0),-7);
        f64put(f64,0,-0); eq(f64get(f64,0),-0);
        f64put(f64,1,1.5); eq(f64get(f64,1),1.5);
    }
    var calls=0;
    u8put(u8,19,{valueOf:function () { calls++; return 9; }});
    eq(calls,1);
    eq(u8get(u8,19),undefined);
    eq(u8get(i32,0),-7);
    eq(u8get(u8,0),255);
    var dense=[7];
    u8put(dense,0,11); eq(u8get(dense,0),11);
    if (typeof ArrayBuffer.prototype.transfer==='function') {
        f64.buffer.transfer();
        eq(f64get(f64,0),undefined);
        f64put(f64,0,11);
    }
    if (diag) __wb_end();
    print('TYPED_SITES_PASS');
})();
