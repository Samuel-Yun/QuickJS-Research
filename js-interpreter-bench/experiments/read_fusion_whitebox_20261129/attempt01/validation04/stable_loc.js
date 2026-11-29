(function(){
function readX(o){var q=o;var bias=0;return q.x+bias;}
var p={m:function(){return this.x+1;}};var a={x:3,a:0,m:p.m},b={x:5,b:0};var c=Object.create(p);c.x=3;
for(var i=0;i<20;i++)readX(a);
__wb_begin();
var sum=0;for(var i=0;i<100;i++)sum+=readX(a);
__wb_end();
print(sum);
})();
