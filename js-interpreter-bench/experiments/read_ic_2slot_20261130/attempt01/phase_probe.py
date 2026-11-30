"""A short diagnostic to explain the observed loss of fused hits."""
from common import *
from validate import check_counts


def main():
    out = HERE/'phase01'
    out.mkdir(exist_ok=True)
    script = out/'phase.counts.js'
    script.write_text('''(function(){
function readX(o){return o.x;}
var a={x:3,a:0},b={pad:99,x:5};
for(var i=0;i<24;i++)readX(a);
readX(b);
__wb_begin();
var sum=0;
for(var i=0;i<120;i++)sum+=readX(a);
__wb_end();
if(sum!==360)throw Error('wrong sum');
print(sum);
})();
''')
    rows = []
    for label in LABELS:
        raw = capture(label, script, out/(label+'.json'), 'counts', snapshot=True)
        d = json.loads(next(l.split(':', 1)[1] for l in raw['stderr'].splitlines() if l.startswith('WB_COUNTS:')))
        check_counts(d)
        c = d['counters']
        if label == 'SPARSE':
            assert c['arg0_fuse_hit'] == 119 and c['rdi_fallback'] == c['rdi_own_update'] == 1
        else:
            assert c['arg0_fuse_hit'] == 0 and c['secondary_hit'] == 120
            assert c['rdi_fallback'] == c['rdi_own_update'] == 0
        rows.append(dict(label=label, counts=d))
        print('PHASE_PASS', label, c['arg0_fuse_hit'], c['secondary_hit'], c['rdi_fallback'])
    save(out/'summary.json', rows)


if __name__ == '__main__':
    main()
