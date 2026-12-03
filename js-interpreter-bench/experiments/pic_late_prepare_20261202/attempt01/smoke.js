(function () {
    function check(ok) { if (!ok) throw Error("PIC semantics"); }
    function get(a,i) { return a[i]; }
    function write(a,i,v) { a[i]=v; }
    function read(o) { return o.x; }
    function call(o,v) { return o.f(v); }
    function put(o,v) { "use strict"; o.x=v; }
    function makeRecursive() { return function(f,n) { return n ? f(f,n-1)+1 : 0; }; }
    var ta=[new Uint8Array(2),new Int8Array(2),new Int16Array(2),
            new Uint16Array(2),new Int32Array(2),new Uint32Array(2),
            new Float32Array(2),new Float64Array(2)];
    var values=[255,-3,-40,60000,-70000,4294967294,1.125,1.25];
    var root={f:function(v){return this.x+v;}};
    var other={f:function(v){return this.x-v;}};
    var objects=[];
    for(var i=0;i<5;i++){
        var o=Object.create(i===3?other:root);
        o['pad'+i]=i;
        o.x=i+10;
        objects.push(o);
    }
    var a={x:0,a:1},b={b:2,x:0};
    var f=makeRecursive(),g=makeRecursive();
    var diag=typeof __wb_begin==="function";
    if(diag)__wb_begin();
    check(f(g,14)===14 && f(f,4)===4 && g(f,3)===3);
    for(var j=0;j<80;j++){
        var k=j%ta.length;
        write(ta[k],0,values[k]);
        check(get(ta[k],0)===values[k]);
        check(read(objects[j%5])===j%5+10);
        var m=j%4;
        check(call(objects[m],5)===(m===3?8:m+15));
        put(a,j);
        put(b,j+1);
        check(a.x===j && b.x===j+1);
    }
    if(diag)__wb_end();
    var called=0;
    write(ta[2],1,{valueOf:function(){ called++; return -99; }});
    check(get(ta[2],1)===-99 && called===1);
    check(get(ta[7],999)===undefined && get([3],0)===3);
    root.f=function(v){return this.x+v+100;};
    check(call(objects[0],5)===115);
    Object.setPrototypeOf(objects[0],other);
    check(call(objects[0],5)===5);
    Object.defineProperty(other,"f",{get:function(){
        called++;
        return function(v){return this.x+v+200;};
    }});
    check(call(objects[0],5)===215 && called===2);
    Object.defineProperty(b,"x",{writable:false});
    var err=false;
    try{put(b,555);}catch(e){err=e instanceof TypeError;}
    check(err && b.x===80);
    // Exceed both read and write capacities, then return to stable objects.
    for (var i=5;i<10;i++) {
        var o=Object.create(i%2 ? root : {f:function(v){return this.x+v;}});
        o['pad'+i]=i;
        o.x=i+10;
        objects.push(o);
    }
    for (var i=0;i<100;i++) {
        var k=i%objects.length,o=objects[k];
        put(o,k+10);
        check(read(o)===k+10);
        if(k>=5)check(call(o,4)===(k%2?k+114:k+14));
    }
    delete objects[9].x;
    check(read(objects[9])===undefined);
    Object.defineProperty(objects[9],"x",{get:function(){return 42;}});
    check(read(objects[9])===42 && read(objects[8])===18);
    if(typeof std!=="undefined")std.gc();
    print("PIC_SMOKE_PASS");
})();
