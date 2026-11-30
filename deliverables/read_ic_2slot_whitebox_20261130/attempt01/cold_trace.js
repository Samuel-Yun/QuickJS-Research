(function(){
function readX(o){return o.x;}
var a={x:3,a:0},b={pad:99,x:5};
var sequence=[a,b];
__wb_begin();
var sum=0;
for(var i=0;i<4;i++)sum+=readX(sequence[i&1]);
__wb_end();
if(sum!==16)throw Error('wrong sum');
print(sum);
})();
