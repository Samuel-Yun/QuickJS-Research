// Stress test 16B tagged single-slot Read IC: own, proto, own<->proto flip, put_field_shared, GC cycles
function assertEq(a, b, msg) {
  if (a !== b) throw new Error((msg || "assertEq") + ": got " + a + " expected " + b);
}

// 1. Bimorphic own read + v6 borrow fusion
function readX(o) { return o.x; }
const a1 = { x: 10, y: 1 };
const a2 = { y: 2, x: 20 };
const a3 = { z: 3, x: 30 };
for (let i = 0; i < 200; i++) {
  assertEq(readX(a1), 10);
  assertEq(readX(a2), 20);
  assertEq(readX(a3), 30);
}

// 2. Proto method read + proto mutation + own shadowing + delete back to proto
function Base() {}
Base.prototype.f = function() { return this.v + 1; };
function Sub1(v) { this.v = v; this.k1 = 1; }
Sub1.prototype = Object.create(Base.prototype);
function Sub2(v) { this.k2 = 2; this.v = v; }
Sub2.prototype = Object.create(Base.prototype);

function callF(o) { return o.f(); }
const s1 = new Sub1(5);
const s2 = new Sub2(7);
for (let i = 0; i < 50; i++) {
  assertEq(callF(s1), 6);
  assertEq(callF(s2), 8);
}
// Shadow with own method (proto -> own transition on same get_field2 site!)
s1.f = function() { return this.v * 10; };
assertEq(callF(s1), 50);
assertEq(callF(s2), 8);
// Delete own shadow (own -> proto transition!)
delete s1.f;
assertEq(callF(s1), 6);
// Overwrite proto method value live
Base.prototype.f = function() { return this.v + 100; };
assertEq(callF(s1), 105);
assertEq(callF(s2), 107);
// Getter conversion on proto
Object.defineProperty(Base.prototype, 'f', {
  get() { return function() { return this.v + 1000; }; },
  configurable: true
});
assertEq(callF(s1), 1005);

// 3. OP_put_field_shared (read followed by write of same atom on own vs proto!)
function incX(o) { o.x = o.x + 1; return o.x; }
const p1 = { x: 1 };
assertEq(incX(p1), 2);
assertEq(incX(p1), 3);
const pProto = { x: 100 };
const pChild = Object.create(pProto);
assertEq(incX(pChild), 101);
assertEq(pProto.x, 100);
assertEq(pChild.x, 101);

// 4. GC cycle through ReadICSite (function -> ProtoRead -> holder -> function)
for (let k = 0; k < 100; k++) {
  const proto = {};
  function runner(o) { return o.m(); }
  proto.m = function() { return runner ? 42 : 0; };
  const inst = Object.create(proto);
  assertEq(runner(inst), 42);
}
if (typeof std !== 'undefined' && std.gc) std.gc();
print("SINGLE16_TEST_OK");
