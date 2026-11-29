import argparse, statistics
from common import *
from validate import check_counts
def main():
    ap=argparse.ArgumentParser();ap.add_argument('mode',choices=['timing','counts']);a=ap.parse_args()
    os.sched_setaffinity(0,{2});out=HERE/('timing01'if a.mode=='timing'else'counts01');out.mkdir(exist_ok=True)
    schedule=[];repeats=5 if a.mode=='timing'else 1
    for rep in range(1,repeats+1):
        for i in range(26):
            for j,suite in enumerate(['octane','sunspider']):
                if i>=len(CATALOG['cases'][suite]):continue
                c=CATALOG['cases'][suite][i];shift=(rep+i+j-1)%3
                for label in LABELS[shift:]+LABELS[:shift]:
                    if a.mode=='counts' and label=='SPARSE':continue
                    schedule.append(dict(rep=rep,suite=suite,case=c,label=label))
    protocol=dict(mode=a.mode,repeats=repeats,CPU=2,locale='C',TZ='Asia/Shanghai',first_Run_included=True,
         extra_warmup=0,counting_does_not_clear_caches=True,Run_N_unchanged=True,schedule=schedule,
         engines={l:dict(binary=binary(l,'release'if a.mode=='timing'else'counts'),sha256=sha(binary(l,'release'if a.mode=='timing'else'counts')))for l in LABELS})
    if (out/'protocol.json').exists():assert json.loads((out/'protocol.json').read_text())==protocol
    else:save(out/'protocol.json',protocol)
    rows=[]
    for i,j in enumerate(schedule):
        cooked=out/'records'/f'{j["suite"]}.{j["case"]["case"]}.{j["label"]}.{j["rep"]}.json'
        if cooked.exists():r=json.loads(cooked.read_text())
        else:
            r=bench(j['label'],j['suite'],j['case'],out/'raw',mode='release'if a.mode=='timing'else'counts',rep=j['rep'])
            if a.mode=='counts':check_counts(r['counts'],j['label'])
            save(cooked,r)
        rows.append(r);save(out/'samples.json',rows)
        print(a.mode.upper(),f'{i+1}/{len(schedule)}',j['rep'],r['suite'],r['name'],r['label'],round(r['ms'],6),flush=True)
    if a.mode=='timing':csvout(out/'raw_timings.csv',[{k:r[k]for k in ['suite','case','name','group','label','rep','N','ms','wall_ms','binary_sha256','script_sha256']}for r in rows])
    save(out/'complete.json',dict(status='PASS',new_processes=len(rows),checksums='PASS'))
if __name__=='__main__':main()
