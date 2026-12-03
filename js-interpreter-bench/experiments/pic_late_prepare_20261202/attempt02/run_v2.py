"""Check the mechanism, run the same-batch full suites, and retain raw counts."""
import argparse
from collections import defaultdict
import json
import os
import subprocess

from build_v2 import BASE, COUNTERS, HERE, LABELS, PREVIOUS, V2, common, pic
import run_pic as prev

runner = prev.runner
FOCUS = {
    V2: ('zlib','Mandreel','PdfJS','CodeLoad.Closure','CodeLoad.JQuery',
         'Typescript','access-nbody','access-binary-trees'),
    'PROTO_MRU': ('Richards','DeltaBlue','Gameboy','Typescript'),
    'OWN_MRU': ('Typescript','EarleyBoyer.Boyer','access-nbody'),
    'WRITE_MRU': ('Typescript','access-binary-trees','access-nbody'),
}
EXTRA = {
    V2: ('typed_native_get','typed_native_put'),
    'PROTO_MRU': ('proto_extra_hit',),
    'OWN_MRU': ('own_pic_hit','own_miss_streak_reset'),
    'WRITE_MRU': ('write_alt_hit','write_promote'),
}


def select(label):
    runner.HERE,runner.LABEL = HERE/label,label
    runner.FOCUS = FOCUS.get(label,())


def verify(mode):
    select(BASE)
    baseline = runner.engine('release')['binary']
    tests = [PREVIOUS/'smoke.js', HERE/'promotion.js', pic.PARENT/'semantics.js',
             prev.nest_run.OLD/'semantics.js', runner.TESTS/'property_reads.js',
             runner.TESTS/'safety.js']
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    for label in LABELS[1:]:
        select(label)
        out = HERE/label/'validation'
        for script in tests:
            name = script.parent.parent.name + '-' + script.stem if script.stem=='semantics' else script.stem
            ref = subprocess.run([baseline, '--std', str(script)], check=True, text=True,
                                 capture_output=True, env=common.ENV)
            row = runner.invoke(mode, ['--std', script], out/f'{name}.{mode}.json', env=env)
            assert row['stdout']==ref.stdout and not ref.stderr, (label,script,row)
            assert all(x.startswith('WB_COUNTS:') for x in row['stderr'].splitlines()), row
            if mode=='counts' and script in tests[:2]:
                c = runner.counts(row)
                if script==tests[0]:
                    keys = ('new_typed_get','new_typed_put','late_prepare')
                else:
                    keys = (*EXTRA[V2], *EXTRA[label])
                assert all(c[k] for k in keys), (label,script,{k:c[k] for k in COUNTERS.values()})
                common.save(out/f'{name}.counters.json', c)
        if mode!='counts':
            work = HERE/label/'builds/work'/mode
            obj = work/('.obj/asan/ubsan' if mode=='sanitize' else '.obj')
            flags = ['-fsanitize=address,undefined','-no-pie'] if mode=='sanitize' else []
            exe = out/'roundtrip'
            subprocess.run(['gcc',*flags,'-I',str(work),str(pic.PARENT/'roundtrip.c'),
                            *(str(obj/(n+'.o')) for n in ('quickjs','dtoa','libregexp','libunicode','cutils')),
                            '-lm','-lpthread','-ldl','-o',str(exe)],check=True)
            assert subprocess.check_output([str(exe)],env=env,text=True).strip()=='ORTHO_NEST_ROUNDTRIP_PASS'
        common.save(out/f'{mode}.gate.json', dict(status='PASS'))
        print('PASS',mode,label,flush=True)


def zlib_probe():
    os.sched_setaffinity(0,{2})
    label = 'TYPED_LAZY_v1'
    manifest = PREVIOUS/'TYPED_LAZY/builds/release.json'
    common.save(HERE/label/'builds/release.json', json.loads(manifest.read_text()))
    zlib = next(c for c in common.CATALOG['cases']['octane'] if c['name']=='zlib')
    for label in (label,BASE,V2):
        select(label)
        runner.sample('octane',zlib,'release')


def full():
    os.sched_setaffinity(0,{2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    for label in LABELS[1:]:
        assert json.loads((HERE/label/'validation/release.gate.json').read_text())['status']=='PASS'
    samples = defaultdict(list)
    order = [('octane','zlib.zlib','TYPED_LAZY_v1')] if (
        HERE/'TYPED_LAZY_v1/release/octane.zlib.zlib.json').exists() else []
    cases = [(suite,case) for suite in runner.SUITES for case in common.CATALOG['cases'][suite]]
    cases.sort(key=lambda pair: pair[1]['name']!='zlib')
    for i,(suite,case) in enumerate(cases):
        k = i % len(LABELS)
        for label in LABELS[k:]+LABELS[:k]:
            select(label)
            samples[label].append(runner.sample(suite,case,'release'))
            order.append((suite,case['case'],label))
    for label,rows in samples.items():
        common.save(HERE/label/'release/samples.json',rows)
    common.save(HERE/'protocol.json',dict(cpu=2,repeats=1,order=order,
                first_Run_included=True,TZ='Asia/Shanghai',LC_ALL='C'))
    prev.HERE,prev.LABELS = HERE,LABELS
    prev.report(samples)


def focused_counts():
    os.sched_setaffinity(0,{2})
    fields = ['typed_native_get','typed_native_put','new_typed_get','new_typed_put',
              'late_prepare','proto_extra_hit','own_pic_upgrade','own_pic_hit',
              'own_miss_streak_reset','write_alt_hit','write_promote','ic_write',
              'store_overwrite_hits','rdi_fallback','arg0_fuse_hit','loc0_fuse_hit']
    rows = []
    for label,names in FOCUS.items():
        select(label)
        samples = [runner.sample(s,c,'counts') for s in runner.SUITES
                   for c in common.CATALOG['cases'][s] if c['name'] in names]
        common.save(HERE/label/'counts/samples.json', samples)
        rows.extend(dict(version=label,case=r['name'],N=r['N'],
                    **{k:r['counters'][k] for k in fields}) for r in samples)
    common.csvout(HERE/'counts.csv', rows)


if __name__=='__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('commands',nargs='+',
        choices=('verify','verify-counts','verify-sanitize','zlib-probe','full','counts'))
    for action in cli.parse_args().commands:
        if action.startswith('verify'):
            verify(action.split('-',1)[1] if '-' in action else 'release')
        elif action=='full':
            full()
        elif action=='zlib-probe':
            zlib_probe()
        else:
            focused_counts()
