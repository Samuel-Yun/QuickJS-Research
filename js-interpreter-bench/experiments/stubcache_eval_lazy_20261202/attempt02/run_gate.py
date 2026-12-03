"""Prove the L1 admission rule, then measure full default and layout matrices."""
import argparse
from collections import defaultdict
import csv
import json
import os
import statistics
import sys

sys.dont_write_bytecode = True
from build_gate import BASE, HERE, LABELS, PREVIOUS, SCOPED, STUB, common, sources
import run_stub as prior
import phase_gate as layout
import run_nest as nest

PHASES = layout.PHASES
OUT = HERE/'phases'
FOCUS = {
    'Richards', 'DeltaBlue', 'RayTrace', 'Typescript', 'access-nbody', 'PdfJS',
    'NavierStokes', 'bitops-bitwise-and', 'math-cordic', 'bitops-3bit-bits-in-byte',
}
FIELDS = ('stub_probe', 'stub_own_hit', 'stub_proto_hit', 'stub_missing_hit',
          'stub_hits_empty_site', 'stub_getfield2_hits', 'stub_collision', 'stub_stale',
          'rdi_fallback', 'rdi2_fallback', 'own_descriptor_queries', 'late_prepare',
          'typed_native_get', 'typed_native_put', 'new_typed_get', 'new_typed_put')


def gate_counts():
    os.sched_setaffinity(0,{2})
    old = {(row['version'],row['case']):row for row in csv.DictReader(
        (PREVIOUS/'counts.csv').open())}
    summary = []
    for label in LABELS[1:]:
        prior.select(label)
        saved = []
        for suite in prior.runner.SUITES:
            for case in common.CATALOG['cases'][suite]:
                if case['name'] not in FOCUS:
                    continue
                row = prior.runner.sample(suite,case,'counts')
                c = row['counters']
                if label == STUB:
                    hits = c['stub_own_hit'] + c['stub_proto_hit'] + c['stub_missing_hit']
                    assert c['stub_hits_empty_site']==0
                    assert hits <= c['stub_probe']
                legacy = old.get(('STUBCACHE_V8',row['name']))
                fusion = c['arg0_fuse_hit'] + c['loc0_fuse_hit']
                legacy_fusion = (int(legacy['arg0_fuse_hit'])+int(legacy['loc0_fuse_hit'])
                                 if legacy else '')
                summary.append(dict(version=label,case=row['name'],N=row['N'],
                    v6_fused=fusion,previous_stub_v6_fused=legacy_fusion,
                    **{k:c.get(k,0) for k in FIELDS}))
                saved.append(row)
        common.save(HERE/label/'counts/samples.json',saved)
    common.csvout(HERE/'counts.csv',summary)
    parent = {row['case']:row for row in summary if row['version']==SCOPED}
    for row in summary:
        if row['version']==STUB and row['case'] in ('Richards','DeltaBlue','RayTrace'):
            print('L1 GATE',row['case'],'empty',row['stub_hits_empty_site'],
                  'v6',row['previous_stub_v6_fused'],row['v6_fused'],
                  'parent',parent[row['case']]['v6_fused'],flush=True)


def build_phases():
    layout.HERE,layout.LABELS,layout.sources,layout.OUT = HERE,LABELS,sources,OUT
    layout.prepare()
    m = json.loads((OUT/'manifest.json').read_text())
    common.save(OUT/'manifest.json',dict(padding=m['pads'],default_phase=m['default'],binaries=m['sha']))


def phase_report(path, samples):
    times = {(r['suite'],r['case'],r['engine'],r['phase']):r['ms'] for r in samples}
    assert len(times)==len(samples)==43*len(LABELS)*len(PHASES)
    assert sum(r.get('from_default',False) for r in samples)==43*len(LABELS)
    doc = [
        '# 四相位完整基准', '',
        '每个相位每项每版一个新进程。默认全集按实际相位纳入一次。'
        '单位 ms/Run，负值更快。每项先取四相位中位数，再按原套件规则计算 GM。', '',
    ]
    totals = {}
    for suite in prior.runner.SUITES:
        by_key = {}
        rows = []
        groups = defaultdict(list)
        cases = common.CATALOG['cases'][suite]
        for case in cases:
            key = case['case']
            data = {label:[times[suite,key,label,phase] for phase in PHASES] for label in LABELS}
            med = {label:statistics.median(data[label]) for label in LABELS}
            groups[case['group']].append(key)
            by_key[key] = med
            phases = {f'{label}_m{phase:02d}':data[label][i]
                      for label in LABELS for i,phase in enumerate(PHASES)}
            rows.append(dict(case=key,name=case['name'],N=case['N'],**med,**phases,
                scoped_vs_base_pct=100*(med[SCOPED]/med[BASE]-1),
                stub_vs_scoped_pct=100*(med[STUB]/med[SCOPED]-1),
                scoped_faster_phases=sum(a<b for a,b in zip(data[SCOPED],data[BASE])),
                stub_faster_phases=sum(a<b for a,b in zip(data[STUB],data[SCOPED]))))
        assert len(groups)==(14 if suite=='octane' else 26)
        gm = prior.runner.gm
        median = {label:gm(gm(by_key[k][label] for k in group) for group in groups.values())
                  for label in LABELS}
        per = {f'm{p:02d}':{label:gm(gm(times[suite,k,label,p] for k in g) for g in groups.values())
                            for label in LABELS} for p in PHASES}
        totals[suite] = dict(median4=median,phases=per)
        common.csvout(path/f'{suite}.csv',rows)
        doc += [
            f'## {suite}', '',
            '| 相位 | ORTHO_INIT_NEST | TYPED_EVAL_LAZY | STUBCACHE_V8_v2 |',
            '|---|---:|---:|---:|',
        ]
        for name,result in [*per.items(),('逐项中位数 GM',median)]:
            a,b,c = (result[l] for l in LABELS)
            doc.append(f'| {name} | {a:.4f} | {b:.4f} ({100*(b/a-1):+.2f}%) | '
                       f'{c:.4f} ({100*(c/b-1):+.2f}%) |')
        doc += ['', '| 项目 | ORTHO_INIT_NEST | TYPED_EVAL_LAZY | STUBCACHE_V8_v2 |',
                '|---|---:|---:|---:|']
        for row in rows:
            doc.append(f'| {row["name"]} | {row[BASE]:.4f} | {row[SCOPED]:.4f} '
                       f'({row["scoped_vs_base_pct"]:+.2f}%) | {row[STUB]:.4f} '
                       f'({row["stub_vs_scoped_pct"]:+.2f}%) |')
        doc.append('')
    (path/'results.md').write_text('\n'.join(doc)+'\n')
    common.save(path/'summary.json',totals)
    print(json.dumps(totals,indent=2),flush=True)


def run_phases():
    nest.HERE,nest.LABELS,nest.phase_report = HERE,LABELS,phase_report
    nest.phases()


def verify_sanitized_candidate():
    prior.LABELS = (BASE,STUB)
    try:
        prior.verify('sanitize')
    finally:
        prior.LABELS = LABELS


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    actions = {'verify':lambda:prior.verify('release'),
               'verify-counts':lambda:prior.verify('counts'),
               'verify-sanitize':verify_sanitized_candidate,
               'counts':gate_counts,'default':prior.full,
               'build-phases':build_phases,'phases':run_phases}
    cli.add_argument('action',nargs='+',choices=actions)
    prior.HERE,prior.LABELS,prior.STUB = HERE,LABELS,STUB
    for action in cli.parse_args().action:
        actions[action]()
