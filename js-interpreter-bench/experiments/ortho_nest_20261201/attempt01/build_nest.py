"""Build the tagged construction IC on both ORTHO parents."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
EXPS = HERE.parents[1]
ORTHO = EXPS/'ic_ortho_20261201/attempt01'
OLD = EXPS/'ic_round2_20261125/attempt01/03_nested_plan'
LAYOUT = EXPS/'layout_lottery_check_20261201/attempt02'
sys.path.insert(0, str(ORTHO))
import build_ortho as ortho

common, ideas, once = ortho.common, ortho.ideas, ortho.once
LABELS = ('SPARSE', 'ORTHO_3_STORE', 'ORTHO_INIT_NEST', 'ORTHO_STORE_NEST')
PARENT = {'ORTHO_INIT_NEST':'ORTHO_3_INIT', 'ORTHO_STORE_NEST':'ORTHO_3_STORE'}
PHASES = (0, 16, 32, 48)


def templates():
    manifest = json.loads((OLD/'NESTED.release.manifest.json').read_text())['sources']
    with tarfile.open(OLD/'source.tar.gz','r:gz') as archive:
        files = {}
        for name in ('numeric_runtime.inc','nested_runtime.inc'):
            raw = archive.extractfile(name).read()
            assert sha256(raw).hexdigest() == manifest[name]
            files[name] = raw.decode()
    numeric = files['numeric_runtime.inc']
    numeric = 'typedef struct NumericRecipe {FourRecipe fields;JSValue zero[3];} NumericRecipe;\n' + \
              ideas.block(numeric, 'static int np_slot(', 'static int np_resolve(')
    nested = files['nested_runtime.inc']
    nested = once(nested[:nested.index('static int nest_child_ready(')],
                 ideas.block(nested, 'struct NestedPlan {', 'static int nest_recipe('), '')
    return numeric + '\n' + nested


def edit(d, mode):
    diag = mode=='counts'
    q = d['quickjs.c']
    macro = ('WB_ADD(k)' if diag else '((void)0)')
    q = once(q, '#include "four_runtime.inc"', f'#define NEST_COUNT(k) {macro}\n#include "four_runtime.inc"')
    q = once(q, 'for(uint32_t fi=0;fi<b->four_count;fi++){FourSite*ss=&b->four_sites[fi];JS_MarkValue(rt,ss->negative,mark_func);FullPlan*fs=ss->plan;if(fs){JS_MarkValue(rt,fs->callee,mark_func);if(fs->final)mark_func(rt,&fs->final->header);}}',
             'for (uint32_t fi = 0; fi < b->four_count; fi++)\n'
             '                ctor_mark_site(rt, &b->four_sites[fi], mark_func);')
    q = once(q, 'for(uint32_t fi=0;fi<b->four_count;fi++){FourSite*ss=&b->four_sites[fi];JS_FreeValueRT(rt,ss->negative);FullPlan*fs=ss->plan;if(fs){JS_FreeValueRT(rt,fs->callee);js_free_shape_null(rt,fs->final);js_free_rt(rt,fs);}}',
             '''for (uint32_t fi = 0; fi < b->four_count; fi++) {
        FourSite *site = &b->four_sites[fi];
        JS_FreeValueRT(rt, site->negative);
        ctor_release_plan(rt, site->kind, site->plan);
    }''')
    old = ideas.block(q, '                int fast=four_ctor_try(', '                if(unlikely(JS_IsException(ret_val))){')
    new = '''                JSValue callee = call_argv[-2], target = call_argv[-1];
                int fast = 0;
                if (likely(s->kind == FOUR_FULL))
                    fast = plan_try(ctx, s->plan, callee, target, call_argv, &ret_val);
                else if (unlikely(s->kind >= FOUR_NUMERIC))
                    fast = ctor_ext_try(ctx, s, callee, target, call_argv, &ret_val);
                if (fast) {
                    NEST_COUNT(W_ORTHO_CTOR);
                } else if (ctor_negative(s, callee)) {
                    NEST_COUNT(W_NEST_NEGATIVE);
                    ret_val = JS_CallConstructorInternal(ctx, callee, target, call_argc, call_argv, 0);
                } else {
                    ret_val = four_ctor_slow_and_learn(ctx, s, callee, target, call_argv);
                }
'''
    d['quickjs.c'] = once(q,old,new)

    r = d['four_runtime.inc']
    r = once(r, 'struct FourSite {\n    FullPlan *plan;', '''enum { FOUR_NONE, FOUR_FULL, FOUR_NUMERIC, FOUR_NESTED };
struct FourSite {
    void *plan;''')
    r = once(r, '    uint16_t argc;\n#ifdef FOUR_DIAG', '    uint16_t argc;\n    uint8_t kind;\n#ifdef FOUR_DIAG')
    r = once(r, 'struct FullPlan {', '''#ifndef FOUR_DIAG
_Static_assert(sizeof(FourSite) == 32, "tagged constructor site");
#endif
static void ctor_publish(JSContext *ctx, FourSite *site, unsigned kind, void *plan);
struct FullPlan {''')
    r = once(r, '    FullPlan*s=slot->plan;', '    FullPlan*s=slot->kind==FOUR_FULL ? slot->plan : NULL;\n    BOOL install=!s;')
    r = once(r, '        slot->plan=s;FOLLOW(1);', '        FOLLOW(1);')
    r = once(r, '    JSValue negative=slot->negative;slot->negative=JS_UNDEFINED;', '''    if (install) {
        ctor_publish(ctx, slot, FOUR_FULL, s);
        FOUR_COUNT(s,fill);
        return;
    }
    JSValue negative=slot->negative;slot->negative=JS_UNDEFINED;''')
    r = once(r, '        FOUR_COUNT(s,fill);\n        return;', '        return;')
    r = once(r, '#include "sparse_runtime.inc"', '#include "ctor_recipes.inc"\n#include "ctor_extended.inc"')
    d['four_runtime.inc'] = r
    d['ctor_recipes.inc'] = templates()
    d['ctor_extended.inc'] = (HERE/'ctor_extended.inc').read_text()
    if 'store_transition_prepare.inc' in d:
        s = d['store_transition_prepare.inc']
        d['store_transition_prepare.inc'] = once(s,'    if (plan_recipe(b, &recipe)) return;',
            '''    NumericRecipe numeric;
    NestedRecipe nested;
    if (plan_recipe(b, &recipe) || np_recipe(b, &numeric) || nest_recipe(b, &nested))
        return;''')
    if diag:
        keys = {
            'W_NEST_NEGATIVE':'ctor_negative', 'W_NEST_SEED':'ctor_seed',
            'W_NEST_PUBLISH':'ctor_publish', 'W_NEST_TICKET_HIT':'ctor_ticket_probe',
            'W_NEST_TICKET_REFRESH':'ctor_ticket_refresh', 'W_NEST_NUMERIC':'numeric_fast',
            'W_NEST_PARENT':'nested_fast', 'W_NEST_CHILD':'nested_child_fast',
        }
        s = d['whitebox.inc']
        s = once(s, 'W_ORTHO_CTOR, W_COUNT', 'W_ORTHO_CTOR, '+', '.join(keys)+', W_COUNT')
        d['whitebox.inc'] = once(s, '"ctor_fast"\n', '"ctor_fast", '+', '.join(map(json.dumps,keys.values()))+'\n')


def sources(label,mode):
    parent = PARENT.get(label,label)
    _, base = ortho.sources(parent,mode)
    info = ORTHO/parent/'builds'/f'{mode}.json'
    if info.exists():
        hashes = {name:sha256(src.encode()).hexdigest() for name,src in base.items()}
        assert hashes == json.loads(info.read_text())['sources']
    d = base.copy()
    if label in PARENT:
        edit(d,mode)
    return base,d


def phase_of(binary):
    info = subprocess.check_output(['nm','-S',str(binary)],text=True).splitlines()
    line, = [l for l in info if l.endswith(' JS_CallInternal')]
    return int(line.split()[0],16)%64


def build_phases():
    dst = HERE/'phases'
    dst.mkdir(exist_ok=True)
    previous = json.loads((LAYOUT/'protocol.json').read_text())
    defaults = {k:v for k,v in previous['default_phase'].items() if k in LABELS}
    pads = {}
    for label in LABELS:
        release = HERE/label/'builds/work/release/qjs'
        default = phase_of(release)
        assert default in PHASES
        defaults[label] = default
        shutil.copy2(release,dst/f'qjs_{label}_m{default:02d}')
        if label not in PARENT:
            for phase in PHASES:
                if phase == default:
                    continue
                filename = f'qjs_{label}_m{phase:02d}'
                b = LAYOUT/filename
                assert common.sha(b) == previous['binaries'][f'{label}_m{phase:02d}']['sha256']
                assert phase_of(b)==phase
                shutil.copy2(b,dst/filename)
            continue
        work = HERE/label/'builds/work/phases'
        _, code = sources(label,'release')
        target = 'static JSValue JS_CallInternal(JSContext *caller_ctx,'
        base = code['quickjs.c']
        assert base.count(target)==1
        for name,src in code.items():
            p=work/name
            p.parent.mkdir(parents=True,exist_ok=True)
            p.write_text(src)
        found = {default:0}
        for n in (1,16,32,48,64,80,96):
            if len(found)==4:
                break
            pad = (f'static __attribute__((used,noinline)) void qjs_layout_pad(void) '
                   f'{{ __asm__ volatile(".rept {n}\\nnop\\n.endr"); }}\n')
            (work/'quickjs.c').write_text(once(base,target,pad+target))
            with (HERE/label/'builds'/f'phase_pad{n:02d}.log').open('w') as f:
                subprocess.run(['make','-j2','-o','repl.c','qjs'],cwd=work,
                               env=common.ENV,stdout=f,stderr=subprocess.STDOUT,check=True)
            phase = phase_of(work/'qjs')
            if phase not in found:
                shutil.copy2(work/'qjs',dst/f'qjs_{label}_m{phase:02d}')
                found[phase] = n
        assert set(found)==set(PHASES), (label,found)
        pads[label] = found
        print('PHASES',label,found,flush=True)
    common.save(dst/'manifest.json',dict(default_phase=defaults,padding=pads,binaries={
        f'{l}_m{p:02d}':common.sha(dst/f'qjs_{l}_m{p:02d}') for l in LABELS for p in PHASES}))


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modes',nargs='+',choices=['release','counts','sanitize','phases'])
    args=parser.parse_args()
    ideas.HERE,ideas.sources=HERE,sources
    for mode in args.modes:
        if mode=='phases':
            build_phases()
        else:
            for label in LABELS if mode=='release' else PARENT:
                ideas.build(label,mode)
