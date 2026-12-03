"""Verify the outlined handlers and compare three engines at four layouts."""
import argparse
import csv
import json
import os
import re
import subprocess
import sys

sys.dont_write_bytecode = True
from build_outline import BASE, HERE, LABELS, OUTLINED, PREVIOUS, SCOPED, common, sources
import run_gate as gate

prior = gate.prior
FOCUS = {
    'NavierStokes','Mandreel','zlib','Gameboy','PdfJS',
    'CodeLoad.Closure','CodeLoad.JQuery','access-nbody','access-binary-trees',
    '3d-cube','3d-raytrace','math-partial-sums','crypto-aes','bitops-bits-in-byte',
}
FIELDS = ('new_typed_get','new_typed_put','typed_native_get','typed_native_put',
          'late_prepare','rdi_fallback','rdi2_fallback')


def assembly():
    report = ['# JS_CallInternal Release 反汇编','',
              '| 版本 | 固定栈保留 | 指令数 | 跳转指令数 |',
              '|---|---:|---:|---:|']
    records = []
    for label in LABELS:
        m = json.loads((HERE/label/'builds/release.json').read_text())
        assert common.sha(m['binary'])==m['binary_sha256']
        cmd = ['objdump','-d','--no-show-raw-insn','--disassemble=JS_CallInternal',m['binary']]
        text = subprocess.check_output(cmd,text=True,env=common.ENV)
        insns = [l for l in text.splitlines() if re.match(r'\s*[0-9a-f]+:\s+\S',l)]
        frame, = [int(m[1],16) for l in insns[:60] if (m:=re.search(r'\bsub\s+\$0x([0-9a-f]+),%rsp\s*$',l))]
        jumps = sum(bool(re.search(r':\s+j\w+\s',l)) for l in insns)
        calls = [insns[max(i-4,0):i+7] for i,l in enumerate(insns)
                 if re.search(r'\bcall\s+.*<(?:js_(?:get|put)_array_el_slow|typed_(?:get|put)_extra)',l)]
        records.append(dict(version=label,frame=frame,instructions=len(insns),jumps=jumps,
                            command=cmd,prologue=insns[:24],calls=calls))
        print('ASM',label,hex(frame),len(insns),jumps,flush=True)
        report.append(f'| {label} | 0x{frame:x} | {len(insns)} | {jumps} |')
    for row in records:
        report.extend(['',f'## {row["version"]}','','```asm',*row['prologue'],'```'])
        for call in row['calls']:
            report.extend(['','```asm',*call,'```'])
    common.save(HERE/'assembly.json',records)
    (HERE/'assembly.md').write_text('\n'.join(report)+'\n')


def counts():
    os.sched_setaffinity(0,{2})
    rows = []
    for label in LABELS[1:]:
        prior.select(label)
        samples = []
        for suite in prior.runner.SUITES:
            for case in common.CATALOG['cases'][suite]:
                if case['name'] in FOCUS:
                    r = prior.runner.sample(suite,case,'counts')
                    samples.append(r)
                    rows.append(dict(version=label,case=r['name'],N=r['N'],
                                     **{k:r['counters'][k] for k in FIELDS}))
        common.save(HERE/label/'counts/samples.json',samples)
    common.csvout(HERE/'counts.csv',rows)
    previous = {r['case']:r for r in rows if r['version']==SCOPED}
    for r in rows:
        if r['version']==OUTLINED:
            assert all(r[k]==previous[r['case']][k] for k in FIELDS if k.startswith(('new_typed','typed_native','late_prepare'))),r


def phase_report(path,samples):
    gate.phase_report(path,samples)
    doc = path/'results.md'
    text = doc.read_text().replace(
        '| ORTHO_INIT_NEST | TYPED_EVAL_LAZY | STUBCACHE_V8_v2 |',
        f'| {BASE} | {SCOPED} | {OUTLINED} |')
    doc.write_text(text)
    rename = dict(scoped_vs_base_pct='v3_vs_base_pct',
                  stub_vs_scoped_pct='v4_vs_v3_pct',
                  scoped_faster_phases='v3_faster_phases_vs_base',
                  stub_faster_phases='v4_faster_phases_vs_v3')
    for suite in prior.runner.SUITES:
        file = path/f'{suite}.csv'
        with file.open() as f:
            rows = [{rename.get(k,k):v for k,v in r.items()} for r in csv.DictReader(f)]
        common.csvout(file,rows)
    with (path/'sunspider.csv').open() as f:
        rows = list(csv.DictReader(f))
    nbody = next(r for r in rows if r['name']=='access-nbody')
    sensitivity = {}
    for version in LABELS[1:]:
        remaining = [float(r[version])/float(r[BASE]) for r in rows if r['name']!='access-nbody']
        ratio = float(nbody[version])/float(nbody[BASE])
        sensitivity[version] = dict(nbody_pct=100*(ratio-1),
                                    nbody_gm_pct=100*(ratio**(1/26)-1),
                                    remaining_25_pct=100*(prior.runner.gm(remaining)-1))
    common.save(path/'sunspider_sensitivity.json',sensitivity)


def phases():
    gate.nest.HERE,gate.nest.LABELS,gate.nest.phase_report = HERE,LABELS,phase_report
    gate.nest.phases()


def verify_sanitized_candidate():
    prior.LABELS = (BASE,OUTLINED)
    try:
        prior.verify('sanitize')
    finally:
        prior.LABELS = LABELS


if __name__=='__main__':
    gate.HERE,gate.LABELS,gate.SCOPED,gate.STUB = HERE,LABELS,SCOPED,OUTLINED
    gate.sources,gate.OUT = sources,HERE/'phases'
    prior.HERE,prior.LABELS,prior.STUB = HERE,LABELS,None
    cli = argparse.ArgumentParser(description=__doc__)
    ops = {'assembly':assembly,'verify':lambda:prior.verify('release'),
           'verify-counts':lambda:prior.verify('counts'),
           'verify-sanitize':verify_sanitized_candidate,'counts':counts,
           'default':prior.full,'build-phases':gate.build_phases,'phases':phases}
    cli.add_argument('action',nargs='+',choices=ops)
    for action in cli.parse_args().action:
        ops[action]()
