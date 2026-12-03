"""Four-phase checks for the workloads targeted by each stage."""
from collections import defaultdict
import json
import os
import shutil
import statistics
import subprocess

from build_pic import HERE,PARENT,LABELS,common,nest,sources,once
from run_pic import runner

PHASES=(0,16,32,48)
CHECKS=(
    ('Mandreel','PdfJS','CodeLoad.Closure'),
    ('Richards','DeltaBlue','Typescript'),
    ('Typescript','EarleyBoyer.Boyer','access-nbody'),
)
OUT=HERE/'phases'


def prepare():
    OUT.mkdir(exist_ok=True)
    pads={}
    for label in LABELS:
        release=json.loads((HERE/label/'builds/release.json').read_text())
        binary=release['binary']
        assert common.sha(binary)==release['binary_sha256']
        default=nest.phase_of(binary)
        shutil.copy2(binary,OUT/f'qjs_{label}_m{default:02d}')
        have={default:0}
        if label==LABELS[0]:
            old=json.loads((PARENT/'phases/manifest.json').read_text())
            for phase in PHASES:
                if phase==default: continue
                path=PARENT/'phases'/f'qjs_{label}_m{phase:02d}'
                assert common.sha(path)==old['binaries'][f'{label}_m{phase:02d}']
                shutil.copy2(path,OUT/path.name)
                have[phase]=old['padding'][label][str(phase)]
        else:
            work=HERE/label/'builds/work/phase'
            _, code=sources(label,'release')
            for name,src in code.items():
                f=work/name
                f.parent.mkdir(exist_ok=True,parents=True)
                f.write_text(src)
            anchor='static JSValue JS_CallInternal(JSContext *caller_ctx,'
            for n in (1,16,32,48,64,80,96):
                if len(have)==4: break
                pad=(f'static __attribute__((used,noinline)) void qjs_layout_pad(void) '
                     f'{{ __asm__ volatile(".rept {n}\\nnop\\n.endr"); }}\n')
                (work/'quickjs.c').write_text(once(code['quickjs.c'],anchor,pad+anchor))
                with (HERE/label/'builds'/f'pad{n:02d}.log').open('w') as log:
                    subprocess.run(['make','-j2','-o','repl.c','qjs'],cwd=work,env=common.ENV,
                                   stdout=log,stderr=subprocess.STDOUT,check=True)
                phase=nest.phase_of(work/'qjs')
                if phase not in have:
                    shutil.copy2(work/'qjs',OUT/f'qjs_{label}_m{phase:02d}')
                    have[phase]=n
        assert set(have)==set(PHASES),(label,have)
        assert all(nest.phase_of(OUT/f'qjs_{label}_m{p:02d}')==p for p in PHASES)
        pads[label]=have
        print('PHASE BUILD',label,have,flush=True)
    common.save(OUT/'manifest.json',dict(pads=pads,default={
        l:nest.phase_of(json.loads((HERE/l/'builds/release.json').read_text())['binary']) for l in LABELS},
        sha={f'{l}_m{p:02d}':common.sha(OUT/f'qjs_{l}_m{p:02d}') for l in LABELS for p in PHASES}))


def run():
    os.sched_setaffinity(0,{2})
    m=json.loads((OUT/'manifest.json').read_text())
    allcases={c['name']:(s,c) for s in runner.SUITES for c in common.CATALOG['cases'][s]}
    raw=OUT/'raw.jsonl'
    seen={}
    if raw.exists():
        for line in raw.read_text().splitlines():
            r=json.loads(line)
            seen[r['name'],r['label'],r['phase']]=r
    for l in LABELS:
        for p in PHASES:
            assert common.sha(OUT/f'qjs_{l}_m{p:02d}')==m['sha'][f'{l}_m{p:02d}']
        for r in json.loads((HERE/l/'release/samples.json').read_text()):
            phase=m['default'][l]
            assert r['binary_sha256']==m['sha'][f'{l}_m{phase:02d}']
            seen[r['name'],l,phase]=dict(name=r['name'],label=l,phase=phase,ms=r['ms'],default=True)
    doc=['# 四相位定向检查','',
         '每个项目比较直接父版和本阶段版本。纳入默认计时，每个其它相位各跑一次。单位 ms/Run。','']
    csvrows=[]
    for i,targets in enumerate(CHECKS):
        prev,cur=LABELS[i:i+2]
        doc.extend([f'## {cur} / {prev}','','| 项目 | 父版中位数 | 本阶段中位数 | 变化 | 各相位更快 |','|---|---:|---:|---:|---:|'])
        for j,name in enumerate(targets):
            suite,c=allcases[name]
            variants=[(l,p) for p in PHASES for l in (prev,cur)]
            offset=(i+j)%len(variants)
            for l,p in variants[offset:]+variants[:offset]:
                if (name,l,p) in seen: continue
                script=runner.TESTS/c['path']
                assert common.sha(script)==c['sha256']
                out=subprocess.run([str(OUT/f'qjs_{l}_m{p:02d}'),str(script)],env=common.ENV,
                                   capture_output=True,text=True,timeout=600,check=True)
                prefix='OCTANE_IC_RESULT:' if suite=='octane' else 'TEB_RESULT:'
                line,=[l0[len(prefix):] for l0 in out.stdout.splitlines() if l0.startswith(prefix)]
                ms=common.validator.validate(json.loads(line),suite,c)
                result=dict(name=name,label=l,phase=p,ms=ms,default=False)
                seen[name,l,p]=result
                with raw.open('a') as f:f.write(json.dumps(result)+'\n')
            parent_times,stage_times=(
                [seen[name,l,p]['ms'] for p in PHASES] for l in (prev,cur)
            )
            a,b=statistics.median(parent_times),statistics.median(stage_times)
            pct=100*(b/a-1)
            pairs={f'change_m{phase:02d}_pct':100*(child/parent-1)
                   for phase,parent,child in zip(PHASES,parent_times,stage_times)}
            faster=sum(p<0 for p in pairs.values())
            csvrows.append(dict(case=name,parent=prev,stage=cur,parent_ms=a,stage_ms=b,
                                change_pct=pct,faster_phases=faster,**pairs))
            doc.append(f'|{name}|{a:.4f}|{b:.4f}|{pct:+.2f}%|{faster}/4|')
            print('PHASE CHECK',cur,name,f'{pct:+.2f}%',f'{faster}/4',flush=True)
        doc.append('')
    common.csvout(OUT/'comparison.csv',csvrows)
    (OUT/'results.md').write_text('\n'.join(doc)+'\n')


if __name__=='__main__':
    import sys
    for action in sys.argv[1:]:
        if action=='build':prepare()
        elif action=='run':run()
        else:raise SystemExit(action)
