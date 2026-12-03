function check(test) { if (!test) throw Error("tagged construction plan"); }
function wrapper() { return function () { this.initialize.apply(this, arguments); }; }
function Full(a,b) { this.a=a; this.b=b; }
function Slow(a,b) { this.a=a+b; this.b=b; }
var Pair = wrapper();
Pair.prototype.initialize = function(a,b) { this.a=a; this.b=b; };
var ns={Color:wrapper()};
ns.Color.prototype.initialize=function(a,b,c) {
    this.a=a?a:0; this.b=b?b:0; this.c=c?c:0;
};
var Outer=wrapper();
Outer.prototype.initialize=function(){ this.color=new ns.Color(0,0,0); };
function construct2(C,a,b) { return new C(a,b); }
function construct0() { return new Outer(); }
function construct3(a,b,c) { return new ns.Color(a,b,c); }
function exercise() {
    var diag = typeof __wb_begin === 'function';
    if (diag) __wb_begin();
    for (var i=0;i<30;i++) check(construct2(Full,i,2).a===i);
    for (var i=0;i<30;i++) check(construct2(Slow,i,2).a===i+2);
    for (var i=0;i<30;i++) check(construct2(Pair,i,2).a===i);
    for (var i=0;i<30;i++) check(construct2(Full,i,2).a===i);
    for (var i=0;i<30;i++) {
        var val=construct3(-0, NaN, i);
        check(Object.is(val.a,0) && Object.is(val.b,0) && val.c===i);
        var obj=construct0(), another=construct0();
        check(obj.color.a===0 && obj!==another && obj.color!==another.color);
    }
    if (diag) __wb_end();
    
}
exercise();

var init=ns.Color.prototype.initialize, apply=Function.prototype.apply;
ns.Color.prototype.initialize=function(a,b,c){ this.a=19; this.b=b; this.c=c; };
check(construct3(1,2,3).a===19 && construct0().color.a===19);
ns.Color.prototype.initialize=init;
var calls=0;
Function.prototype.apply=function(t,a) { calls++; return apply.call(this,t,a); };
check(construct3(1,2,3).a===1 && calls===1);
Function.prototype.apply=apply;
init.apply=function(t,a){ calls++; return apply.call(this,t,a); };
check(construct3(1,2,3).a===1 && calls===2);
delete init.apply;
Object.defineProperty(ns.Color.prototype,'a', {configurable:true,set:function(x){ calls+=x; }});
check(construct3(4,2,3).a===undefined && calls===6);
delete ns.Color.prototype.a;
var old=ns.Color;
ns.Color=function(){ this.a=23; };
check(construct0().color.a===23);
Object.defineProperty(ns,'Color',{configurable:true,get:function(){calls++;return old;}});
check(construct0().color.a===0 && calls===7);
Object.defineProperty(ns,'Color',{value:old,writable:true,configurable:true});
old.prototype={initialize:init};
check(Object.getPrototypeOf(construct3(1,2,3))===old.prototype);
if (typeof std !== 'undefined') std.gc();
print("ORTHO_NEST_SEMANTICS_PASS");
