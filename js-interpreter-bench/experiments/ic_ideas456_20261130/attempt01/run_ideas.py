"""Validate independent ICs and run each of their Release cases once."""
import argparse
from collections import defaultdict
import csv
import importlib.util
import json
import os
import subprocess

from build_ideas import HERE, LABELS, single, common

spec = importlib.util.spec_from_file_location('shared_runner', single.DUAL/'run.py')
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)
FIELDS = ['ic_candidate', 'ic_fill', 'ic_hit', 'ic_invalidate', 'ic_read', 'ic_write', 'ic_fallback']
FOCUS = {
    'STORE_EPOCH': {'RayTrace','DeltaBlue','Splay','Typescript','PdfJS','access-binary-trees'},
    'KEYED_QUICKEN': {'Gameboy','NavierStokes','Mandreel','zlib','3d-morph','access-fannkuch','access-nsieve','math-spectral-norm'},
    'GLOBAL_SLOT': {'Richards','EarleyBoyer.Earley','EarleyBoyer.Boyer','RayTrace','Mandreel','3d-cube','3d-raytrace','date-format-xparb','string-base64'},
}


def select(label):
    runner.HERE = HERE/label
    runner.LABEL = label
    runner.FOCUS = FOCUS[label]


def validate(mode='release'):
    os.sched_setaffinity(0, {2})
    for label in LABELS:
        select(label)
        out = runner.HERE/'validation'
        env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
                   UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
        r = runner.invoke(mode, ['--std', HERE/'verify.js', label], out/f'verify.{mode}.json', env=env)
        assert r['stdout'].strip() == 'IC_IDEA_PASS '+label
        assert not r['stderr']
        for script in [runner.TESTS/'property_reads.js', runner.TESTS/'safety.js']:
            r = runner.invoke(mode, ['--std', script], out/f'{script.stem}.{mode}.json', env=env)
            expected = runner.PARENT/'validation01'/f'{script.stem}.SPARSE.release.json'
            assert r['stdout'] == json.loads(expected.read_text())['stdout']
            assert not r['stderr']
        if mode == 'sanitize':
            common.save(out/'sanitize.json', dict(status='PASS', ASan=True, UBSan=True, LSan=False))
            print('SANITIZER_PASS',label,flush=True)
            continue

        p = subprocess.run([common.binary('SPARSE'), '--std', str(HERE/'verify.js'), label],
                           env=common.ENV, text=True, capture_output=True, check=True)
        assert p.stdout.strip() == 'IC_IDEA_PASS '+label
        r = runner.invoke('counts', ['--std', HERE/'verify.js', label], out/'verify.counts.json')
        c = runner.counts(r)
        if label == 'STORE_EPOCH':
            assert c['ic_fill'] and c['ic_hit'] >= 30 and c['ic_invalidate'], c
        elif label == 'KEYED_QUICKEN':
            assert c['ic_fill'] == 4 and c['ic_read'] >= 64 and c['ic_write'] >= 64 and c['ic_invalidate'], c
        else:
            assert c['ic_fallback'], c
        work = runner.HERE/'builds/work/release'
        exe = out/'roundtrip'
        objs = [work/'.obj'/f'{n}.o' for n in ('quickjs','dtoa','libregexp','libunicode','cutils')]
        cmd = ['gcc','-I',str(work),str(HERE/'roundtrip.c'),*map(str,objs),
               '-lm','-lpthread','-ldl','-o',str(exe)]
        for name, command in [('roundtrip_build',cmd),('roundtrip',[str(exe),label])]:
            p = subprocess.run(command, env=common.ENV, capture_output=True, text=True,timeout=90)
            common.save(out/f'{name}.json',dict(command=command, exit_code=p.returncode,
                       stdout=p.stdout,stderr=p.stderr))
            p.check_returncode()
        assert p.stdout.strip() == 'IC_ROUNDTRIP_PASS'
        if label == 'GLOBAL_SLOT':
            exe = out/'global_force'
            cmd = ['gcc','-O0','-fwrapv','-D_GNU_SOURCE','-DHAVE_CLOSEFROM',
                   '-DCONFIG_VERSION="'+(work/'VERSION').read_text().strip()+'"',
                   '-I',str(work),str(HERE/'global_force.c'),
                   *[str(o) for o in objs if o.name != 'quickjs.o'],
                   '-lm','-lpthread','-ldl','-o',str(exe)]
            for name, command in [('force_build',cmd),('force',[str(exe)])]:
                p = subprocess.run(command,env=common.ENV,capture_output=True,text=True,timeout=90)
                common.save(out/f'{name}.json',dict(command=command,exit_code=p.returncode,
                            stdout=p.stdout,stderr=p.stderr))
                p.check_returncode()
            assert p.stdout.strip() == 'GLOBAL_FORCED_SLOT_PASS slot=8'
        common.save(out/'gate.json',dict(status='PASS',serialization=True,rom=True))
        print('VALIDATION_PASS',label,{k:c[k] for k in FIELDS},flush=True)


