"""Validate and measure the two tagged construction IC candidates."""
import argparse
from collections import defaultdict
import csv
import json
import math
import os
from pathlib import Path
import statistics
import subprocess
import sys
import time

from build_nest import HERE, LABELS, PARENT, PHASES, OLD, LAYOUT, common, phase_of
import run_ortho as ortho

runner = ortho.runner
FOCUS = {'RayTrace', 'Richards', 'DeltaBlue', 'Typescript', 'crypto-aes',
         '3d-cube', 'date-format-xparb', 'access-binary-trees'}
KEYS = ['ctor_fast','ctor_negative','ctor_seed','ctor_publish','ctor_ticket_probe',
        'ctor_ticket_refresh','numeric_fast','nested_fast','nested_child_fast']


def select(label):
    runner.HERE, runner.LABEL = HERE/label, label
    runner.FOCUS = FOCUS


def validate(mode):
    select('SPARSE')
    baseline = runner.engine('release')['binary']
    tests = [HERE/'semantics.js', OLD/'semantics.js', ortho.REFINE/'proto_methods.js',
             runner.TESTS/'property_reads.js', runner.TESTS/'safety.js']
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for label in PARENT:
        select(label)
        out = runner.HERE/'validation'
        for script in tests:
            name = ('prior_nested' if script.parent == OLD else script.stem)
            got = runner.invoke(mode, ['--std', script], out/f'{name}.{mode}.json', env=env)
            ref = subprocess.run([baseline, '--std', str(script)], check=True, text=True,
                                 capture_output=True, env=common.ENV)
            assert got['stdout']==ref.stdout and not ref.stderr,(label,script,got)
            assert all(l.startswith('WB_COUNTS:') for l in got['stderr'].splitlines()),got['stderr']
            if mode=='counts' and script==tests[0]:
                c = runner.counts(got)
                assert c['numeric_fast'] and c['ctor_negative'] and c['ctor_publish'],c
                common.save(out/'mechanism.json',{k:c[k] for k in KEYS})
                print('MECHANISM',label,{k:c[k] for k in KEYS},flush=True)
        if mode=='counts':
            ray=next(c for c in common.CATALOG['cases']['octane'] if c['name']=='RayTrace')
            c=runner.sample('octane',ray,'counts')['counters']
            assert c['nested_fast'] and c['nested_child_fast'],c
            print('RAYTRACE_NESTED',label,c['nested_fast'],c['nested_child_fast'],flush=True)
        if mode in ('release','sanitize'):
            work = runner.HERE/'builds/work'/mode
            obj = work/('.obj/asan/ubsan' if mode=='sanitize' else '.obj')
            objects = [obj/f'{n}.o' for n in ('quickjs','dtoa','libregexp','libunicode','cutils')]
            exe = out/'roundtrip'
            flags=['-fsanitize=address,undefined','-no-pie'] if mode=='sanitize' else []
            subprocess.run(['gcc',*flags,'-I',str(work),str(HERE/'roundtrip.c'),*map(str,objects),
                            '-lm','-lpthread','-ldl','-o',str(exe)],check=True)
            assert subprocess.check_output([str(exe)],text=True,env=env).strip()=='ORTHO_NEST_ROUNDTRIP_PASS'
        if mode=='release':
            common.save(out/'gate.json',dict(status='PASS'))
        common.save(out/f'{mode}.gate.json',dict(status='PASS'))
        print('PASS',mode,label,flush=True)


def cases():
    data = [(s,c) for s in runner.SUITES for c in common.CATALOG['cases'][s]]
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    return sorted(data,key=lambda item:item[1]['name']!='RayTrace')


def release():
    os.sched_setaffinity(0,{2})
    rows=defaultdict(list)
    order=[]
    for i,(suite,c) in enumerate(cases()):
        k=i%len(LABELS)
        for label in LABELS[k:]+LABELS[:k]:
            select(label)
            if label in PARENT:
                assert json.loads((runner.HERE/'validation/gate.json').read_text())['status']=='PASS'
            rows[label].append(runner.sample(suite,c,'release'))
            order.append((suite,c['case'],label))
    for label,data in rows.items():
        common.save(HERE/label/'release/samples.json',data)
    common.save(HERE/'protocol.json',dict(cpu=2,repeats=1,first_Run_included=True,order=order,
                  TZ='Asia/Shanghai',LC_ALL='C'))
    release_report(rows)


