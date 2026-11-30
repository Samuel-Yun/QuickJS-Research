(function(){
function readX(o){return o.x;}
var a={x:3,a:0},b={pad:99,x:5};
for(var i=0;i<24;i++)readX(a);
readX(b);
__wb_begin();
var sum=0;
for(var i=0;i<120;i++)sum+=readX(a);
__wb_end();
if(sum!==360)throw Error('wrong sum');
print(sum);
})();
