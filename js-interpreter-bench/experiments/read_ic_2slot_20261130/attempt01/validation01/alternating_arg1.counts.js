(function(){
function readX(unused,o){return o.x;}
var a={x:3,a:0},b={pad:99,x:5},c={p:0,q:0,x:7};
var sequence=[a,b];
for(var i=0;i<24;i++) readX(0,sequence[i%sequence.length]);
__wb_begin();
var sum=0;
for(var i=0;i<120;i++) sum+=readX(0,sequence[i%sequence.length]);
__wb_end();
if(sum!==480)throw Error('wrong sum '+sum);
print(sum);
})();
