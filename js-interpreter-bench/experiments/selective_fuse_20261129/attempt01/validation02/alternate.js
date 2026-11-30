(function(){
function readX(o){return o.x;}
var p={m:function(){return this.x+1;}};var a={x:3,a:0,m:p.m},b={x:5,b:0};var c=Object.create(p);c.x=3;
for(var i=0;i<20;i++)readX(i&1?a:b);
__wb_begin();
var sum=0;for(var i=0;i<100;i++)sum+=readX(i&1?a:b);
__wb_end();
print(sum);
})();
