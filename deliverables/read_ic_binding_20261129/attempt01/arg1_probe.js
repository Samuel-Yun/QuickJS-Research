(function(){
function readSecond(ignored,o){return o.x;}
var a={x:3,a:0};
for(var i=0;i<20;i++)readSecond(0,a);
__wb_begin();
var sum=0;for(var i=0;i<100;i++)sum+=readSecond(0,a);
__wb_end();
if(sum!==300)throw Error('wrong result');
print('sum='+sum);
})();
