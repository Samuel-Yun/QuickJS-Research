import argparse,math,statistics
from common import *
from validate import check_counts
CASES=['stable','alternating','phased']
def scripts():
    s=(HERE/'micro_template.js').read_text()
    for mode in ['release','counts']:
        p=HERE/'micro_scripts'/mode/'micro.js';p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text(s.replace('/*BEGIN*/','__wb_begin();'if mode=='counts'else'').replace('/*END*/','__wb_end();'if mode=='counts'else''))
def one(label,case,N,out,rep=1,mode='release',snapshot=False):
    r=capture(label,HERE/'micro_scripts'/mode/'micro.js',out/f'{case}.{label}.{mode}.{rep}.json',mode,snapshot=snapshot,args=[case,N])
    data=json.loads(next(l.split(':',1)[1]for l in r['stdout'].splitlines()if l.startswith('SF_MICRO:')))
    assert data['N']==N and data['mode']==case and data['checksum']==data['expected']
    r.update(case=case,N=N,rep=rep,ms=data['elapsed_ms'])
    if mode=='counts':
        r['counts']=json.loads(next(l.split(':',1)[1]for l in r['stderr'].splitlines()if l.startswith('WB_COUNTS:')));check_counts(r['counts'],label)
        if label!='A':r['profile']=json.loads(next(l.split(':',1)[1]for l in r['stderr'].splitlines()if l.startswith('SF_PROFILE:')))
    return r
def calibration():
    p=HERE/'calibration01';p.mkdir(exist_ok=False);N=1048576
    r=one('A','stable',N,p);chosen=min(268435456,2**math.ceil(math.log2(3200/r['ms']*N)))
    save(HERE/'micro_N.json',dict(N=chosen,calibration_N=N,calibration_ms=r['ms'],target_ms=3200));print('MICRO_N',chosen,flush=True)
def run(labels,cases,out):
    out.mkdir(exist_ok=False);N=json.loads((HERE/'micro_N.json').read_text())['N'];rows=[]
    for rep in range(1,6):
        for i,case in enumerate(cases):
            shift=(rep+i-1)%len(labels)
            for l in labels[shift:]+labels[:shift]:
                r=one(l,case,N,out/'raw',rep);rows.append(r);save(out/'samples.json',rows);print('MICRO',rep,case,l,round(r['ms'],3),flush=True)
    countrows=[]
    for case in cases:
        for l in labels:
            r=one(l,case,N,out/'raw',0,'counts',True);countrows.append(r);save(out/'counts.json',countrows)
    summary=[]
    for case in cases:
        vals={l:[r['ms']for r in rows if r['case']==case and r['label']==l]for l in labels}
        for l,v in vals.items():
            c=next(r for r in countrows if(r['case'],r['label'])==(case,l))['counts']['counters']
            summary.append(dict(case=case,label=l,N=N,median_ms=statistics.median(v),min_ms=min(v),max_ms=max(v),
                 vs_SPARSE_percent=(statistics.median(v)/statistics.median(vals['SPARSE'])-1)*100,
                 fuse_attempts=c['arg0_fuse_attempt']+c['loc0_fuse_attempt'],fuse_hits=c['arg0_fuse_hit']+c['loc0_fuse_hit'],
                 fuse_misses=c['arg0_fuse_miss']+c['loc0_fuse_miss'],fallback=c['rdi_fallback'],updates=c['rdi_own_update']))
    csvout(out/'summary.csv',summary);csvout(out/'raw_timings.csv',[{k:r[k]for k in ['case','label','rep','N','ms','binary_sha256','script_sha256']}for r in rows]);save(out/'summary.json',summary)
    save(out/'protocol.json',dict(labels=labels,cases=cases,repeats=5,CPU=2,N=N,source_sha256=sha(HERE/'micro_scripts/release/micro.js'),first_Run_included=True,warmup=0))
def main():
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=['parents','selected','heldout']);a=ap.parse_args();os.sched_setaffinity(0,{2});scripts()
    if not(HERE/'micro_N.json').exists():calibration()
    if a.stage=='parents':run(['A','SPARSE','SPARSE_NO_FUSE'],CASES,HERE/'micro_parents01')
    elif a.stage=='selected':run(['SPARSE','SPARSE_NO_FUSE','SELECTIVE_FUSE'],CASES,HERE/'micro_selected01')
    else:run(['SPARSE','SPARSE_NO_FUSE','SELECTIVE_FUSE'],['heldout_stable','heldout_burst8'],HERE/'heldout01')
if __name__=='__main__':main()
