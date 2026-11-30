from common import *
from validate import check_counts
def main():
    os.sched_setaffinity(0,{2});out=HERE/'training01';out.mkdir(exist_ok=True);rows=[]
    for suite in ['octane','sunspider']:
        for c in CATALOG['cases'][suite]:
            cooked=out/'records'/f'{suite}.{c["case"]}.json'
            if cooked.exists():r=json.loads(cooked.read_text())
            else:
                r=bench('SPARSE',suite,c,out/'raw','counts');check_counts(r['counts'],'SPARSE');save(cooked,r)
            rows.append(r);save(out/'samples.json',rows);print('PROFILE',len(rows),'/43',suite,c['name'],len(r['profile']['sites']),flush=True)
    save(out/'complete.json',dict(status='PASS',new_processes=43,wall_ms=sum(r['wall_ms']for r in rows)))
if __name__=='__main__':main()
