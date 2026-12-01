"""Validate and run one process per case for each combination."""
import argparse
from collections import defaultdict
import json
import os
import subprocess

from build_ortho import ALIGNED, ALIGN_FLAGS, HERE, LABELS, REFINE, common
import run_refine as ref_run

runner = ref_run.runner
FOCUS = {
    'SPARSE': {'DeltaBlue', 'Splay', 'access-binary-trees'},
    'ORTHO_3': {'Richards', 'DeltaBlue', 'EarleyBoyer.Boyer', 'Splay', 'NavierStokes', 'Mandreel',
                'Gameboy', 'zlib', 'access-binary-trees', 'bitops-nsieve-bits'},
    'ORTHO_3_INIT': {'access-binary-trees', 'EarleyBoyer.Boyer'},
    'ORTHO_3_STORE': {'RayTrace', 'Richards', 'DeltaBlue', 'access-nbody', 'access-binary-trees'},
}
COUNTERS = {
    'ref_side': '副槽命中', 'proto_read_hits': '原型票据读命中', 'ref_ticket': '构造票据命中', 'ctor_fast': '构造计划命中',
    'ref_hit': 'TypedArray 读', 'ref_write': 'TypedArray 写', 'typed_deopt': '按类型退回',
    'ic_write': '写 IC 入口', 'ic_hit': '新增直写', 'store_own_fill': '覆写学习',
    'store_overwrite_hits': '覆写直达',
}


def select(label):
    runner.HERE, runner.LABEL = HERE/label, label
    runner.FOCUS = FOCUS.get(label, set())


def validate(mode):
    select('SPARSE')
    baseline = runner.engine('release')['binary']
    probes = [(HERE/'semantics.js', []), (REFINE/'typed_sites.js', []),
              (REFINE/'proto_methods.js', []), (ref_run.EPOCH/'semantics.js', []),
              (runner.TESTS/'property_reads.js', []), (runner.TESTS/'safety.js', [])]
    init_tests = HERE.parents[1]/'ctor_initial_shape_20261122/attempt01/init_semantics.js'
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    labels = LABELS[1:]+ALIGNED if mode=='release' else LABELS[1:]
    for label in labels:
        select(label)
        out = runner.HERE/'validation'
        suite = probes + ([(init_tests, [])] if 'INIT' in label or 'STORE' in label else [])
        if 'STORE' in label:
            suite += [(REFINE/'verify.js', ['STORE_PTR']), (ref_run.OLD/'verify.js', ['STORE_EPOCH'])]
        for i, (script, args) in enumerate(suite):
            row = runner.invoke(mode, ['--std', script, *args], out/f'{mode}.{i}.json', env=env)
            assert all(l.startswith('WB_COUNTS:') for l in row['stderr'].splitlines()), row['stderr']
            ref = subprocess.run([baseline, '--std', str(script), *args], text=True,
                                 env=common.ENV, capture_output=True, check=True)
            assert row['stdout'] == ref.stdout, (label, script, row, ref.stdout)
            if mode=='counts' and i==0:
                c = runner.counts(row)
                assert c['ref_side'] and c['proto_read_hits'] and c['typed_deopt']==1,c
                if 'STORE' in label:
                    assert c['store_own_fill'] and c['store_overwrite_hits'],c
                print('MECHANISM', label, {k:c[k] for k in COUNTERS}, flush=True)
        if mode=='release' and label not in ALIGNED:
            work = runner.HERE/'builds/work/release'
            objects = [work/'.obj'/f'{n}.o' for n in ('quickjs','dtoa','libregexp','libunicode','cutils')]
            exe = out/'roundtrip'
            subprocess.run(['gcc', '-I', str(work), str(ref_run.OLD/'roundtrip.c'), *map(str,objects),
                            '-lm', '-lpthread', '-ldl', '-o', str(exe)], check=True)
            for scenario in ('STORE_EPOCH', 'KEYED_QUICKEN'):
                assert subprocess.check_output([str(exe), scenario],text=True).strip()=='IC_ROUNDTRIP_PASS'
        common.save(out/f'{mode}.gate.json', dict(status='PASS'))
        if mode=='release':
            common.save(out/'gate.json', dict(status='PASS'))
        print('PASS', mode, label, flush=True)
    if mode=='release':
        common.save(HERE/'SPARSE/validation/gate.json', dict(status='PASS', source='manifest'))


