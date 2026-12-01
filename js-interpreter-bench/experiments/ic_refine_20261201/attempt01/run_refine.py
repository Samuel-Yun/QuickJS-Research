"""Validate, time and summarize the same-batch refinement experiments."""
import argparse
from collections import defaultdict
import csv
import importlib.util
import json
import os
import subprocess

from build_refine import HERE, EXPS, LABELS, ideas, common

spec = importlib.util.spec_from_file_location('harness', ideas.single.DUAL/'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
OLD = EXPS/'ic_ideas456_20261130/attempt01'
EPOCH = EXPS/'proto_epoch_ic_20261130/attempt01'
FOCUS = {
    'SPARSE': {'Richards','DeltaBlue','EarleyBoyer.Boyer','Splay','RayTrace'},
    'TYPED_ONLY': {'Gameboy','zlib','Mandreel','NavierStokes','access-fannkuch','bitops-nsieve-bits'},
    'PTR_MRU24': {'DeltaBlue','Splay','RayTrace','Typescript','3d-raytrace','Crypto.Decrypt'},
    'PROTO_SLIM': {'Richards','DeltaBlue','EarleyBoyer.Boyer','access-binary-trees','PdfJS'},
    'STORE_PTR': {'RayTrace','Richards','access-nbody','access-binary-trees','DeltaBlue'},
}
KEYS = {
    'SPARSE':['arg0_fuse_hit','loc0_fuse_hit','rdi_fallback','rdi2_proto_hit'],
    'TYPED_ONLY':['ref_fill','ref_hit','ref_write'],
    'PTR_MRU24':['arg0_fuse_hit','loc0_fuse_hit','rdi_fallback','ref_side','ref_fill'],
    'PROTO_SLIM':['ref_hit','ref_fill','ref_ticket','rdi2_fallback'],
    'STORE_PTR':['ic_write','ic_hit','ref_hit','ic_fill','ic_invalidate','ic_fallback'],
}


def select(label):
    runner.HERE, runner.LABEL = HERE/label, label
    runner.FOCUS = FOCUS.get(label,set())


def validate(mode):
    select('SPARSE')
    baseline = runner.engine('release')['binary']
    for label in LABELS[1:]:
        select(label)
        dst = runner.HERE/'validation'
        probes = {
            'TYPED_ONLY': [(HERE/'typed_sites.js',[]),(OLD/'verify.js',['KEYED_QUICKEN'])],
            'PTR_MRU24': [(HERE/'verify.js',[label]),(ideas.single.DUAL/'semantics.js',[])],
            'PROTO_SLIM': [(EPOCH/'semantics.js',[]),(HERE/'proto_methods.js',[])],
            'STORE_PTR': [(HERE/'verify.js',[label]),(OLD/'verify.js',['STORE_EPOCH'])],
        }[label]
        env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
                    UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
        for i,(script,args) in enumerate(probes+[(runner.TESTS/'property_reads.js',[]),(runner.TESTS/'safety.js',[])]):
            got = runner.invoke(mode,['--std',script,*args],dst/f'{mode}.{i}.json',env=env)
            assert all(line.startswith('WB_COUNTS:') for line in got['stderr'].splitlines()), got['stderr']
            ref = subprocess.run([baseline,'--std',str(script),*args],
                                 env=common.ENV,text=True,capture_output=True,check=True)
            assert got['stdout'] == ref.stdout
        if mode=='release':
            work = runner.HERE/'builds/work/release'
            sources = [work/'.obj'/f'{n}.o' for n in ('quickjs','dtoa','libregexp','libunicode','cutils')]
            exe=dst/'roundtrip'
            scenario={'TYPED_ONLY':'KEYED_QUICKEN','STORE_PTR':'STORE_EPOCH'}.get(label,'GLOBAL_SLOT')
            subprocess.run(['gcc','-I',str(work),str(OLD/'roundtrip.c'),*map(str,sources),
                      '-lm','-lpthread','-ldl','-o',str(exe)],check=True)
            assert subprocess.check_output([str(exe),scenario], text=True).strip()=='IC_ROUNDTRIP_PASS'
        if mode=='counts':
            script,args=probes[0]
            result=runner.invoke('counts',['--std',script,*args],dst/'mechanism.json')
            c=runner.counts(result)
            if label=='TYPED_ONLY':
                raw = next(l for l in result['stderr'].splitlines() if l.startswith('WB_COUNTS:'))
                opcodes = json.loads(raw.split(':',1)[1])['opcodes']
                assert c['ref_fill'] == 6 and c['ref_hit'] >= 116 and c['ref_write'] >= 116,c
                assert all(opcodes['typed_'+op+'_'+kind] >= 29
                           for op in ('get','put') for kind in ('u8','i32','f64')), opcodes
            if label=='PTR_MRU24': assert c['ref_side'] >= 100 and c['arg0_fuse_hit'] == 120,c
            if label=='PROTO_SLIM': assert c['ref_hit'] == c['ref_ticket'] == 120,c
            if label=='STORE_PTR': assert c['ic_hit'] and c['ref_hit'] >= 120,c
            print('MECHANISM',label,{k:c[k] for k in KEYS[label]},flush=True)
        common.save(dst/f'{mode}.gate.json',dict(status='PASS'))
        if mode=='release': common.save(dst/'gate.json',dict(status='PASS',serialization=True,rom=True))
        print('PASS',mode,label,flush=True)
    if mode=='release':
        common.save(HERE/'SPARSE/validation/gate.json',dict(status='PASS',source='manifest-verified frozen SPARSE'))


def release():
    os.sched_setaffinity(0,{2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    grouped = defaultdict(list)
    schedule = []
    for si,suite in enumerate(runner.SUITES):
        for i,case in enumerate(common.CATALOG['cases'][suite]):
            k=(i+si)%len(LABELS)
            for label in LABELS[k:]+LABELS[:k]:
                select(label)
                if label!='SPARSE':
                    assert json.loads((runner.HERE/'validation/gate.json').read_text())['status']=='PASS'
                sample=runner.sample(suite,case,'release')
                grouped[label].append(sample)
                schedule.append((suite,case['case'],label))
    for label,rows in grouped.items():
        common.save(HERE/label/'release/samples.json',rows)
    common.save(HERE/'protocol.json',dict(CPU=2,repeats=1,TZ='Asia/Shanghai',LC_ALL='C',
                                           order=schedule,first_Run_included=True))


def report():
    tables = {}
    for l in LABELS:
        rows=json.loads((HERE/l/'release/samples.json').read_text())
        assert len({(r['suite'],r['case']) for r in rows})==len(rows)==43
        tables[l]={(r['suite'],r['case']):r for r in rows}
    doc=['# 第二轮 IC 同批筛选','',
         '每版每项一个新进程，包含现场重测的 SPARSE。CPU 2，版本按项目轮换。'
         '单位为 ms/Run，括号为相对本批 SPARSE 的耗时变化。负数更快。','']
    totals={}
    extremes={}
    for suite in runner.SUITES:
        rows=[]
        for item in common.CATALOG['cases'][suite]:
            key=suite,item['case']
            ref=tables['SPARSE'][key]
            r={k:ref[k] for k in ['suite','case','name','group','N']}
            for l in LABELS:
                m=tables[l][key]
                assert m['script_sha256']==ref['script_sha256'] and m['N']==r['N']
                r[l]=m['ms']
                if l!='SPARSE': r[l+'_pct']=100*(m['ms']/ref['ms']-1)
            rows.append(r)
        common.csvout(HERE/(suite+'.csv'),rows)
        gm={}
        for l in LABELS:
            groups=defaultdict(list)
            for r in rows:
                groups[r['group'] if suite=='octane' else r['case']].append(r[l])
            gm[l]=runner.gm(runner.gm(v) for v in groups.values())
        ratios={l+'_pct':100*(gm[l]/gm['SPARSE']-1) for l in LABELS[1:]}
        totals[suite]={'GM_ms':gm,**ratios}
        extremes[suite] = {
            l: {key: (r['name'],r[l+'_pct'])
                for key,r in [('best',min(rows,key=lambda r:r[l+'_pct'])),
                              ('worst',max(rows,key=lambda r:r[l+'_pct']))]}
            for l in LABELS[1:]
        }
        doc += [f'## {suite}','', '| 项目 | '+' | '.join(LABELS)+' |','|---|'+'---:|'*len(LABELS)]
        for r in rows + [dict(name='**整体 GM**',**gm,**ratios)]:
            doc.append(f'|{r["name"]}|{r["SPARSE"]:.4f}|'+
                       '|'.join(f'{r[l]:.4f} ({r[l+"_pct"]:+.2f}%)' for l in LABELS[1:])+'|')
        doc.append('')
    overview=['| 版本 | Octane GM | SunSpider GM |','|---|---:|---:|']
    for l in LABELS:
        cells=[]
        for suite in runner.SUITES:
            value=totals[suite]['GM_ms'][l]
            cells.append(f'{value:.4f}' if l=='SPARSE' else
                         f'{value:.4f} ({totals[suite][l+"_pct"]:+.2f}%)')
        overview.append('|'+l+'|'+'|'.join(cells)+'|')
    doc[4:4]=overview+['']
    doc += ['## 单项变化最大值','',
            '| 套件 | 版本 | 下降最多 | 上升最多 |','|---|---|---:|---:|']
    for suite,picks in extremes.items():
        for l,items in picks.items():
            best,worst=items['best'],items['worst']
            doc.append(f'|{suite}|{l}|{best[0]} {best[1]:+.2f}%|{worst[0]} {worst[1]:+.2f}%|')
    doc.append('')
    for l,keys in KEYS.items():
        p=HERE/l/'counts/samples.json'
        if not p.exists(): continue
        doc += [f'## {l} 独立计数','',
                '| 项目 | '+' | '.join(keys)+' |','|---|'+'---:|'*len(keys)]
        for r in json.loads(p.read_text()):
            doc.append(f'|{r["name"]}|'+'|'.join(f'{r["counters"][k]:,}' for k in keys)+'|')
        doc.append('')
    (HERE/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(HERE/'summary.json',dict(totals,extremes=extremes))
    print(json.dumps(totals,indent=2))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode',choices=['validate','validate-counts','sanitize','release','counts','report'])
    m=p.parse_args().mode
    if m=='validate': validate('release')
    elif m=='validate-counts': validate('counts')
    elif m=='sanitize': validate('sanitize')
    elif m=='release': release()
    elif m=='report': report()
    else:
        for l in LABELS:
            select(l)
            runner.bench('counts')
