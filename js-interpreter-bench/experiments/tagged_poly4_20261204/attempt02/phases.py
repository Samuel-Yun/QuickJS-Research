"""Compare layout phases on the named affected and guardrail workloads."""
import json
import os
import statistics
import subprocess
from concurrent.futures import ThreadPoolExecutor

from bench import HERE, LABELS, build, cases, common, external_sample, runner

PHASES = (0, 16, 32, 48)
TARGETS = {
    'octane': {'Richards', 'DeltaBlue', 'RayTrace', 'Splay', 'Typescript'},
    'sunspider': {'3d-raytrace', 'access-nbody'},
    'awfy': {'Richards', 'DeltaBlue'},
    'wtb': {'acorn-wtb'},
}
OUT = HERE / 'phases'


def phase_of(binary):
    symbols = subprocess.check_output(['nm', '-S', str(binary)], text=True)
    line, = (s for s in symbols.splitlines() if s.endswith(' JS_CallInternal'))
    return int(line.split()[0], 16) % 64


def compile_pad(stamp, padding):
    target = 'static JSValue JS_CallInternal(JSContext *caller_ctx,'
    asm = (f'static __attribute__((used,noinline)) void qjs_layout_pad(void) '
           f'{{ __asm__ volatile(".rept {padding}\\nnop\\n.endr"); }}\n')
    parent = HERE / LABELS[1] / 'builds/work/release'
    work = HERE / LABELS[1] / 'builds/work' / f'pad{padding}'
    for name, digest in stamp['sources'].items():
        file = work / name
        file.parent.mkdir(parents=True, exist_ok=True)
        data = (parent / name).read_bytes()
        assert build.digest(parent / name) == digest
        if name == 'quickjs.c':
            src = data.decode()
            assert src.count(target) == 1
            data = src.replace(target, asm + target).encode()
        if not file.is_file() or file.read_bytes() != data:
            file.write_bytes(data)
    with (OUT / f'pad{padding}.log').open('w') as log:
        subprocess.run(['make', '-j2', '-o', 'repl.c', 'qjs'], cwd=work,
                       env=common.ENV, stdout=log, stderr=subprocess.STDOUT, check=True)
    return work / 'qjs'


def prepare():
    OUT.mkdir(exist_ok=True)
    ref, candidate = LABELS
    stamps = {label: json.loads((HERE / label / 'builds/release.json').read_text()) for label in LABELS}
    historical = HERE.parents[1] / 'single_vs_2slot_v3_20261203/attempt01'
    frozen = json.loads((build.FROZEN/'manifest.json').read_text())
    default = {label: phase_of(stamp['binary']) for label, stamp in stamps.items()}
    manifest = {}

    def record(label, phase, binary, padding):
        assert phase_of(binary) == phase
        folder = OUT / f'm{phase:02d}' / label / 'builds'
        row = dict(binary=str(binary), binary_sha256=build.digest(binary), padding=padding,
                   phase=phase, compiler=stamps[label]['compiler'])
        build.save(folder / 'release.json', row)
        manifest[label, phase] = row

    for phase in PHASES:
        frozen_entry = frozen['benchmarks']['phase_builds'][ref][f'm{phase:02d}']
        if phase == default[ref]:
            binary = stamps[ref]['binary']
        else:
            binary = historical / f'qjs_SINGLE16_v3_m{phase:02d}'
            assert build.digest(binary) == frozen_entry['binary_sha256']
        record(ref, phase, binary, frozen_entry['padding_nops'])
    record(candidate, default[candidate], stamps[candidate]['binary'], None)
    for paddings in ((1, 16, 32, 48), (64, 80, 96)):
        have = {p for label, p in manifest if label == candidate}
        if have == set(PHASES):
            break
        with ThreadPoolExecutor(max_workers=len(paddings)) as pool:
            for padding, binary in zip(paddings, pool.map(lambda n: compile_pad(stamps[candidate], n), paddings)):
                phase = phase_of(binary)
                if phase not in have:
                    record(candidate, phase, binary, padding)
                    have.add(phase)
    assert set(manifest) == {(label, p) for label in LABELS for p in PHASES}, manifest.keys()
    build.save(OUT / 'manifest.json', dict(default=default, builds=list(manifest.values())))


def measure():
    os.sched_setaffinity(0, {2})
    default = json.loads((OUT/'manifest.json').read_text())['default']
    original = json.loads((HERE/'samples.json').read_text())
    recorded = {(r['suite'], r['case'], r['label']): r for r in original}
    raw = []
    results = []
    ref, candidate = LABELS
    for i, (suite, case, arg) in enumerate(cases()):
        target = arg['name'] if suite in runner.SUITES else case
        if target not in TARGETS[suite]:
            continue
        rotations = [*PHASES[i % 4:], *PHASES[:i % 4]]
        lookup = {}
        for phase in rotations:
            for label in LABELS if (i + phase // 16) % 2 == 0 else reversed(LABELS):
                runner.HERE = OUT / f'm{phase:02d}' / label
                runner.LABEL = label
                if default[label] == phase:
                    row = recorded[suite, case, label]
                    assert row['binary_sha256'] == runner.engine('release')['binary_sha256']
                elif suite in runner.SUITES:
                    row = runner.sample(suite, arg, 'release')
                else:
                    row = external_sample(label, suite, case, arg)
                raw.append(dict(row, phase=phase, reused_default=default[label] == phase))
                lookup[label, phase] = row['ms']
        ratios = {f'm{p:02d}': 100*(lookup[candidate,p]/lookup[ref,p]-1) for p in PHASES}
        row = dict(suite=suite, case=target, median_pair_pct=statistics.median(ratios.values()),
                   faster_phases=sum(v < 0 for v in ratios.values()), **ratios)
        results.append(row)
        print('PHASE', row, flush=True)
    assert len(results) == sum(map(len, TARGETS.values()))
    common.csvout(OUT/'comparison.csv', results)
    build.save(OUT/'samples.json', raw)


if __name__ == '__main__':
    import sys
    for arg in sys.argv[1:]:
        {'build': prepare, 'measure': measure}[arg]()
