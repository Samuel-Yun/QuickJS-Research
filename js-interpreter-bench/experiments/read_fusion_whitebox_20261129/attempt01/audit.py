import math, tarfile, tempfile
from common import *
from build import sources
from validate import check_counts
def main():
    release={}
    for label in LABELS:
        for mode in ['release','counts']:
            m=json.loads((HERE/'builds'/f'{label}.{mode}.json').read_text())
            w=Path(m['binary']).parent;d=sources(label,mode)
            assert sha(m['binary'])==m['binary_sha256']
            assert set(m['sources'])==set(d)
            for n,t in d.items():assert sha(w/n)==m['sources'][n]==hashlib.sha256(t.encode()).hexdigest(),(label,mode,n)
            if mode=='release':
                release[label]=m
                assert not any('whitebox' in n for n in d)
                if label in ['A','SPARSE']:assert d==base(label)
                else:assert [n for n in d if d[n]!=base(label)[n]]==['read_ic_prepare.inc']
                archive=HERE/'builds'/f'{label}-source.tar.gz'
                if not archive.exists():
                    with tarfile.open(archive,'w:gz')as z:
                        for n in sorted(d):z.add(w/n,arcname=n)
                with tarfile.open(archive,'r:gz')as z:
                    assert {m.name for m in z.getmembers()}==set(d)
                    for n,h in m['sources'].items():assert hashlib.sha256(z.extractfile(n).read()).hexdigest()==h
    rows=json.loads((HERE/'timing01/samples.json').read_text());counts=json.loads((HERE/'counts01/samples.json').read_text())
    assert len(rows)==645 and len(counts)==129
    assert len({(r['suite'],r['case'],r['label'],r['rep'])for r in rows})==645
    assert len({(r['suite'],r['case'],r['label'])for r in counts})==129
    for r in rows+counts:
        c=next(c for c in CATALOG['cases'][r['suite']]if c['case']==r['case'])
        assert r['N']==c['N'] and r['original_sha256']==c['sha256']
        prefix='OCTANE_IC_RESULT:'if r['suite']=='octane'else'TEB_RESULT:'
        p=json.loads(next(x[len(prefix):]for x in r['stdout'].splitlines()if x.startswith(prefix)))
        assert validator.validate(p,r['suite'],c)==r['ms'] and r['exit_code']==0
        if r['mode']=='release':
            assert not r['stderr'] and r['script_sha256']==c['sha256']
            assert r['binary_sha256']==release[r['label']]['binary_sha256']
        else:
            check_counts(r['counts'],r['label'])
            text=(TESTS/c['path']).read_text()
            if r['suite']=='octane':
                text=once(text,'  var started=now();','  var started=now();\n  __wb_begin();')
                text=once(text,'  var stopped=now();','  __wb_end();\n  var stopped=now();')
            else:
                text=once(text,'    __tebStarted = benchNow();','    __tebStarted = benchNow();\n    __wb_begin();')
                text=once(text,'    __tebStopped = benchNow();','    __wb_end();\n    __tebStopped = benchNow();')
            assert (HERE/'diagnostic_scripts'/c['path']).read_text()==text
            assert r['script_sha256']==hashlib.sha256(text.encode()).hexdigest()
    for name,n in [('timing01',645),('counts01',129)]:
        assert len(list((HERE/name/'raw').glob('*.json')))==n
        assert json.loads((HERE/name/'complete.json').read_text())['status']=='PASS'
    with tempfile.TemporaryDirectory(prefix='qjs_fusion_patch_')as temp:
        w=Path(temp);(w/'read_ic_prepare.inc').write_text(base('SPARSE')['read_ic_prepare.inc'])
        r=subprocess.run(['patch','-p1','-i',str(HERE/'builds/SPARSE_NO_FUSE.release.patch')],cwd=w,capture_output=True,text=True)
        assert r.returncode==0,(r.stdout,r.stderr)
        assert (w/'read_ic_prepare.inc').read_text()==sources('SPARSE_NO_FUSE','release')['read_ic_prepare.inc']
    stats=json.loads((HERE/'analysis/summary.json').read_text())
    with(HERE/'analysis/all_timings.csv').open()as f:table=list(csv.DictReader(f))
    for suite in ['octane','sunspider']:
        for label in LABELS:
            groups={}
            for c in CATALOG['cases'][suite]:
                r=next(r for r in table if(r['suite'],r['case'])==(suite,c['case']))
                groups.setdefault(c['group']if suite=='octane'else c['case'],[]).append(math.log(float(r[label+'_median_ms'])))
            v=math.exp(sum(sum(x)/len(x)for x in groups.values())/len(groups))
            assert math.isclose(v,stats[suite][label]['GM_ms'],rel_tol=1e-12)
    checks=dict(status='PASS',release_records=645,diagnostic_records=129,extra_zero_control_release=15,
       frozen_sources_unchanged=True,NO_FUSE_only_prepare_changed=True,all_original_inputs_N_checksums_valid=True,
       source_binary_archive_hashes_valid=True,read_and_fusion_partitions_valid=True,GM_recomputed=True,
       source_archives={l:sha(HERE/'builds'/f'{l}-source.tar.gz')for l in LABELS})
    # Check relative documentation links without treating inline code as paths.
    import re
    for doc in ['README.md','short_report.md','implementation.md','commands.md','methodology.md']:
        for target in re.findall(r'\]\(([^)]+)\)',(HERE/doc).read_text()):
            if '://'not in target:assert (HERE/target.split('#',1)[0]).exists(),(doc,target)
    save(HERE/'audit.json',checks)
    ledger={str(p.relative_to(HERE)):sha(p)for sub in ['timing01/raw','counts01/raw','zero_control01']for p in (HERE/sub).glob('*.json')}
    save(HERE/'raw_hashes.json',ledger)
    print('AUDIT_PASS',checks,flush=True)
if __name__=='__main__':main()
