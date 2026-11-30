import sys
sys.dont_write_bytecode = True
import csv, difflib, hashlib, importlib.util, json, os, subprocess, time
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PACKAGE = ROOT / 'on_demand_ctor_cache'
TESTS = PACKAGE / 'tests'
ENV = dict(os.environ, TZ='Asia/Shanghai', LANG='C', LC_ALL='C')
LABELS = ['SPARSE', 'SPARSE_NO_FUSE', 'SELECTIVE_FUSE']
MICRO_LABELS = ['A', *LABELS]
CATALOG = json.loads((TESTS / 'benchmarks.json').read_text())
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p, data):
    Path(p).parent.mkdir(parents=True, exist_ok=True)
    Path(p).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n')
def csvout(p, rows):
    rows = list(rows)
    if not rows: return
    with Path(p).open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
def once(s, a, b):
    assert s.count(a) == 1, (a[:100], s.count(a))
    return s.replace(a, b)
def base(label):
    key = 'original' if label == 'A' else 'modified'
    manifest = json.loads((PACKAGE/'manifest.json').read_text())[key]
    d = {}
    for n, h in manifest.items():
        p = PACKAGE/key/n
        assert sha(p) == h, (key, n)
        d[n] = p.read_text()
    return d
def binary(label, mode='release'):
    m = json.loads((HERE/'builds'/f'{label}.{mode}.json').read_text())
    assert sha(m['binary']) == m['binary_sha256']
    return m['binary']
def capture(label, script, out, mode='release', snapshot=False, support=False, args=()):
    out = Path(out); assert not out.exists(), out
    out.parent.mkdir(parents=True, exist_ok=True)
    env = dict(ENV)
    if snapshot:
        env.update(QJS_INSPECT_FILE=str(script), QJS_INSPECT_OUTPUT=str(out.with_suffix('.snapshot.jsonl')))
    cmd = [binary(label, mode)]
    if support: cmd += ['--std', '-I', str(TESTS/'support/zlib_read.js')]
    cmd += [str(script), *map(str,args)]
    start = time.monotonic()
    r = subprocess.run(cmd, capture_output=True, text=True, env=env, timeout=3600)
    row = dict(label=label, mode=mode, command=cmd, binary_sha256=sha(cmd[0]),
               script_sha256=sha(script), exit_code=r.returncode, stdout=r.stdout,
               stderr=r.stderr, wall_ms=(time.monotonic()-start)*1000)
    save(out, row)
    assert not r.returncode, (out, r.returncode, r.stderr[-3000:])
    if mode == 'release': assert not r.stderr, (out, r.stderr)
    return row
spec = importlib.util.spec_from_file_location('validator', TESTS/'run.py')
validator = importlib.util.module_from_spec(spec); spec.loader.exec_module(validator)
def bench(label, suite, c, out, mode='release', rep=1):
    assert sha(TESTS/c['path']) == c['sha256']
    ref = json.loads((ROOT/'experiments/native_confirmation_20261108/attempt02/protocol.json').read_text())['scripts'][suite][c['case']]['measure']
    assert ref['N'] == c['N'] and ref['sha256'] == c['sha256']
    out = Path(out); out.mkdir(parents=True, exist_ok=True)
    script = TESTS/c['path']
    if mode == 'counts':
        script = HERE/'diagnostic_scripts'/c['path']
        if not script.exists():
            s = (TESTS/c['path']).read_text()
            if suite == 'octane':
                s = once(s, '  var started=now();', '  var started=now();\n  __wb_begin();')
                s = once(s, '  var stopped=now();', '  __wb_end();\n  var stopped=now();')
            else:
                s = once(s, '    __tebStarted = benchNow();', '    __tebStarted = benchNow();\n    __wb_begin();')
                s = once(s, '    __tebStopped = benchNow();', '    __wb_end();\n    __tebStopped = benchNow();')
            script.parent.mkdir(parents=True, exist_ok=True); script.write_text(s)
    r = capture(label, script, out/f'{suite}.{c["case"]}.{label}.{rep}.json', mode, support=c['case']=='zlib.zlib')
    prefix = 'OCTANE_IC_RESULT:' if suite == 'octane' else 'TEB_RESULT:'
    payloads = [json.loads(x[len(prefix):]) for x in r['stdout'].splitlines() if x.startswith(prefix)]
    assert len(payloads) == 1
    r.update(suite=suite, case=c['case'], name=c['name'], group=c['group'], N=c['N'],
             rep=rep, ms=validator.validate(payloads[0], suite, c), original_sha256=c['sha256'])
    if mode == 'counts':
        lines = [json.loads(x.split(':',1)[1]) for x in r['stderr'].splitlines() if x.startswith('WB_COUNTS:')]
        assert len(lines) == 1
        r['counts'] = lines[0]
        prof=[json.loads(x.split(':',1)[1])for x in r['stderr'].splitlines()if x.startswith('SF_PROFILE:')]
        if label!='A':assert len(prof)==1
        r['profile']=prof[0]if prof else None
    return r
