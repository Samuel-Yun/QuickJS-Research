(function(){
function stableLoop(sequence, iterations, split) {
    var obj, sum = 0;
    for (var i = 0; i < iterations; i++) {
        obj = sequence[(i & 32767) | (i >= split ? 32768 : 0)];
        sum += obj.x;
    }
    return sum;
}
function alternatingLoop(sequence, iterations, split) {
    var obj, sum = 0;
    for (var i = 0; i < iterations; i++) {
        obj = sequence[(i & 32767) | (i >= split ? 32768 : 0)];
        sum += obj.x;
    }
    return sum;
}
function phasedLoop(sequence, iterations, split) {
    var obj, sum = 0;
    for (var i = 0; i < iterations; i++) {
        obj = sequence[(i & 32767) | (i >= split ? 32768 : 0)];
        sum += obj.x;
    }
    return sum;
}
var mode=scriptArgs[1], N=Number(scriptArgs[2]), seq=new Array(65536);
if(!Number.isInteger(N)||N<16||(N&15)||N>268435456)throw Error('N');
var a={x:3,a:0},b={x:5,b:0};
var reader=mode==='stable'?stableLoop:mode==='phased'?phasedLoop:alternatingLoop;
for(var i=0;i<seq.length;i++) {
    var useB=mode==='alternating'?(i&1):mode==='phased'?(i>=32768):mode==='heldout_burst8'?((i>>>3)&1):0;
    seq[i]=useB?b:a;
}
if(['stable','alternating','phased','heldout_stable','heldout_burst8'].indexOf(mode)<0)throw Error('mode');
var expected=(mode==='stable'||mode==='heldout_stable'?3:4)*N;
var now=performance.now.bind(performance),start=now();
__wb_begin();
var result=reader(seq,N,N/2);
__wb_end();
var stop=now();
if(result!==expected)throw Error('checksum '+result+' != '+expected);
print('SF_MICRO:'+JSON.stringify({mode:mode,N:N,checksum:result,expected:expected,elapsed_ms:stop-start}));
})();
