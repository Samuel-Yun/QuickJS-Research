(function(){
var now=performance.now.bind(performance);
function integerControl(n){var sum=0;for(var i=0;i<n;i++)sum=(sum+i)|0;return sum;}
var start=now();
__wb_begin();
var result=integerControl(100000000);
__wb_end();
var stop=now();
if(result!==887459712)throw Error("integer control checksum");
print('WB_CONTROL_RESULT:'+JSON.stringify({elapsed_ms:stop-start,result:result,N:100000000}));
})();