def release_report(samples):
    ref = HERE.parents[1]/'native_confirmation_20261108/attempt02/statistics.csv'
    with ref.open() as f:
        original={(r['kind'],r['case']):float(r['median_ms'])
                  for r in csv.DictReader(f) if r['condition']=='A'}
    times={(r['suite'],r['case'],l):r['ms'] for l,rows in samples.items() for r in rows}
    names=('A',)+LABELS
    totals = {}
    doc = ['# 默认编译完整基准','', '每个 QuickJS 版本每项一个新进程。A 使用历史 30 次中位数。'
           '单位 ms/Run。括号依次为相对 A 和本批 SPARSE。','']
    for suite in runner.SUITES:
        groups=defaultdict(list)
        table=[]
        for c in common.CATALOG['cases'][suite]:
            key=suite,c['case']
            row={'A':original[key],**{l:times[(*key,l)] for l in LABELS}}
            groups[c['group']].append(row)
            table.append(dict(case=c['case'],name=c['name'],N=c['N'],**row))
        common.csvout(HERE/f'{suite}.csv',table)
        totals[suite]={l:runner.gm(runner.gm(row[l] for row in g) for g in groups.values()) for l in names}
        doc += [f'## {suite}','', '| 项目 | '+' | '.join(names)+' |','|---|'+'---:|'*len(names)]
        for row in table+[dict(name='**GM**',**totals[suite])]:
            doc.append('|'+row['name']+'|'+'|'.join(f'{row[l]:.4f}' if l=='A' else
                f'{row[l]:.4f} ({100*(row[l]/row["A"]-1):+.2f}% / {100*(row[l]/row["SPARSE"]-1):+.2f}%)'
                for l in names)+'|')
        doc.append('')
    (HERE/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(HERE/'summary.json',totals)
    print(json.dumps(totals,indent=2),flush=True)


def phase_report(path, samples):
    from math import exp,log
    rows={(r['case'],r['engine'],r['phase']):r['ms'] for r in samples}
    references=('A','NEST_COMBINED')
    previous={r['case']:{l:float(r[f'{l}_med4']) for l in references}
              for r in csv.DictReader((LAYOUT/'summary.csv').open())}
    assert len(rows)==43*len(LABELS)*len(PHASES)
    doc=['# 四相位完整基准','',
         '每版本四个编译相位各跑一次，CPU 2。先跑互相轮换的默认二进制，再逐项轮换其它相位。'
         'A 和 NEST_COMBINED 使用已有四相位结果。单位 ms/Run，括号依次为相对 A 和本批 SPARSE。','']
    totals={}
    for suite in runner.SUITES:
        cases_in_suite=common.CATALOG['cases'][suite]
        metrics={}
        for c in cases_in_suite:
            key=c['case']
            metrics[key]={**previous[key],**{
                l:statistics.median(rows[key,l,p] for p in PHASES) for l in LABELS}}
        def aggregate(get,l):
            groups=defaultdict(list)
            for c in cases_in_suite:
                groups[c['group']].append(log(get(c['case'],l)))
            return exp(statistics.mean(statistics.mean(v) for v in groups.values()))
        names=references+LABELS
        totals[suite]={
            'median4':{l:aggregate(lambda key,l:metrics[key][l],l) for l in names},
            'phases':{l:{p:aggregate(lambda key,l:rows[key,l,p],l) for p in PHASES} for l in LABELS}}
        doc += [f'## {suite}','', '| 项目 | '+' | '.join(names)+' |','|---|'+'---:|'*len(names)]
        table=[]
        for c in cases_in_suite+[dict(case='GM',name='**GM**')]:
            row=totals[suite]['median4'] if c['case']=='GM' else metrics[c['case']]
            table.append(dict(case=c['case'], **row))
            ref=row['SPARSE']
            doc.append('|'+c['name']+'|'+'|'.join(f'{row[l]:.4f}' if l=='A' else
                f'{row[l]:.4f} ({100*(row[l]/row["A"]-1):+.2f}% / {100*(row[l]/ref-1):+.2f}%)'
                for l in names)+'|')
        doc.append('')
        common.csvout(path/f'{suite}.csv',table)
    common.save(path/'summary.json',totals)
    (path/'results.md').write_text('\n'.join(doc)+'\n')
    print(json.dumps(totals,indent=2),flush=True)


def count_report():
    names = ['工作负载', '所有构造快路', '负缓存命中', '扩展学习入口', '扩展计划发布',
             '同版本票据探测', '票据重查', '数值构造', '父计划', '子计划直达']
    lines = ['# 运行区间独立计数']
    for label in PARENT:
        lines += ['', f'## {label}', '',
                  '| '+' | '.join(names)+' |', '|---|'+'---:|'*len(KEYS)]
        for row in json.loads((HERE/label/'counts/samples.json').read_text()):
            lines.append('|'+row['name']+'|'+'|'.join(f'{row["counters"][k]:,}' for k in KEYS)+'|')
    (HERE/'mechanisms.md').write_text('\n'.join(lines)+'\n')


def phases():
    os.sched_setaffinity(0,{2})
    folder=HERE/'phases'
    manifest=json.loads((folder/'manifest.json').read_text())
    inputs={}
    variants=[(l,p) for p in PHASES for l in LABELS]
    for l,p in variants:
        key=f'{l}_m{p:02d}'
        b=folder/('qjs_'+key)
        assert common.sha(b)==manifest['binaries'][key] and phase_of(b)==p
        inputs[l,p]=b
    common.save(folder/'protocol.json',dict(cpu=2, env={'TZ':'Asia/Shanghai','LC_ALL':'C'},
                    variants=variants, padding=manifest['padding'],
                    defaults_measured_first=manifest['default_phase'],
                    binaries=manifest['binaries']))
    raw=folder/'raw.jsonl'
    if raw.exists():
        logs=[json.loads(l) for l in raw.read_text().splitlines()]
    else:
        logs=[]
        for label in LABELS:
            phase=manifest['default_phase'][label]
            for row in json.loads((HERE/label/'release/samples.json').read_text()):
                assert row['binary_sha256']==manifest['binaries'][f'{label}_m{phase:02d}']
                logs.append(dict(case=row['case'],suite=row['suite'],engine=label,phase=phase,
                                 ms=row['ms'],N=row['N'],wall_ms=row['wall_ms'],from_default=True))
        raw.write_text(''.join(json.dumps(r)+'\n' for r in logs))
    cached={(r['case'],r['engine'],r['phase']) for r in logs}
    assert len(cached)==len(logs)
    order=cases()
    for i,(suite,c) in enumerate(order):
        k=i%len(variants)
        for l,p in variants[k:]+variants[:k]:
            key=(c['case'],l,p)
            if key in cached:
                continue
            script=runner.TESTS/c['path']
            assert common.sha(script)==c['sha256']
            cmd=[str(inputs[l,p])]
            if c['case']=='zlib.zlib':
                cmd+=['--std','-I',str(runner.TESTS/'support/zlib_read.js')]
            cmd.append(str(script))
            start=time.monotonic()
            out=subprocess.run(cmd,env=common.ENV,text=True,capture_output=True,timeout=600,check=True)
            prefix='OCTANE_IC_RESULT:' if suite=='octane' else 'TEB_RESULT:'
            line,=[l[len(prefix):] for l in out.stdout.splitlines() if l.startswith(prefix)]
            ms=common.validator.validate(json.loads(line),suite,c)
            row=dict(case=c['case'],suite=suite,engine=l,phase=p,ms=ms,N=c['N'],
                     wall_ms=(time.monotonic()-start)*1000,checksum=json.loads(line).get('checksum'))
            logs.append(row)
            with raw.open('a') as f: f.write(json.dumps(row)+'\n')
        print(f'PHASES {i+1}/{len(order)} {suite}/{c["name"]}',flush=True)
    for (l,p),b in inputs.items():
        assert common.sha(b)==manifest['binaries'][f'{l}_m{p:02d}']
    phase_report(folder,logs)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('actions',nargs='+',choices=['validate','validate-counts','validate-sanitize',
           'release','counts','phases'])
    for action in parser.parse_args().actions:
        if action.startswith('validate'):
            validate(action.split('-',1)[1] if '-' in action else 'release')
        elif action=='release':
            release()
        elif action=='counts':
            for label in PARENT:
                select(label)
                runner.bench('counts')
            count_report()
        else:
            phases()


if __name__=='__main__':
    main()
