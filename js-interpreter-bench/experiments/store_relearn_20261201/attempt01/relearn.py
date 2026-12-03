"""Build and measure overwrite relearning against the original ORTHO_3_STORE."""
import argparse
from collections import defaultdict
import json
import os
from pathlib import Path
import subprocess
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PARENT = HERE.parents[1]/'ic_ortho_20261201/attempt01'
sys.path.insert(0, str(PARENT))
import build_ortho as ortho
import run_ortho as harness

ideas, common, once = ortho.ideas, ortho.common, ortho.once
runner = harness.runner
PARENT_LABEL = 'ORTHO_3_STORE'
LABELS = (PARENT_LABEL, 'STORE_RELEARN')


def sources(label, mode):
    _, parent = ortho.sources(PARENT_LABEL, mode)
    if mode in ('release', 'counts'):
        manifest = json.loads((PARENT/PARENT_LABEL/'builds'/f'{mode}.json').read_text())
        from hashlib import sha256
        assert {n: sha256(s.encode()).hexdigest() for n, s in parent.items()} == manifest['sources']
    d = parent.copy()
    if label != PARENT_LABEL:
        q = d['quickjs.c']
        q = once(q, 'if (!site->to && p->class_id == JS_CLASS_OBJECT &&',
                    'JSShape *old_to = NULL;\n                            if (!site->from && p->class_id == JS_CLASS_OBJECT &&')
        q = once(q, '                                site->to = js_dup_shape(p->shape);',
                    '                                old_to = site->to;\n                                site->to = js_dup_shape(p->shape);')
        old = '''                            set_value(ctx, &pr->u.value, sp[-1]);
                            JS_FreeValue(ctx, obj); sp -= 2; BREAK;'''
        new = '''                            set_value(ctx, &pr->u.value, sp[-1]);
                            /* Publish the real write before releasing the old shape:
                               a native finalizer may reenter and invalidate pr. */
                            js_free_shape_null(ctx->rt, old_to);
                            JS_FreeValue(ctx, obj); sp -= 2; BREAK;'''
        d['quickjs.c'] = once(q, old, new)
    return parent, d


def select(label):
    runner.HERE, runner.LABEL = HERE/label, label
    runner.FOCUS = {'access-nbody', 'Richards', 'RayTrace', 'DeltaBlue'}


def validate(mode):
    select(PARENT_LABEL)
    parent = runner.engine('release')['binary']
    env = dict(common.ENV, ASAN_OPTIONS='detect_leaks=0:halt_on_error=1',
               UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1')
    examples = [(HERE/'relearn.js', [kind]) for kind in ('phases', 'protect_transition')]
    examples += [(PARENT/'semantics.js', []),
                 (harness.REFINE/'verify.js', ['STORE_PTR']),
                 (harness.ref_run.OLD/'verify.js', ['STORE_EPOCH']),
                 (runner.TESTS/'property_reads.js', []), (runner.TESTS/'safety.js', [])]
    labels = LABELS if mode=='counts' else LABELS[1:]
    for label in labels:
        select(label)
        dst = runner.HERE/'validation'
        for script,args in examples:
            key = args[0] if script.name in ('relearn.js','verify.js') else script.stem
            got = runner.invoke(mode, ['--std', script, *args], dst/f'{key}.{mode}.json', env=env)
            ref = subprocess.run([parent, '--std', str(script), *args], text=True,
                                 env=common.ENV, capture_output=True, check=True)
            assert got['stdout'] == ref.stdout and not ref.stderr
            assert all(l.startswith('WB_COUNTS:') for l in got['stderr'].splitlines()), got['stderr']
            if mode=='counts' and script.name=='relearn.js':
                c = runner.counts(got)
                hits = c['store_overwrite_hits']
                if key=='phases':
                    assert hits == (49 if label==PARENT_LABEL else 16*49), c
                    assert c['store_own_fill'] == (1 if label==PARENT_LABEL else 16), c
                else:
                    assert c['ic_hit'] and not c['store_own_fill'], c
                print('MECHANISM',label,key, hits,c['store_own_fill'],c['ic_hit'], flush=True)
        if mode=='release':
            work = runner.HERE/'builds/work/release'
            objects = [work/'.obj'/f'{n}.o' for n in ('quickjs','dtoa','libregexp','libunicode','cutils')]
            exe = dst/'roundtrip'
            subprocess.run(['gcc','-I',str(work),str(harness.ref_run.OLD/'roundtrip.c'),*map(str,objects),
                            '-lm','-lpthread','-ldl','-o',str(exe)], check=True)
            assert subprocess.check_output([str(exe),'STORE_EPOCH'], text=True).strip()=='IC_ROUNDTRIP_PASS'
        common.save(dst/f'{mode}.gate.json',dict(status='PASS'))
        if mode=='release':
            common.save(dst/'gate.json',dict(status='PASS'))
        print('PASS', mode,label,flush=True)
    if mode=='release':
        common.save(HERE/PARENT_LABEL/'validation/gate.json',dict(status='PASS',source='parent manifest'))


def timing():
    os.sched_setaffinity(0,{2})
    for path,digest in common.CATALOG['support'].items():
        assert common.sha(runner.TESTS/path)==digest
    cases = [(suite,case) for suite in runner.SUITES for case in common.CATALOG['cases'][suite]]
    cases.sort(key=lambda item: item[1]['name']!='access-nbody')
    series = defaultdict(list)
    order = []
    for i,(suite,case) in enumerate(cases):
        for label in LABELS[::1 if i%2==0 else -1]:
            select(label)
            assert json.loads((runner.HERE/'validation/gate.json').read_text())['status']=='PASS'
            series[label].append(runner.sample(suite,case,'release'))
            order.append([suite,case['case'],label])
    for label,rows in series.items():
        common.save(HERE/label/'release/samples.json',rows)
    common.save(HERE/'protocol.json',dict(cpu=2,repeats=1,first_Run_included=True,
                                           order=order,TZ='Asia/Shanghai',LC_ALL='C'))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('actions', nargs='+', choices=['release','counts','sanitize','validate',
                                                        'validate-counts','validate-sanitize','time','diagnose','report'])
    args = parser.parse_args()
    ideas.HERE, ideas.sources = HERE, sources
    harness.HERE = HERE
    for action in args.actions:
        if action in ('release','counts','sanitize'):
            for label in LABELS if action!='sanitize' else LABELS[1:]:
                ideas.build(label,action)
        elif action.startswith('validate'):
            validate(action.split('-',1)[1] if '-' in action else 'release')
        elif action=='time':
            timing()
        elif action=='diagnose':
            for label in LABELS:
                select(label)
                runner.bench('counts')
        else:
            harness.report(LABELS,HERE)


if __name__=='__main__':
    main()
