(function () {
    function eq(a,b) { if (!Object.is(a,b)) throw Error('expected '+b+' got '+a); }
    var diag = typeof __wb_begin === 'function';
    if (scriptArgs[1] === 'PTR_MRU24') {
        function read(o) { return o.x; }
        function write(o,v) { var old = o.x; o.x = v; return old; }
        var a = {x:3,a:0}, b = {pad:99,x:5};
        eq(read(a),3); eq(read(b),5);
        if (diag) __wb_begin();
        eq(read(a),3);
        for (var j=0;j<120;j++) eq(read(a),3);
        for (var k=0;k<100;k++) eq(read(k&1?a:b),k&1?3:5);
        if (diag) __wb_end();
        eq(write(a,7),3); eq(write(b,11),5); eq(write(a,13),7);
        eq(read(a),13); eq(read(b),11);
        delete b.x;
        Object.defineProperty(b, 'x', {get:function(){ return 17; }});
        eq(read(b),17);
        var p={f:function(){return this.x;}};
        var o=Object.create(p); o.x=19;
        function call(o) { return o.f(); }
        eq(call(o),19); eq(call(o),19);
    } else {
        function put(o,v) { o.x=v; }
        var p=Object.create(null);
        function make() { var o=Object.create(p);o.pad=9;return o; }
        var shape=make(), a=make(), b=make(), c=make();
        put(a,1); put(b,2);
        if (diag) __wb_begin();
        put(c,3);
        for (var i=0;i<120;i++) put(c,i);
        if (diag) __wb_end();
        eq(c.x,119);
        Object.preventExtensions(c);
        put(c,31);
        eq(c.x,31);
        Object.defineProperty(c,'x',{writable:false});
        put(c,33);
        eq(c.x,31);
        eq(shape.pad,9);
    }
    if (typeof std !== 'undefined') std.gc();
    print('REFINE_PASS');
})();
