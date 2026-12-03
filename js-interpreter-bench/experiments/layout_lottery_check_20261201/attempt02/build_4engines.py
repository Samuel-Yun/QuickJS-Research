#!/usr/bin/env python3
"""Build all 4 exact 64B cache-line phases (mod64 = 0, 16, 32, 48) for A, SPARSE, ORTHO_3_STORE, NEST_COMBINED."""
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tarfile

ATT1 = Path('js-interpreter-bench/experiments/layout_lottery_check_20261201/attempt01')
ATT2 = Path('js-interpreter-bench/experiments/layout_lottery_check_20261201/attempt02')
ATT2.mkdir(parents=True, exist_ok=True)

default_phases = {'A': 48, 'SPARSE': 16}
for eng in ['A', 'SPARSE']:
    for ph in [0, 16, 32, 48]:
        shutil.copy2(ATT1 / f'qjs_{eng}_m{ph:02d}', ATT2 / f'qjs_{eng}_m{ph:02d}')


def build_four_phases(name, prep_fn):
    work = ATT2 / f'work_{name}'
    if work.exists():
        shutil.rmtree(work)
    prep_fn(work)
    subprocess.run(['make', '-C', str(work), '-j8', '-o', 'repl.c', 'qjs'],
                   check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    orig = (work / 'quickjs.c').read_text()
    target = 'static JSValue JS_CallInternal(JSContext *caller_ctx,'
    assert target in orig, f'JS_CallInternal not found in {name}'
    found = {}
    for k in [None, 1, 16, 32, 48, 64]:
        if len(found) == 4:
            break
        if k is None:
            src = orig
        else:
            pad_fn = (
                f'static __attribute__((used, noinline)) void __qjs_layout_pad(void) '
                f'{{ __asm__ volatile(".rept {k}\\nnop\\n.endr"); }}\n'
            )
            src = orig.replace(target, pad_fn + target, 1)
        (work / 'quickjs.c').write_text(src)
        subprocess.run(['make', '-C', str(work), '-j8', '-o', 'repl.c', 'qjs'],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        qjs = work / 'qjs'
        nm = subprocess.check_output(['nm', '-S', str(qjs)], text=True)
        line = [ln for ln in nm.splitlines() if ln.endswith(' JS_CallInternal')][0]
        addr = int(line.split()[0], 16)
        phase = addr & 63
        if k is None:
            default_phases[name] = phase
        if phase not in found:
            dst = ATT2 / f'qjs_{name}_m{phase:02d}'
            shutil.copy2(qjs, dst)
            found[phase] = (k, line, str(dst))
            print(f'{name:14s} phase={phase:2d} (pad={str(k):4s}): {line}', flush=True)
    assert set(found.keys()) == {0, 16, 32, 48}, f'missing phases for {name}: {found.keys()}'
    shutil.rmtree(work)


def prep_ortho(work):
    src = Path('js-interpreter-bench/experiments/ic_ortho_20261201/attempt01/ORTHO_3_STORE/builds/work/release')
    shutil.copytree(src, work, ignore=shutil.ignore_patterns('.obj', 'qjs', 'qjsc', '*.o', '*.a'))


def prep_nest(work):
    work.mkdir(parents=True, exist_ok=True)
    tgz = Path('js-interpreter-bench/experiments/ic_round2_20261125/attempt01/03_nested_plan/source.tar.gz')
    with tarfile.open(tgz, 'r:gz') as tf:
        tf.extractall(work)
    items = list(work.iterdir())
    if len(items) == 1 and items[0].is_dir():
        sub = items[0]
        for x in sub.iterdir():
            shutil.move(str(x), str(work / x.name))
        sub.rmdir()


build_four_phases('ORTHO_3_STORE', prep_ortho)
build_four_phases('NEST_COMBINED', prep_nest)

(ATT2 / 'default_phases.json').write_text(json.dumps(default_phases, indent=2) + '\n')
print('Default phases:', default_phases, flush=True)

env = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C', QJS_NEST_MODE='combined')
for eng in ['ORTHO_3_STORE', 'NEST_COMBINED']:
    ph = default_phases[eng]
    b = ATT2 / f'qjs_{eng}_m{ph:02d}'
    out = subprocess.check_output(
        ['taskset', '-c', '2', str(b), 'js-interpreter-bench/on_demand_ctor_cache/tests/octane/RayTrace.js'],
        env=env, text=True,
    )
    m = re.search(r'(\{.*\})', out)
    j = json.loads(m.group(1))
    ms = j['elapsed_ms'] / j['N']
    print(f'Sanity RayTrace {eng:14s} (m{ph:02d}): {ms:.4f} ms/Run, correctness={j["correctness"]}', flush=True)
