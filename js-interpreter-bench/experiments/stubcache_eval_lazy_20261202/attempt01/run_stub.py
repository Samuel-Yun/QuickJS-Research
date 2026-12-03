"""Validate the two candidates and measure the unchanged suites."""
import argparse
import json
import os
import subprocess
import sys

sys.dont_write_bytecode = True
from build_stub import BASE, COUNTERS, HERE, LABELS, PREVIOUS, SCOPED, STUB, common, pic
import run_pic as prev

runner = prev.runner
FOCUS = {
    SCOPED: ('Richards','Splay','RayTrace','Typescript','Mandreel','zlib',
             'CodeLoad.Closure','CodeLoad.JQuery'),
    STUB: ('Richards','DeltaBlue','Splay','RayTrace','Typescript','PdfJS','Mandreel',
           'zlib','CodeLoad.Closure','CodeLoad.JQuery','access-nbody','string-tagcloud'),
}


def select(label):
    runner.HERE,runner.LABEL = HERE/label,label
    runner.FOCUS = FOCUS.get(label,())


def linked_fixture(label,mode,env):
    work = HERE/label/'builds/work'/mode
    out = HERE/label/'validation'
    obj = work/('.obj/asan/ubsan' if mode=='sanitize' else '.obj')
    flags = ['-fsanitize=address,undefined','-fno-omit-frame-pointer','-no-pie'] if mode=='sanitize' else []
    others = [str(obj/(n+'.o')) for n in ('dtoa','libregexp','libunicode','cutils')]
    roundtrip = ['gcc',*flags,'-I',str(work),str(pic.PARENT/'roundtrip.c'),
                 str(obj/'quickjs.o'),*others,'-lm','-lpthread','-ldl','-o',str(out/'roundtrip')]
    lifecycle = ['gcc','-O0','-g','-fwrapv','-D_GNU_SOURCE','-DHAVE_CLOSEFROM',
                 '-DCONFIG_VERSION="'+(work/'VERSION').read_text().strip()+'"',
                 *flags,'-I',str(work)]
    if label == STUB:
        lifecycle.append('-DTEST_STUBCACHE=1')
    lifecycle += [str(HERE/'lifecycle.c'),*others,'-lm','-lpthread','-ldl','-o',str(out/'lifecycle')]
    for name,command in (('roundtrip',roundtrip),('lifecycle',lifecycle)):
        proc = subprocess.run(command,env=env,capture_output=True,text=True)
        common.save(out/f'{name}.{mode}.build.json',dict(command=command,stderr=proc.stderr,
                    stdout=proc.stdout,exit_code=proc.returncode))
        assert proc.returncode == 0, proc.stderr
        proc = subprocess.run([str(out/name)],env=env,capture_output=True,text=True)
        common.save(out/f'{name}.{mode}.json',dict(stdout=proc.stdout,stderr=proc.stderr,
                    exit_code=proc.returncode))
        check = 'STUB_LIFECYCLE_PASS' if name=='lifecycle' else 'ORTHO_NEST_ROUNDTRIP_PASS'
        assert proc.returncode == 0 and check in proc.stdout and not proc.stderr, (name,proc)


def verify(mode):
    select(BASE)
    parent = runner.engine('release')['binary']
    tests = [HERE/'semantics.js',PREVIOUS/'promotion.js',PREVIOUS.parent/'attempt01/smoke.js',
             runner.TESTS/'property_reads.js',runner.TESTS/'safety.js']
    env = dict(common.ENV,ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for label in LABELS[1:]:
        select(label)
        out = HERE/label/'validation'
        for script in tests:
            ref = subprocess.run([parent,'--std',str(script)],env=env,capture_output=True,text=True,check=True)
            row = runner.invoke(mode,['--std',script],out/f'{script.stem}.{mode}.json',env=env)
            assert row['stdout']==ref.stdout and not ref.stderr,(label,script,row)
            assert all(x.startswith('WB_COUNTS:') for x in row['stderr'].splitlines()),row
            if mode == 'counts' and script == tests[0] and label == STUB:
                counts = runner.counts(row)
                assert all(counts[k] for k in ('stub_own_hit','stub_proto_hit','stub_missing_hit')),counts
                common.save(out/'mechanism.json',{k:counts[k] for k in COUNTERS.values()})
        if mode != 'counts':
            linked_fixture(label,mode,env)
        common.save(out/f'{mode}.gate.json',dict(status='PASS'))
        if mode == 'release':
            common.save(out/'gate.json',dict(status='PASS'))
        print('PASS',mode,label,flush=True)


def full():
    prev.HERE,prev.LABELS,prev.select = HERE,LABELS,select
    prev.timed()


def counts():
    os.sched_setaffinity(0,{2})
    fields = ('late_prepare','typed_native_get','typed_native_put','new_typed_get',
              'new_typed_put','rdi_fallback','rdi2_fallback','own_descriptor_queries',
              'arg0_fuse_hit','loc0_fuse_hit',*COUNTERS.values())
    rows = []
    for label,names in FOCUS.items():
        select(label)
        records = [runner.sample(s,c,'counts') for s in runner.SUITES for c in common.CATALOG['cases'][s]
                   if c['name'] in names]
        common.save(HERE/label/'counts/samples.json',records)
        for record in records:
            c = record['counters']
            if label == STUB:
                hits = c['stub_own_hit'] + c['stub_proto_hit'] + c['stub_missing_hit']
                assert hits <= c['stub_probe']
                assert c['stub_hits_empty_site'] <= hits and c['stub_getfield2_hits'] <= hits
                assert c['stub_normal_search'] + hits <= c['rdi_fallback'] + c['rdi2_fallback']
            rows.append(dict(version=label,case=record['name'],N=record['N'],
                        **{k:c.get(k,0) for k in fields}))
    common.csvout(HERE/'counts.csv', rows)


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('commands',nargs='+',choices=('verify','verify-counts','verify-sanitize','full','counts'))
    for action in p.parse_args().commands:
        if action.startswith('verify'):
            verify(action.split('-',1)[1] if '-' in action else 'release')
        elif action=='full':
            full()
        else:
            counts()
