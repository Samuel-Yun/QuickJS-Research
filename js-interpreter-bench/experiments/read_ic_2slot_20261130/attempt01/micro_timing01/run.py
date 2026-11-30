"""Same scripts/inputs, fresh processes, uninstrumented timing and separate counts."""
import csv
import hashlib
import json
import math
import os
import statistics
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = EXP.parents[2]
LABELS = ['A', 'SPARSE', 'READ_IC_2SLOT']
ENV = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def save(p, value):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n')


def metadata(label, mode):
    base = ROOT/'experiments/read_fusion_whitebox_20261129/attempt01' if label == 'A' else EXP
    m = json.loads((base/'builds'/f'{label}.{mode}.json').read_text())
    assert sha(m['binary']) == m['binary_sha256']
    assert m['instrumented'] == (mode == 'counts')
    return m


def once(label, mode, n, output, build='release'):
    assert not output.exists(), output
    m = metadata(label, build)
    script = HERE/('read.counts.js' if build == 'counts' else 'read.js')
    env = dict(ENV)
    cmd = [m['binary'], str(script), mode, str(n)]
    r = subprocess.run(cmd, capture_output=True, text=True, env=env, timeout=180)
    row = dict(label=label, mode=mode, N=n, build=build, command=cmd,
               binary_sha256=m['binary_sha256'], script_sha256=sha(script),
               returncode=r.returncode, stdout=r.stdout, stderr=r.stderr)
    save(output, row)
    assert r.returncode == 0, row
    result = json.loads(next(l.split(':', 1)[1] for l in r.stdout.splitlines() if l.startswith('READ_MICRO_RESULT:')))
    assert result['N'] == n and result['mode'] == mode
    assert result['sum'] == n * (3 if mode == 'stable' else 4)
    row.update(result)
    if build == 'release':
        assert not r.stderr
    else:
        count = json.loads(next(l.split(':', 1)[1] for l in r.stderr.splitlines() if l.startswith('WB_COUNTS:')))
        row['counts'] = count
        c = count['counters']
        assert c['arg0_fuse_attempt'] == n
        assert c['rdi_enter'] + c['arg0_fuse_hit'] == n
        if mode == 'stable':
            assert c['arg0_fuse_hit'] == n and c['rdi_fallback'] == 0
        elif label == 'SPARSE':
            assert c['arg0_fuse_hit'] == 0 and c['rdi_fallback'] == c['rdi_own_update'] == n
        else:
            assert c['arg0_fuse_hit'] == c['secondary_hit'] == n // 2
            assert c['rdi_fallback'] == c['rdi_own_update'] == 0
    save(output, row)
    return row


def main():
    os.sched_setaffinity(0, {2})
    package = ROOT/'on_demand_ctor_cache'
    manifest = json.loads((package/'manifest.json').read_text())
    for name in ['original', 'modified']:
        for path, expected in manifest[name].items():
            assert sha(package/name/path) == expected
    # Existing build.py writes read_text() sources: CRLF becomes LF, as before.
    for label, group in [('A', 'original'), ('SPARSE', 'modified')]:
        normalized = {p: hashlib.sha256((package/group/p).read_text().encode()).hexdigest()
                      for p in manifest[group]}
        assert metadata(label, 'release')['sources'] == normalized
    assert metadata('A', 'release')['command'] == metadata('SPARSE', 'release')['command']
    pilot_path = HERE/'pilot.json'
    pilot = json.loads(pilot_path.read_text()) if pilot_path.exists() else once('A', 'stable', 5_000_000, pilot_path)
    n = math.ceil((3_200 / pilot['elapsed_ms'] * 5_000_000) / 1_000_000) * 1_000_000
    release = (HERE/'read.js').read_text()
    (HERE/'read.counts.js').write_text(release.replace('// COUNT_BEGIN', '__wb_begin();').replace('// COUNT_END', '__wb_end();'))
    save(HERE/'protocol.json', dict(CPU=2, TZ=ENV['TZ'], LC_ALL='C', N=n,
         repeats=1, warmup_reads=24, timer='native performance.now',
         setup_and_validation_excluded=True, same_script_for_all_versions=True,
         pilot_excluded=True, counting_N=100000,
         engines={label: metadata(label, 'release') for label in LABELS}))
    rows = []
    for rep in range(1):
        for mode_index, mode in enumerate(['stable', 'alternating']):
            k = (rep + mode_index) % 3
            order = LABELS[k:] + LABELS[:k]
            if rep % 2: order = order[::-1]
            for label in order:
                path = HERE/'raw'/f'{mode}.{rep+1}.{label}.json'
                row = json.loads(path.read_text()) if path.exists() else once(label, mode, n, path)
                row['rep'] = rep + 1
                rows.append(row)
                save(HERE/'samples.json', rows)
                print(mode, rep+1, label, round(row['elapsed_ms'], 3), flush=True)
    diagnoses = []
    for mode in ['stable', 'alternating']:
        for label in LABELS[1:]:
            path = HERE/'counts'/f'{mode}.{label}.json'
            row = json.loads(path.read_text()) if path.exists() else once(label, mode, 100000, path, 'counts')
            diagnoses.append(row)
    save(HERE/'diagnoses.json', diagnoses)
    fields = ['mode', 'rep', 'label', 'N', 'elapsed_ms', 'sum']
    with (HERE/'timings.csv').open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=fields); w.writeheader()
        w.writerows({k:r[k] for k in fields} for r in rows)
    summary = []
    for mode in ['stable', 'alternating']:
        medians = {label: statistics.median(r['elapsed_ms'] for r in rows if r['mode']==mode and r['label']==label) for label in LABELS}
        for label in LABELS:
            times = [r['elapsed_ms'] for r in rows if r['mode']==mode and r['label']==label]
            summary.append(dict(mode=mode, label=label, median_ms=medians[label],
                min_ms=min(times), max_ms=max(times), raw_ms=times,
                vs_A_percent=(medians[label]/medians['A']-1)*100,
                vs_SPARSE_percent=(medians[label]/medians['SPARSE']-1)*100))
    save(HERE/'summary.json', summary)


if __name__ == '__main__':
    main()
