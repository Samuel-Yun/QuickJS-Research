function read(o) { return o.x; }
function invoke(o) { return o.m(); }
const p = {m() { return this.x; }};
const a = Object.create(p);
a.x = 3;
const b = {pad:99,x:5,m:p.m};
for (let i = 0; i < 1030; i++) {
    if (read(a) !== 3 || read(b) !== 5 || invoke(a) !== 3 || invoke(b) !== 5)
        throw Error("wrong read");
}
print("PORTABLE_PASS");
