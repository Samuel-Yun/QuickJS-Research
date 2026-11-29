function ownRead(o) { return o.x; }
function localRead(o) { var obj = o; var bias = 0; return obj.x + bias; }
function branchRead(a, b, flag) { return (flag ? b : a).x; }
var a = {x: 3, a: 0}, b = {x: 5, b: 0};
var result = 0;
for (var i = 0; i < 20; i++) {
    result += ownRead(a) + localRead(a);
    result += branchRead(a, b, i & 1);
}
print(result);
