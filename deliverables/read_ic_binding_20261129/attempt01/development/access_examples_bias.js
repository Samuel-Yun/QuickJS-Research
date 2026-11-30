// Additional access patterns; the original bytecode_demo.js is unchanged.
function readSecond(ignored, o) { return o.x; }
function readLocal(o) { var obj = o; var bias = 0; return obj.x + bias; }
function branchRead(a, b, flag) { return (flag ? b : a).x; }
var a={x:3,a:0},b={x:5,b:0},sum=0;
for(var i=0;i<100;i++)sum+=readSecond(0,a)+readLocal(a)+branchRead(a,b,i&1);
if(sum!==1000)throw Error('wrong access result');
print('sum='+sum);
