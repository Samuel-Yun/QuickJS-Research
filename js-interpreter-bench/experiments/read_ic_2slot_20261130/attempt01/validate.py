"""Short same-site tests and regression checks, before the full screening run."""
from common import *


def check_counts(d):
    c = d['counters']
    assert d['total_dispatch'] == sum(d['opcodes'].values())
    for prefix in ['arg0', 'loc0']:
        assert c[prefix+'_fuse_attempt'] == c[prefix+'_fuse_hit'] + c[prefix+'_fuse_miss']
    assert c['rdi_enter'] == c['rdi_own_hit'] + c['secondary_hit'] + c['rdi_fallback']
    assert c['secondary_hit'] <= c['secondary_probe']
    assert c['rdi_own_update'] <= c['rdi_fallback']
    assert c['secondary_eviction'] <= c['secondary_transfer'] <= c['rdi_own_update']
    assert c['rdi2_enter'] == c['rdi2_own_hit'] + c['rdi2_proto_hit'] + c['rdi2_fallback']


def main():
    os.sched_setaffinity(0, {2})
    out = HERE/'validation01'
    out.mkdir(exist_ok=True)
    rows = []
    for name, sequence, expected in [
        ('stable', '[a]', 360),
        ('alternating', '[a,b]', 480),
        ('three_shapes', '[a,b,c]', 600),
        ('alternating_arg1', '[a,b]', 480),
    ]:
        decl = ('function readX(unused,o){return o.x;}' if name.endswith('arg1')
                else 'function readX(o){return o.x;}')
        call = 'readX(0,sequence[i%sequence.length])' if name.endswith('arg1') else 'readX(sequence[i%sequence.length])'
        body = '''(function(){
@DECL@
var a={x:3,a:0},b={pad:99,x:5},c={p:0,q:0,x:7};
var sequence=@SEQUENCE@;
for(var i=0;i<24;i++) @CALL@;
@BEGIN@
var sum=0;
for(var i=0;i<120;i++) sum+=@CALL@;
@END@
if(sum!==@EXPECTED@)throw Error('wrong sum '+sum);
print(sum);
})();
'''.replace('@DECL@', decl).replace('@CALL@', call).replace('@SEQUENCE@', sequence).replace('@EXPECTED@', str(expected))
        script = out/(name+'.counts.js')
        script.write_text(body.replace('@BEGIN@', '__wb_begin();').replace('@END@', '__wb_end();'))
        release = out/(name+'.js')
        release.write_text(body.replace('@BEGIN@', '').replace('@END@', ''))
        for label in LABELS:
            raw = capture(label, script, out/f'{name}.{label}.json', 'counts', snapshot=True)
            cc = [json.loads(l.split(':', 1)[1]) for l in raw['stderr'].splitlines() if l.startswith('WB_COUNTS:')]
            assert len(cc) == 1
            counts = cc[0]
            check_counts(counts)
            c = counts['counters']
            assert c['rdi_enter'] + c['arg0_fuse_hit'] + c['loc0_fuse_hit'] == 120
            if name == 'stable':
                assert c['arg0_fuse_hit'] == 120 and c['secondary_probe'] == 0
            elif label == 'READ_IC_2SLOT' and name.startswith('alternating'):
                assert c['secondary_hit'] == 60 and c['rdi_fallback'] == c['rdi_own_update'] == 0
                assert c['rdi_own_hit'] + c['arg0_fuse_hit'] == 60
            elif name == 'three_shapes':
                assert c['rdi_fallback'] == c['rdi_own_update'] == 120
                if label == 'READ_IC_2SLOT':
                    assert c['secondary_eviction'] == 120 and c['secondary_hit'] == 0
            if label == 'SPARSE' and name.startswith('alternating'):
                assert c['rdi_fallback'] == c['rdi_own_update'] == 120
            r = capture(label, release, out/f'{name}.{label}.release.json')
            assert r['stdout'] == raw['stdout']
            snapshots = [json.loads(l) for l in (out/f'{name}.{label}.snapshot.jsonl').read_text().splitlines()]
            read = next(s for s in snapshots if s['function'] == 'readX')
            assert any(o['name'] == 'get_field_rdi' for o in read['opcodes'])
            if not name.endswith('arg1'):
                assert any(o['name'] == 'v6_get_arg0' for o in read['opcodes'])
            rows.append(dict(test=name, label=label, reads=120, counts=counts,
                             bytecode=read, stdout=raw['stdout']))
            print('MICRO_PASS', name, label, c['secondary_hit'], c['rdi_fallback'], flush=True)

    for script in [TESTS/'property_reads.js', TESTS/'safety.js', HERE/'semantics.js']:
        outputs = []
        for label in LABELS:
            for mode in ['release', 'counts']:
                r = capture(label, script, out/f'{script.stem}.{label}.{mode}.json', mode)
                outputs.append(r['stdout'])
        assert len(set(outputs)) == 1, script
        print('SEMANTICS_PASS', script.name, flush=True)
    save(out/'micro_results.json', rows)
    lines = ['先预热 24 次，再统计同一个静态读取点的 120 次读取。A.x=3，B.x=5，C.x=7。', '',
             '|样例|版本|读取|融合命中/失配|handler 主槽命中|副槽探测/命中|普通查找|更新|淘汰副槽|',
             '|---|---|---:|---:|---:|---:|---:|---:|---:|']
    for row in rows:
        c = row['counts']['counters']
        lines.append(f'|{row["test"]}|{row["label"]}|120|'
                     f'{c["arg0_fuse_hit"]+c["loc0_fuse_hit"]} / {c["arg0_fuse_miss"]+c["loc0_fuse_miss"]}|'
                     f'{c["rdi_own_hit"]}|{c["secondary_probe"]} / {c["secondary_hit"]}|'
                     f'{c["rdi_fallback"]}|{c["rdi_own_update"]}|{c["secondary_eviction"]}|')
    (HERE/'micro_results.md').write_text('\n'.join(lines)+'\n')
    save(HERE/'validation_gate.json', dict(status='PASS', records=str(out/'micro_results.json')))


if __name__ == '__main__':
    main()
