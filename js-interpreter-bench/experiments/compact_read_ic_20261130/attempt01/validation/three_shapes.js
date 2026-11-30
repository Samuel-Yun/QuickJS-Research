(function() {
function readX(o) { return o.x; }
var a={x:3,a:0}, b={pad:99,x:5}, c={pad:99,pad2:88,x:7};
var seq=[a,b,c];
for(var j=0;j<24;j++)readX(seq[j%seq.length]);
var total=0;
__wb_begin();
for(var i=0;i<120;i++)total+=readX(seq[i%seq.length]);
__wb_end();
if(total!==600)throw Error('wrong sum '+total);
})();
