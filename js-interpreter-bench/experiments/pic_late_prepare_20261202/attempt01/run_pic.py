"""Validate, measure and report the three cumulative candidates."""
import argparse
from collections import defaultdict
import csv
import json
import math
import os
import statistics
import subprocess

from build_pic import HERE, PARENT, LABELS, COUNTERS, common
import run_nest as nest_run

runner=nest_run.runner
GROUPS={
    'TYPED_LAZY':{'Mandreel','PdfJS','Gameboy','CodeLoad.Closure','CodeLoad.JQuery','RayTrace'},
    'PROTO_PIC':{'Richards','DeltaBlue','Typescript','PdfJS','RayTrace'},
    'READ_WRITE_PIC':{'Richards','DeltaBlue','EarleyBoyer.Boyer','Typescript','RayTrace','access-nbody'},
}
EXTRA=list(COUNTERS.values())+['numeric_fast','nested_fast','nested_child_fast']


def select(label):
    runner.HERE,runner.LABEL=HERE/label,label
    runner.FOCUS=GROUPS.get(label,set())


def verify(mode):
    select(LABELS[0])
    parent=runner.engine('release')['binary']
    tests=[HERE/'smoke.js',PARENT/'semantics.js',nest_run.OLD/'semantics.js',
           runner.TESTS/'property_reads.js',runner.TESTS/'safety.js']
    env=dict(common.ENV,ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
             UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for label in LABELS[1:]:
        select(label)
        out=runner.HERE/'validation'
        for i,script in enumerate(tests):
            row=runner.invoke(mode,['--std',script],out/f'{mode}.{i}.json',env=env)
            ref=subprocess.run([parent,'--std',str(script)],check=True,text=True,
                               capture_output=True,env=common.ENV)
            assert row['stdout']==ref.stdout and not ref.stderr,(label,script)
            assert all(l.startswith('WB_COUNTS:') for l in row['stderr'].splitlines()),row['stderr']
            if mode=='counts' and i==0:
                c=runner.counts(row)
                required=['new_typed_get','new_typed_put','late_prepare']
                if label in LABELS[2:]: required+=['proto_extra_fill','proto_extra_hit','method_fused']
                if label==LABELS[3]: required+=['own_pic_upgrade','own_pic_hit','write_alt_hit']
                assert all(c[k] for k in required), {k:c[k] for k in EXTRA}
                common.save(out/'mechanism.json',{k:c[k] for k in EXTRA})
                print('MECHANISM',label,{k:c[k] for k in required},flush=True)
        if mode in ('release','sanitize'):
            work=runner.HERE/'builds/work'/mode
            objects=work/('.obj/asan/ubsan' if mode=='sanitize' else '.obj')
            flags=['-fsanitize=address,undefined','-no-pie'] if mode=='sanitize' else []
            exe=out/'roundtrip'
            cmd=['gcc',*flags,'-I',str(work),str(PARENT/'roundtrip.c'),
                 *(str(objects/(n+'.o')) for n in ('quickjs','dtoa','libregexp','libunicode','cutils')),
                 '-lm','-lpthread','-ldl','-o',str(exe)]
            subprocess.run(cmd,check=True)
            assert subprocess.check_output([str(exe)],env=env,text=True).strip()=='ORTHO_NEST_ROUNDTRIP_PASS'
        common.save(out/f'{mode}.gate.json',dict(status='PASS'))
        if mode=='release': common.save(out/'gate.json',dict(status='PASS'))
        print('PASS',mode,label,flush=True)


def report(samples):
    lookup={(r['suite'],r['case'],l):r['ms'] for l,v in samples.items() for r in v}
    totals={}
    doc=['# 默认编译 benchmark','',
         '各版本各项目一个进程，轮换先后。耗时为 ms/Run，括号相对本批 ORTHO_INIT_NEST。','']
    for suite in runner.SUITES:
        groups=defaultdict(list)
        rows=[]
        for case in common.CATALOG['cases'][suite]:
            vals={l:lookup[suite,case['case'],l] for l in LABELS}
            rows.append(dict(case=case['case'],name=case['name'],N=case['N'],**vals))
            groups[case['group']].append(vals)
        assert len(groups)==(14 if suite=='octane' else 26)
        common.csvout(HERE/f'{suite}.csv',rows)
        totals[suite]={l:math.exp(statistics.mean(statistics.mean(math.log(r[l]) for r in g)
                                                for g in groups.values())) for l in LABELS}
        doc.extend([f'## {suite}','','| 项目 | '+' | '.join(LABELS)+' |','|---|'+'---:|'*len(LABELS)])
        for row in rows+[dict(name='**GM**',**totals[suite])]:
            ref=row[LABELS[0]]
            cells=[f'{ref:.4f}']+[f'{row[l]:.4f} ({100*(row[l]/ref-1):+.2f}%)' for l in LABELS[1:]]
            doc.append('|'+row['name']+'|'+'|'.join(cells)+'|')
        doc.append('')
    (HERE/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(HERE/'summary.json',totals)
    print(json.dumps(totals,indent=2),flush=True)


def timed():
    os.sched_setaffinity(0,{2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    cases=[(s,c) for s in runner.SUITES for c in common.CATALOG['cases'][s]]
    # Read key coverage checks early. The full matrix still runs.
    focus={'RayTrace','Mandreel','Typescript','access-nbody'}
    cases.sort(key=lambda item:item[1]['name'] not in focus)
    samples=defaultdict(list)
    order=[]
    for i,(suite,case) in enumerate(cases):
        k=i%len(LABELS)
        for label in LABELS[k:]+LABELS[:k]:
            select(label)
            if label!=LABELS[0]:
                assert json.loads((runner.HERE/'validation/gate.json').read_text())['status']=='PASS'
            samples[label].append(runner.sample(suite,case,'release'))
            order.append([suite,case['case'],label])
    for label,rows in samples.items():
        common.save(HERE/label/'release/samples.json',rows)
    common.save(HERE/'protocol.json',dict(cpu=2,repeats=1,order=order,first_Run_included=True,TZ='Asia/Shanghai',LC_ALL='C'))
    report(samples)


def counts():
    lines=['# 关键工作负载的独立计数', '']
    for label in LABELS[1:]:
        select(label)
        runner.bench('counts')
        lines.extend([f'## {label}','','| 项目 | '+' | '.join(EXTRA)+' |','|---|'+'---:|'*len(EXTRA)])
        for row in json.loads((runner.HERE/'counts/samples.json').read_text()):
            lines.append('|'+row['name']+'|'+'|'.join(f'{row["counters"][k]:,}' for k in EXTRA)+'|')
        lines.append('')
    (HERE/'mechanisms.md').write_text('\n'.join(lines)+'\n')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('commands',nargs='+',choices=('verify','verify-counts','verify-sanitize','release','counts'))
    for command in p.parse_args().commands:
        if command.startswith('verify'):
            verify(command.split('-',1)[1] if '-' in command else 'release')
        elif command=='release':
            timed()
        else:
            counts()
