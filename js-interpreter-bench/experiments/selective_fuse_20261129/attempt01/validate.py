from common import *
def records(raw):
    return [json.loads(l.split(':',1)[1]) for l in raw['stderr'].splitlines() if l.startswith('WB_COUNTS:')]
def check_counts(d, label):
    c=d['counters'];o=d['opcodes']
    assert d['total_dispatch']==sum(o.values())
    for prefix in ['arg0','loc0']:
        assert c[prefix+'_fuse_attempt']==c[prefix+'_fuse_hit']+c[prefix+'_fuse_miss']
    assert c['rdi_enter']==c['rdi_own_hit']+c['rdi_fallback']
    assert c['rdi2_enter']==c['rdi2_own_hit']+c['rdi2_proto_hit']+c['rdi2_fallback']
    assert c['rdi_own_update']<=c['rdi_fallback']
    assert c['rdi2_own_update']+c['rdi2_proto_update']<=c['rdi2_fallback']
    assert c['arg0_pair']<=o.get('get_arg0',0)
    assert c['loc0_pair']<=o.get('get_loc0',0)
    assert c['arg0_pair']+c['loc0_pair']<=o.get('get_field',0)+c['rdi_enter']
    assert c['arg0_eligible_pair']<=c['arg0_pair'] and c['loc0_eligible_pair']<=c['loc0_pair']
    if label!='A':
        assert o.get('get_field_rdi',0)==c['rdi_enter']
        assert o.get('get_field2_rdi',0)==c['rdi2_enter']
        assert o.get('v6_get_arg0',0)==c['arg0_fuse_attempt']
        assert o.get('v6_get_loc0',0)==c['loc0_fuse_attempt']
    if label=='SPARSE_NO_FUSE':assert c['arg0_fuse_attempt']==c['loc0_fuse_attempt']==0
def main():
    os.sched_setaffinity(0,{2});i=1
    while (HERE/f'validation{i:02d}').exists():i+=1
    out=HERE/f'validation{i:02d}';out.mkdir()
    tests={
      'stable_arg':('function readX(o){return o.x;}', 'readX(a)', 300),
      'stable_loc':('function readX(o){var q=o;var bias=0;return q.x+bias;}', 'readX(a)', 300),
      'alternate':('function readX(o){return o.x;}', 'readX(i&1?a:b)', 400),
      'branch_entry':('function readX(a,b,f){return (f?b:a).x;}', 'readX(a,b,i&1)', 400),
      'method':('function readX(o){return o.m();}', 'readX(a)', 400),
      'prototype_method':('function readX(o){return o.m();}', 'readX(c)', 400),
    }
    allrows=[]
    for name,(decl,expr,expected)in tests.items():
        # Setup fills IC state. Counters are reset, caches deliberately are not.
        script=out/(name+'.js')
        script.write_text('(function(){\n'+decl+'\nvar p={m:function(){return this.x+1;}};var a={x:3,a:0,m:p.m},b={x:5,b:0};var c=Object.create(p);c.x=3;\n'
            +'for(var i=0;i<20;i++)'+expr+';\n'
            +'__wb_begin();\nvar sum=0;for(var i=0;i<100;i++)sum+='+expr+';\n__wb_end();\n'
            +'print(sum);\n})();\n')
        for label in MICRO_LABELS:
            r=capture(label,script,out/f'{name}.{label}.json','counts',snapshot=True)
            assert int(r['stdout'].strip())==expected,(name,label,r['stdout'])
            cc=records(r);assert len(cc)==1;d=cc[0];check_counts(d,label)
            if label=='SPARSE_NO_FUSE'and name in ['stable_arg','stable_loc']:assert d['counters']['rdi_own_hit']==100
            if label=='SPARSE'and name=='stable_arg':assert d['counters']['arg0_fuse_hit']==100
            if label=='SPARSE'and name=='stable_loc':assert d['counters']['loc0_fuse_hit']==100
            if label=='SPARSE'and name=='alternate':assert d['counters']['arg0_fuse_miss']>=99
            if name=='branch_entry':
                if label=='A':assert d['counters']['arg0_pair']==50
                if label=='SPARSE':assert d['counters']['arg0_fuse_attempt']==50 and d['counters']['rdi_enter']>=50
            if label!='A'and name=='method':assert d['counters']['rdi2_own_hit']==100
            if label!='A'and name=='prototype_method':assert d['counters']['rdi2_proto_hit']==100
            allrows.append(dict(test=name,label=label,counts=d));print('COUNTER_CHECK',name,label,flush=True)
    for script in [TESTS/'property_reads.js',TESTS/'safety.js']:
        ref=None
        for label in MICRO_LABELS:
            r=capture(label,script,out/f'{script.stem}.{label}.release.json')
            if ref is None:ref=r['stdout']
            assert ref==r['stdout']
            rc=capture(label,script,out/f'{script.stem}.{label}.counts.json','counts')
            assert ref==rc['stdout']
    # Snapshot helper from the existing tool: read actual post-execution buffers.
    spec=importlib.util.spec_from_file_location('bc',PACKAGE/'tools/bytecode.py');bc=importlib.util.module_from_spec(spec);spec.loader.exec_module(bc)
    for label in MICRO_LABELS:
        r=capture(label,HERE/'demo.js',out/f'demo.{label}.json','counts',snapshot=True)
        snaps=[json.loads(l)for l in (out/f'demo.{label}.snapshot.jsonl').read_text().splitlines()]
        selected=[b for b in snaps if b['function']in ['ownRead','localRead','branchRead']]
        assert len(selected)==3
        text=bc.disassemble(selected);(out/f'{label}.bytecode.txt').write_text(text)
        own=next(b for b in selected if b['function']=='ownRead');loc=next(b for b in selected if b['function']=='localRead')
        for b,op in [(own,'v6_get_arg0'),(loc,'v6_get_loc0')]:
            if label in ['SPARSE','SELECTIVE_FUSE']:assert any(x['name']==op for x in b['opcodes'])
            else:assert not any(x['name'].startswith('v6_')for x in b['opcodes'])
            if label!='A':assert any(x['name']=='get_field_rdi'for x in b['opcodes'])and b['read_sites'][0]['shape']
    save(out/'counts.json',allrows)
    save(out/'gate.json',dict(status='PASS',counts_partition_checked=True,branch_direct_entry_checked=True,
         NO_FUSE_read_IC_hit_confirmed=True,Setup_IC_state_preserved=True))
    save(HERE/'validation_gate.json',dict(status='PASS',directory=str(out)))
    print('VALIDATION_PASS',flush=True)
if __name__=='__main__':main()
