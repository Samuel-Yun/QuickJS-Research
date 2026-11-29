import statistics
from common import *
from validate import records,check_counts
def main():
    os.sched_setaffinity(0,{2});out=HERE/'zero_control01';out.mkdir(exist_ok=False)
    n=100000000;expected=((n*(n-1)//2+2**31)%2**32)-2**31
    template='''(function(){
var now=performance.now.bind(performance);
function integerControl(n){var sum=0;for(var i=0;i<n;i++)sum=(sum+i)|0;return sum;}
var start=now();
BEGIN
var result=integerControl(@N@);
END
var stop=now();
if(result!==@EXPECTED@)throw Error("integer control checksum");
print('WB_CONTROL_RESULT:'+JSON.stringify({elapsed_ms:stop-start,result:result,N:@N@}));
})();
'''.replace('@EXPECTED@',str(expected)).replace('@N@',str(n))
    # Replace markers after numeric substitutions, leaving no timed per-read switch.
    for mode in ['release','counts']:
        s=template.replace('BEGIN','__wb_begin();'if mode=='counts'else'').replace('END','__wb_end();'if mode=='counts'else'')
        (out/(mode+'.js')).write_text(s)
    rows=[]
    for rep in range(1,6):
        shift=(rep-1)%3
        for label in LABELS[shift:]+LABELS[:shift]:
            r=capture(label,out/'release.js',out/f'{label}.{rep}.json')
            payload=json.loads(next(l.split(':',1)[1]for l in r['stdout'].splitlines()if l.startswith('WB_CONTROL_RESULT:')))
            rows.append(dict(rep=rep,label=label,ms=payload['elapsed_ms'],checksum=payload['result']))
    for label in LABELS:
        r=capture(label,out/'counts.js',out/f'{label}.counts.json','counts');d=records(r)[0];check_counts(d,label)
        assert d['counters']['arg0_fuse_attempt']==d['counters']['loc0_fuse_attempt']==0
        assert d['opcodes'].get('get_field',0)==d['counters']['rdi_enter']==0
    summary={}
    for label in LABELS:
        v=[r['ms']for r in rows if r['label']==label]
        summary[label]=dict(median_ms=statistics.median(v),min_ms=min(v),max_ms=max(v),values=v)
    a=summary['SPARSE']['values'];b=summary['SPARSE_NO_FUSE']['values']
    summary['SPARSE_div_NO_FUSE_paired']=[x/y for x,y in zip(a,b)]
    summary['SPARSE_vs_NO_FUSE_percent']=(statistics.median(a)/statistics.median(b)-1)*100
    save(out/'summary.json',summary);csvout(out/'raw_timings.csv',rows)
    print('ZERO_CONTROL_PASS',summary,flush=True)
if __name__=='__main__':main()
