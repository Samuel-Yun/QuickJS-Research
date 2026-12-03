"""Compare the likely regressions and coverage gains across four code layouts."""
import json
import os
import statistics
import subprocess
import sys

from build_v2 import BASE, HERE, LABELS, PREVIOUS, V2, common, sources
from run_v2 import runner
import phase_gate as prev

OUT = HERE/'phases'
V1 = 'TYPED_LAZY_v1'
CHECKS = (
    (BASE,V2,('zlib','Mandreel','PdfJS','CodeLoad.Closure','CodeLoad.JQuery')),
    (V1,V2,('zlib',)),
    (V2,'PROTO_MRU',('Richards','DeltaBlue','Gameboy','Typescript')),
    (V2,'OWN_MRU',('Typescript','access-nbody','EarleyBoyer.Boyer')),
    (V2,'WRITE_MRU',('access-nbody','access-binary-trees','Typescript')),
)


def prepare():
    prev.HERE,prev.LABELS,prev.sources,prev.OUT = HERE,LABELS,sources,OUT
    prev.prepare()


def measure(suite,case,binary):
    script = runner.TESTS/case['path']
    assert common.sha(script)==case['sha256']
    args = ['--std','-I',str(runner.TESTS/'support/zlib_read.js')] if case['name']=='zlib' else []
    cmd = [str(binary),*args,str(script)]
    proc = subprocess.run(cmd, env=common.ENV, capture_output=True, text=True,
                          timeout=600, check=True)
    prefix = 'OCTANE_IC_RESULT:' if suite=='octane' else 'TEB_RESULT:'
    result, = [json.loads(line[len(prefix):]) for line in proc.stdout.splitlines()
              if line.startswith(prefix)]
    return dict(ms=common.validator.validate(result,suite,case), command=cmd,
                stdout=proc.stdout,stderr=proc.stderr,N=case['N'])


def run():
    os.sched_setaffinity(0,{2})
    new = json.loads((OUT/'manifest.json').read_text())
    old = json.loads((PREVIOUS/'phases/manifest.json').read_text())
    binaries = {}
    seen = {}
    for label in (*LABELS,V1):
        if label==V1:
            source,archive,dir_ = 'TYPED_LAZY',old,PREVIOUS/'phases'
            samples = [json.loads((HERE/V1/'release/octane.zlib.zlib.json').read_text())]
        else:
            source,archive,dir_ = label,new,OUT
            samples = json.loads((HERE/label/'release/samples.json').read_text())
        for p in prev.PHASES:
            key = f'{source}_m{p:02d}'
            binary = dir_/f'qjs_{key}'
            assert common.sha(binary)==archive['sha'][key]
            binaries[label,p] = (binary,archive['sha'][key])
        phase = archive['default'][source]
        for row in samples:
            assert row['binary_sha256']==binaries[label,phase][1]
            seen[row['name'],label,phase] = row['ms']
    raw = OUT/'raw.jsonl'
    if raw.exists():
        for line in raw.read_text().splitlines():
            row = json.loads(line)
            assert row['binary_sha256']==binaries[row['version'],row['phase']][1]
            seen[row['case'],row['version'],row['phase']]=row['ms']
    allcases = {c['name']:(s,c) for s in runner.SUITES for c in common.CATALOG['cases'][s]}
    rows = []
    doc = ['# 四相位定向检查','',
           '每相位各一个进程。默认相位复用本批默认成绩。百分比比较四相位耗时中位数。','']
    for i,(parent,child,names) in enumerate(CHECKS):
        doc += [f'## {child} / {parent}','','| 项目 | 父版 | 候选 | 变化 | 更快相位 |',
                '|---|---:|---:|---:|---:|']
        for j,name in enumerate(names):
            suite,case = allcases[name]
            phase_order = prev.PHASES[(i+j)%4:] + prev.PHASES[:(i+j)%4]
            for k,phase in enumerate(phase_order):
                pair = (parent,child) if (i+j+k)%2==0 else (child,parent)
                for label in pair:
                    key = (name,label,phase)
                    if key in seen:
                        continue
                    binary,digest = binaries[label,phase]
                    m = measure(suite,case,binary)
                    seen[key] = m['ms']
                    m.update(case=name,version=label,phase=phase,binary_sha256=digest)
                    with raw.open('a') as f:
                        f.write(json.dumps(m)+'\n')
            a,b = ([seen[name,label,p] for p in prev.PHASES] for label in (parent,child))
            am,bm = statistics.median(a),statistics.median(b)
            pct = 100*(bm/am-1)
            faster = sum(y<x for x,y in zip(a,b))
            paired = {f'm{p:02d}_pct':100*(y/x-1) for p,x,y in zip(prev.PHASES,a,b)}
            rows.append(dict(case=name,parent=parent,version=child,parent_ms=am,child_ms=bm,
                             pct=pct,faster=faster,**paired))
            doc.append(f'|{name}|{am:.4f}|{bm:.4f}|{pct:+.2f}%|{faster}/4|')
            print('PHASE',child,'vs',parent,name,f'{pct:+.2f}%',f'{faster}/4',flush=True)
        doc.append('')
    common.csvout(OUT/'comparison.csv',rows)
    (OUT/'results.md').write_text('\n'.join(doc)+'\n')


if __name__=='__main__':
    for action in sys.argv[1:]:
        if action=='build':
            prepare()
        elif action=='run':
            run()
        else:
            raise SystemExit(action)
