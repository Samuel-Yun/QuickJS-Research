(function() {
function read(o) { return o.x; }
var a = {x: 3, a: 0}, b = {pad: 99, x: 5};
for (var i = 0; i < 24; i++) read(i & 1 ? b : a);
var total = 0;
__wb_begin();
for (var i = 0; i < 120; i++) total += read(i & 1 ? b : a);
__wb_end();
if (total !== 480) throw Error('wrong checksum');
})();
