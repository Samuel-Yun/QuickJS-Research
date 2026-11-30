"""One process per Release version. Separate short diagnostic processes."""
import csv
import importlib.util
import json
import os
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('previous', HERE.parent/'micro_timing01/run.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
save, sha, metadata = previous.save, previous.sha, previous.metadata


def once(label, n, mode):
    out = HERE/'raw'/f'{label}.{mode}.json'
    if out.exists():
        r = json.loads(out.read_text())
        assert r['N'] == n and r['returncode'] == 0
        return r
    engine = metadata(label, mode)
    script = HERE/('read.js' if mode == 'release' else 'read.counts.js')
    command = [engine['binary'], str(script), str(n)]
    result = subprocess.run(command, capture_output=True, text=True, env=previous.ENV, timeout=120)
    r = dict(label=label, mode=mode, N=n, command=command,
             binary_sha256=engine['binary_sha256'], script_sha256=sha(script),
             returncode=result.returncode, stdout=result.stdout, stderr=result.stderr)
    save(out, r)
    assert result.returncode == 0, r
    payload = json.loads(next(s.split(':', 1)[1] for s in result.stdout.splitlines() if s.startswith('READ_MICRO_RESULT:')))
    assert payload['N'] == n and payload['sum'] == n * 5
    r.update(payload)
    if mode == 'release':
        assert not result.stderr
    else:
        d = json.loads(next(s.split(':', 1)[1] for s in result.stderr.splitlines() if s.startswith('WB_COUNTS:')))
        c = d['counters']
        assert c['arg0_fuse_attempt'] == c['arg0_fuse_miss'] == n
        assert c['arg0_fuse_hit'] == c['rdi_own_hit'] == c['secondary_hit'] == 0
        assert c['rdi_fallback'] == c['rdi_own_update'] == n
        if label == 'READ_IC_2SLOT':
            assert c['secondary_probe'] == c['secondary_eviction'] == n
        r['counts'] = d
    save(out, r)
    print(label, mode, round(r['elapsed_ms'], 3), flush=True)
    return r


def main():
    os.sched_setaffinity(0, {2})
    n = json.loads((HERE.parent/'micro_timing01/protocol.json').read_text())['N']
    source = (HERE/'read.js').read_text()
    (HERE/'read.counts.js').write_text(source.replace('// COUNT_BEGIN', '__wb_begin();').replace('// COUNT_END', '__wb_end();'))
    order = ['READ_IC_2SLOT', 'A', 'SPARSE']
    save(HERE/'protocol.json', dict(N=n, diagnostic_N=99999, repeats=1, CPU=2,
         warmup_reads=24, clock='native performance.now', locale='C', timezone='Asia/Shanghai',
         order=order, setup_and_validation_excluded=True,
         note='ABC uses modulo 3, preceding AB used bitwise and 1; compare versions within each input.'))
    times = [once(label, n, 'release') for label in order]
    counts = [once(label, 99999, 'counts') for label in ['SPARSE', 'READ_IC_2SLOT']]
    by_label = {r['label']: r['elapsed_ms'] for r in times}
    rows = [dict(label=label, ms=by_label[label],
                 vs_A_percent=(by_label[label]/by_label['A']-1)*100,
                 vs_SPARSE_percent=(by_label[label]/by_label['SPARSE']-1)*100)
            for label in ['A','SPARSE','READ_IC_2SLOT']]
    save(HERE/'summary.json', rows)
    with (HERE/'timings.csv').open('w', newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
    text = ['# A/B/C 循环：单轮微测', '',
            f'每版一个新进程，读取 {n:,} 次。CPU 2，Release 无计数，预热 24 次不计时。',
            'A={x:3,a:0}；B={pad:99,x:5}；C={pad:99,other:88,x:7}。三种槽号为 0/1/2；同一 readX(o){return o.x;} 位点循环读取。',
            '用 sequence[i % 3] 选择对象。计时包含选择对象、函数调用、读取、累加与循环。结果校验全部通过。', '',
            '|版本|ms|相对 A|相对 SPARSE|', '|---|---:|---:|---:|']
    for r in rows:
        text.append(f'|{r["label"]}|{r["ms"]:.3f}|{r["vs_A_percent"]:+.2f}%|{r["vs_SPARSE_percent"]:+.2f}%|')
    text += ['', '## 独立计数（每版 99,999 次读取）', '',
             '|版本|融合命中|副槽探测|副槽命中|普通查找|更新|副槽淘汰|', '|---|---:|---:|---:|---:|---:|---:|']
    for r in counts:
        c=r['counts']['counters']
        text.append('|'+r['label']+'|'+'|'.join(str(c[k]) for k in ['arg0_fuse_hit','secondary_probe','secondary_hit','rdi_fallback','rdi_own_update','secondary_eviction'])+'|')
    text += ['', 'ABC 严格循环超过两槽容量，每次访问前都刚好淘汰了本次需要的布局。因此副槽零命中，双槽仍然反复查找和更新。',
             '本组用 %3，上一组 AB 用 &1，两组绝对时间不应直接用来量化缓存额外成本。', '',
             '复现（已存在的原始记录会复用，不重复测）：', '```bash',
             'python3 js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/micro_abc_once01/run.py', '```']
    (HERE/'results.md').write_text('\n'.join(text)+'\n')
    print('\n'.join(text))


if __name__ == '__main__':
    main()