def timing(labels, folder):
    os.sched_setaffinity(0,{2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    series = defaultdict(list)
    order = []
    for si,suite in enumerate(runner.SUITES):
        for i,case in enumerate(common.CATALOG['cases'][suite]):
            k=(i+si)%len(labels)
            for label in labels[k:]+labels[:k]:
                select(label)
                assert json.loads((runner.HERE/'validation/gate.json').read_text())['status']=='PASS'
                series[label].append(runner.sample(suite,case,'release'))
                order.append((suite,case['case'],label))
    for label,rows in series.items():
        common.save(HERE/label/'release/samples.json',rows)
    common.save(folder/'protocol.json',dict(cpu=2, repeats=1, first_Run_included=True, order=order,
                 TZ='Asia/Shanghai', LC_ALL='C', compiler_extra=ALIGN_FLAGS if labels==ALIGNED else ''))


def report(labels, folder):
    data = {label:{(r['suite'],r['case']):r for r in json.loads(
                (HERE/label/'release/samples.json').read_text())} for label in labels}
    assert all(len(d)==43 for d in data.values())
    baseline = labels[0]
    tables, overview = {}, {}
    for suite in runner.SUITES:
        rows=[]
        for case in common.CATALOG['cases'][suite]:
            key=suite,case['case']
            reference=data[baseline][key]
            row={k:reference[k] for k in ('suite','case','name','group','N')}
            for label in labels:
                current=data[label][key]
                assert current['script_sha256']==reference['script_sha256'] and current['N']==row['N']
                row[label]=current['ms']
                if label!=baseline:
                    row[label+'_pct']=100*(row[label]/reference['ms']-1)
                    if label=='ORTHO_3_INIT':
                        row[label+'_increment_pct']=100*(row[label]/row['ORTHO_3']-1)
                    if label=='ORTHO_3_STORE':
                        row[label+'_increment_pct']=100*(row[label]/row['ORTHO_3_INIT']-1)
            rows.append(row)
        common.csvout(folder/(suite+'.csv'),rows)
        gm={}
        for label in labels:
            groups=defaultdict(list)
            for row in rows:
                groups[row['group'] if suite=='octane' else row['case']].append(row[label])
            gm[label]=runner.gm(runner.gm(values) for values in groups.values())
        overview[suite]=gm
        tables[suite]=rows

    doc=['# QuickJS IC 组合计时', '',
         '每项每版一个新进程，CPU 2，版本顺序轮换，首次 Run 计入。单位为 ms/Run，负数更快。', '']
    if labels==ALIGNED:
        doc += [f'独立对齐批次使用 `{ALIGN_FLAGS}`。结果与本批对齐的 SPARSE 比较。', '']
    doc += ['| 版本 | Octane GM | SunSpider GM |','|---|---:|---:|']
    def cell(ms, ref):
        return f'{ms:.4f} ({100*(ms/ref-1):+.2f}%)'
    for label in labels:
        entries=[f'{g[label]:.4f}' if label==baseline else cell(g[label],g[baseline]) for g in overview.values()]
        doc.append('|'+label+'|'+'|'.join(entries)+'|')
    if labels == LABELS:
        doc += ['', '| 增量比较 | Octane GM 变化 | SunSpider GM 变化 |', '|---|---:|---:|']
        for label, parent in zip(labels[2:], labels[1:]):
            entries=[f'{100*(g[label]/g[parent]-1):+.2f}%' for g in overview.values()]
            doc.append(f'|{label} / {parent}|'+'|'.join(entries)+'|')
    for suite,rows in tables.items():
        doc += ['', f'## {suite}', '', '| 项目 | '+' | '.join(labels)+' |', '|---|'+'---:|'*len(labels)]
        for row in rows+[dict(name='**GM**',**overview[suite])]:
            doc.append(f'|{row["name"]}|{row[baseline]:.4f}|'+
                       '|'.join(cell(row[l],row[baseline]) for l in labels[1:])+'|')
    for label in labels:
        file=HERE/label/'counts/samples.json'
        if not file.exists(): continue
        doc += ['', f'## {label} 独立计数', '',
                '| 项目 | '+' | '.join(COUNTERS.values())+' |','|---|'+'---:|'*len(COUNTERS)]
        for row in json.loads(file.read_text()):
            doc.append(f'|{row["name"]}|'+'|'.join(f'{row["counters"][k]:,}' for k in COUNTERS)+'|')
    (folder/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(folder/'summary.json',overview)
    print(json.dumps(overview,indent=2),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['validate','validate-counts','sanitize','main','aligned','counts','report'])
    mode=parser.parse_args().mode
    if mode=='validate':
        validate('release')
    elif mode=='validate-counts':
        validate('counts')
    elif mode=='sanitize':
        validate('sanitize')
    elif mode in ('main','aligned','report'):
        for labels, folder in [(LABELS,HERE),(ALIGNED,HERE/'aligned')]:
            if mode=='report' or (mode=='aligned')==(labels==ALIGNED):
                if mode!='report': timing(labels,folder)
                report(labels,folder)
    else:
        for label in LABELS:
            select(label)
            runner.bench('counts')