def release():
    os.sched_setaffinity(0, {2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path) == digest
    cases = [(s,c) for s in runner.SUITES for c in common.CATALOG['cases'][s]]
    rows = defaultdict(list)
    schedule = []
    for i,(suite,case) in enumerate(cases):
        order = LABELS[i%3:]+LABELS[:i%3]
        for label in order:
            select(label)
            gate = json.loads((runner.HERE/'validation/gate.json').read_text())
            assert gate['status'] == 'PASS'
            row = runner.sample(suite,case,'release')
            rows[label].append(row)
            schedule.append((suite,case['case'],label))
    for label in LABELS:
        common.save(HERE/label/'release/samples.json',rows[label])
    common.save(HERE/'protocol.json',dict(CPU=2,LC_ALL='C',TZ='Asia/Shanghai',repeats=1,
                order=schedule,warmup_calls=0,first_Run_included=True))


def counts():
    for label in LABELS:
        select(label)
        runner.bench('counts')


def report():
    history = runner.PARENT/'analysis/comparison.csv'
    with history.open() as f:
        parents = {(r['suite'],r['case']):r for r in csv.DictReader(f)}
    history_raw = json.loads((runner.PARENT/'timing01/samples.json').read_text())
    hashes = {(r['suite'],r['case']):r['script_sha256'] for r in history_raw if r['label']=='SPARSE'}
    results = {}
    for label in LABELS:
        release = HERE/label/'release/samples.json'
        samples = json.loads(release.read_text())
        assert len({(r['suite'],r['case']) for r in samples}) == len(samples) == 43
        results[label] = {(r['suite'],r['case']):r for r in samples}
    totals = {}
    doc = ['# Ideas 4–6 与冻结 SPARSE 的对照', '',
           '三版分别以 SPARSE 为底座。每项每版一个 Release 进程，三个版本轮换先后。'
           'SPARSE 复用历史单轮，百分比为跨批次筛选。负数表示耗时下降，单位 ms/Run。', '']
    for suite in runner.SUITES:
        cases = common.CATALOG['cases'][suite]
        rows = []
        for case in cases:
            key = suite,case['case']
            old = parents[key]
            base_ms = float(old['SPARSE_ms'])
            r = dict(suite=suite,case=case['case'],name=case['name'],group=case['group'],N=case['N'],SPARSE=base_ms)
            for label in LABELS:
                o = results[label][key]
                assert o['N'] == int(old['N']) == r['N']
                assert o['script_sha256'] == hashes[key] and not o['stderr'] and o['exit_code'] == 0
                r[label] = o['ms']
                r[label+'_pct'] = 100*(o['ms']/base_ms-1)
            rows.append(r)
        common.csvout(HERE/f'{suite}.csv', rows)
        gm = {}
        for name in ['SPARSE',*LABELS]:
            groups = defaultdict(list)
            for r in rows:
                groups[r['group'] if suite=='octane' else r['case']].append(r[name])
            assert len(groups) == (14 if suite=='octane' else 26)
            gm[name] = runner.gm(runner.gm(v) for v in groups.values())
        totals[suite]=dict(GM=gm, change={n:100*(gm[n]/gm['SPARSE']-1) for n in LABELS})
        doc += [f'## {suite}', '',
               '| 项目 | SPARSE | STORE_EPOCH | KEYED_QUICKEN | GLOBAL_SLOT |','|---|---:|---:|---:|---:|']
        for r in rows+[dict(name='**整体 GM**', **gm, **{n+'_pct':totals[suite]['change'][n] for n in LABELS})]:
            doc.append(f'|{r["name"]}|{r["SPARSE"]:.4f}|'+
                       '|'.join(f'{r[n]:.4f} ({r[n+"_pct"]:+.2f}%)' for n in LABELS)+'|')
        doc.append('')
    doc += ['## 独立计数', '',
            '每项使用原 N 和 Run 区间。计数构建的时间与正式成绩分开。'
            '写入转换候选包括找到可复用 shape 后仍需扩容的情形。全局记录命中是版本相符，实际完成读写另列。', '']
    keys = {
        'STORE_EPOCH': ['ic_write','ic_candidate','ic_fill','ic_hit','ic_invalidate','ic_fallback'],
        'KEYED_QUICKEN': ['ic_fill','ic_invalidate','ic_read','ic_write','ic_fallback'],
        'GLOBAL_SLOT': ['ic_candidate','ic_fill','ic_hit','ic_read','ic_write','ic_fallback'],
    }
    names = {
        'STORE_EPOCH':['执行写点','转换候选','发布','转换命中','版本失配','普通路径'],
        'KEYED_QUICKEN':['改写','转终态','快速读','快速写','普通路径'],
        'GLOBAL_SLOT':['按名尝试','填槽','记录命中','直接读','直接写','普通路径'],
    }
    for label in LABELS:
        p = HERE/label/'counts/samples.json'
        if not p.exists():
            continue
        doc += [f'### {label}', '', '| 项目 | '+' | '.join(names[label])+' |',
                '|---|'+'---:|'*len(keys[label])]
        for r in json.loads(p.read_text()):
            doc.append('|'+r['name']+'|'+'|'.join(f'{r["counters"][k]:,}' for k in keys[label])+'|')
        doc.append('')
        if label == 'KEYED_QUICKEN':
            doc += ['| 项目 | TypedArray 读 handler 进入 | TypedArray 写 handler 进入 |',
                    '|---|---:|---:|']
            for r in json.loads(p.read_text()):
                record = json.loads(next(l.split(':',1)[1] for l in r['stderr'].splitlines()
                                         if l.startswith('WB_COUNTS:')))
                ops = record['opcodes']
                doc.append(f'|{r["name"]}|{ops.get("keyed_get_typed",0):,}|{ops.get("keyed_put_typed",0):,}|')
            doc += ['', 'handler 进入次数含该处理器内的回退，改写当次从原 opcode 进入的读取或写入不在这两列。', '']
    (HERE/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(HERE/'summary.json',dict(suites=totals,parent_source=str(history),
                                         parent_sha256=common.sha(history)))
    print(json.dumps(totals,ensure_ascii=False,indent=2))


if __name__=='__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('mode', choices=['validate','sanitize','release','counts','report'])
    a = ap.parse_args()
    if a.mode=='sanitize':
        validate('sanitize')
    else:
        {'validate':validate,'release':release,'counts':counts,'report':report}[a.mode]()
