"""Verify the sampling mechanism, inspect ABI effects, and run full timing."""
import argparse
import csv
import json
import os
import re
import subprocess
import sys

sys.dont_write_bytecode = True
from build_v3 import BASE, HERE, LABELS, OLD, PREVIOUS, SCOPED, STUB, common, sources
import run_gate as gate

prior = gate.prior
FIELDS = (*gate.FIELDS, 'stub_sample_bypass')


def assembly():
    records = []
    for folder,label in [(HERE,BASE), *((PREVIOUS, OLD[l]) for l in LABELS[1:]),
                         *((HERE,l) for l in LABELS[1:])]:
        manifest = json.loads((folder/label/'builds/release.json').read_text())
        assert common.sha(manifest['binary'])==manifest['binary_sha256']
        cmd = ['objdump','-d','--no-show-raw-insn','--disassemble=JS_CallInternal',manifest['binary']]
        listing = subprocess.check_output(cmd,text=True,env=common.ENV)
        instructions = [line for line in listing.splitlines()
                        if re.match(r'\s*[0-9a-f]+:\s+\S',line)]
        frame, = [int(m[1],16) for line in instructions[:60]
                  if (m:=re.search(r'\bsub\s+\$0x([0-9a-f]+),%rsp\s*$',line))]
        excerpts = []
        for i,line in enumerate(instructions):
            if re.search(r'\bcall\s+.*<(typed_get_extra|stub_cache_probe)',line):
                excerpts.append(instructions[max(0,i-4):i+7])
        records.append(dict(version=label,command=cmd,frame=frame,instructions=len(instructions),
                            prologue=instructions[:22],calls=excerpts))
        print('FRAME',label,hex(frame),len(instructions),flush=True)
    common.save(HERE/'assembly.json',records)
    doc = ['# JS_CallInternal 的 Release 反汇编','',
           '栈帧字段是函数序言的固定栈保留大小，不计逐个 push 或运行时动态分配。','',
           '| 版本 | 固定栈保留 | 反汇编指令数 |','|---|---:|---:|']
    for row in records:
        doc.append(f'| {row["version"]} | 0x{row["frame"]:x} | {row["instructions"]} |')
    for row in records:
        doc.extend(['',f'## {row["version"]}','','```asm',*row['prologue'],'```'])
        for call in row['calls']:
            doc.extend(['','```asm',*call,'```'])
    (HERE/'assembly.md').write_text('\n'.join(doc)+'\n')


def counts():
    os.sched_setaffinity(0,{2})
    history = {(r['version'],r['case']):r for r in csv.DictReader((PREVIOUS/'counts.csv').open())}
    results = []
    for label in LABELS[1:]:
        prior.select(label)
        records = []
        for suite in prior.runner.SUITES:
            for case in common.CATALOG['cases'][suite]:
                if case['name'] not in gate.FOCUS:
                    continue
                row = prior.runner.sample(suite,case,'counts')
                c = row['counters']
                if label==STUB:
                    hit = c['stub_own_hit']+c['stub_proto_hit']+c['stub_missing_hit']
                    probe,bypass = c['stub_probe'],c['stub_sample_bypass']
                    assert abs(32*bypass-probe)<32 and hit+bypass<=probe
                    assert c['stub_hits_empty_site']==0
                h = history[OLD[label],row['name']]
                results.append(dict(version=label,case=row['name'],N=row['N'],
                    v6_fused=c['arg0_fuse_hit']+c['loc0_fuse_hit'],
                    previous_v6_fused=int(h['v6_fused']),previous_stub_probe=int(h['stub_probe']),
                    **{k:c.get(k,0) for k in FIELDS}))
                records.append(row)
        common.save(HERE/label/'counts/samples.json',records)
    common.csvout(HERE/'counts.csv',results)
    for row in results:
        if row['version']==STUB and row['case'] in ('access-nbody','Richards','DeltaBlue','Typescript'):
            print('SAMPLING',row['case'],'probe',row['previous_stub_probe'],row['stub_probe'],
                  'bypass',row['stub_sample_bypass'],'v6',row['previous_v6_fused'],row['v6_fused'],
                  flush=True)


def phases():
    def report_with_v3_names(path,samples):
        gate.phase_report(path,samples)
        doc = path/'results.md'
        text = doc.read_text().replace(
            '| ORTHO_INIT_NEST | TYPED_EVAL_LAZY | STUBCACHE_V8_v2 |',
            f'| {BASE} | {SCOPED} | {STUB} |')
        doc.write_text(text)
    gate.nest.HERE,gate.nest.LABELS,gate.nest.phase_report = HERE,LABELS,report_with_v3_names
    gate.nest.phases()


if __name__=='__main__':
    gate.HERE,gate.LABELS,gate.SCOPED,gate.STUB = HERE,LABELS,SCOPED,STUB
    gate.sources,gate.OUT = sources,HERE/'phases'
    prior.HERE,prior.LABELS,prior.STUB = HERE,LABELS,STUB
    cli = argparse.ArgumentParser(description=__doc__)
    ops = {'assembly':assembly,'verify':lambda:prior.verify('release'),
           'verify-counts':lambda:prior.verify('counts'),
           'verify-sanitize':lambda:prior.verify('sanitize'),'counts':counts,
           'default':prior.full,'build-phases':gate.build_phases,'phases':phases}
    cli.add_argument('action',nargs='+',choices=ops)
    for action in cli.parse_args().action:
        ops[action]()
