import math,tarfile,tempfile
from common import *
from build import sources
from validate import check_counts
def region(q,a,b):return q.split(a,1)[1].split(b,1)[0]
def main():
    parent=base('SPARSE');manifests={}
    for label in MICRO_LABELS:
        for mode in ['release','counts']:
            m=json.loads((HERE/'builds'/f'{label}.{mode}.json').read_text());w=Path(m['binary']).parent;d=sources(label,mode)
            assert sha(m['binary'])==m['binary_sha256'];assert set(d)==set(m['sources'])
            for n,t in d.items():assert sha(w/n)==m['sources'][n]==hashlib.sha256(t.encode()).hexdigest()
            manifests[label,mode]=m
            if mode=='release':
                if label in ['A','SPARSE']:assert d==base(label)
                if label=='SELECTIVE_FUSE':
                    for n in ['read_ic_opcodes.inc','read_ic_runtime.inc','read_ic_types.h','four_runtime.inc','sparse_runtime.inc']:assert d[n]==parent[n]
                    assert region(d['quickjs.c'],'#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH')==region(parent['quickjs.c'],'#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH')
                    assert region(d['quickjs.c'],'typedef struct JSFunctionBytecode {','} JSFunctionBytecode;')==region(parent['quickjs.c'],'typedef struct JSFunctionBytecode {','} JSFunctionBytecode;')
                archive=HERE/'builds'/f'{label}-source.tar.gz'
                if not archive.exists():
                    with tarfile.open(archive,'w:gz')as z:
                        for n in sorted(d):z.add(w/n,arcname=n)
    pol=json.loads((HERE/'selection.json').read_text());assert not pol['heldout_used']
    assert pol['rule']==dict(min_attempts=1024,max_hit_percent_exclusive=5)
    assert sha(HERE/'selected_sites.h')==pol['header_sha256']
    for s in pol['selected']:assert s['attempts']>=1024 and s['hits']*100<s['attempts']*5
    with tempfile.TemporaryDirectory(prefix='qjs_selective_patch_')as temp:
        w=Path(temp)
        for n,t in parent.items():
            p=w/n;p.parent.mkdir(parents=True,exist_ok=True);p.write_text(t)
        r=subprocess.run(['patch','--batch','-p1','-i',str(HERE/'builds/SELECTIVE_FUSE.release.patch')],cwd=w,capture_output=True,text=True)
        assert r.returncode==0,(r.stdout,r.stderr)
        for n,t in sources('SELECTIVE_FUSE','release').items():assert(w/n).read_text()==t
    times=json.loads((HERE/'timing01/samples.json').read_text());assert len(times)==645==len({(r['suite'],r['case'],r['label'],r['rep'])for r in times})
    for r in times:
        c=next(c for c in CATALOG['cases'][r['suite']]if c['case']==r['case'])
        assert r['N']==c['N'] and r['script_sha256']==c['sha256'] and not r['stderr'] and r['exit_code']==0
        assert r['binary_sha256']==manifests[r['label'],'release']['binary_sha256']
    cr=json.loads((HERE/'training01/samples.json').read_text())+json.loads((HERE/'counts01/samples.json').read_text());assert len(cr)==129
    for r in cr:
        check_counts(r['counts'],r['label']);total=0
        for s in r['profile']['sites']:
            assert s['attempts']==s['hits']+s['misses'];total+=s['attempts']
            if s['disabled']:assert not(s['attempts']or s['hits']or s['misses'])and s['prefix_entries']<=s['handler']
            else:assert s['attempts']==s['prefix_entries'] and s['misses']<=s['handler']
        c=r['counts']['counters'];assert total==c['arg0_fuse_attempt']+c['loc0_fuse_attempt']
    for folder in ['micro_parents01','micro_selected01','heldout01']:
        rows=json.loads((HERE/folder/'counts.json').read_text())
        for r in rows:check_counts(r['counts'],r['label'])
    gate=json.loads((HERE/'validation_gate.json').read_text());assert gate['status']=='PASS'
    with(HERE/'analysis/all_timings.csv').open()as f:table=list(csv.DictReader(f))
    stats=json.loads((HERE/'analysis/summary.json').read_text())
    for suite in ['octane','sunspider']:
        for label in LABELS:
            g={}
            for r in table:
                if r['suite']==suite:g.setdefault(r['group']if suite=='octane'else r['case'],[]).append(math.log(float(r[label+'_ms'])))
            result=math.exp(sum(sum(x)/len(x)for x in g.values())/len(g));assert math.isclose(result,stats[suite][label]['GM_ms'],rel_tol=1e-12)
    save(HERE/'audit.json',dict(status='PASS',release_records=645,full_profile_records=129,frozen_sources_unchanged=True,
      Release_fusion_handler_and_read_IC_and_ctor_unchanged=True,no_per_site_Release_metadata_added=True,profile_rule_fixed=True,heldout_not_used_for_selection=True,
      source_hashes_verified=True,profile_partitions_valid=True,GM_recomputed=True))
    print('AUDIT_PASS',flush=True)
if __name__=='__main__':main()
