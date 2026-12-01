(function () {
    function eq(a,b) { if (!Object.is(a,b)) throw Error('expected '+b+' got '+a); }
    function call(o) { return o.f(); }
    var top={f:function () { return this.x; }};
    var middle=Object.create(top);
    var child=Object.create(middle);
    child.x=3;
    eq(call(child),3); eq(call(child),3);
    top.f=function () { return this.x+7; };
    eq(call(child),10);
    middle.f=function () { return this.x+11; };
    eq(call(child),14);
    delete middle.f;
    eq(call(child),10);
    var calls=0;
    Object.defineProperty(top,'f',{configurable:true,get:function () {
        eq(this,child);
        calls++;
        return function () { return this.x+13; };
    }});
    eq(call(child),16); eq(call(child),16); eq(calls,2);
    var replacement={f:function () { return this.x+17; }};
    Object.setPrototypeOf(middle,replacement);
    eq(call(child),20); eq(call(child),20);
    var p=new Proxy(replacement,{get:function (obj,key) { calls++; return obj[key]; }});
    Object.setPrototypeOf(middle,p);
    eq(call(child),20); eq(call(child),20); eq(calls,4);
    // Exercise freeing a cached holder whose own method refers to the bytecode.
    for (var i=0;i<30;i++) (function () {
        function loop(o) { return o.f(); }
        var localHolder={f:function () { return loop; }};
        var local=Object.create({__proto__:localHolder});
        eq(loop(local),loop); eq(loop(local),loop);
    })();
    if (typeof std!=='undefined') std.gc();
    print('PROTO_METHODS_PASS');
})();
