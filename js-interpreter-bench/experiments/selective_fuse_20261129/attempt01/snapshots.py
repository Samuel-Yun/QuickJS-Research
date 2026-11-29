from common import *
def main():
    spec=importlib.util.spec_from_file_location('bc',PACKAGE/'tools/bytecode.py');bc=importlib.util.module_from_spec(spec);spec.loader.exec_module(bc)
    out=HERE/'bytecode';out.mkdir(exist_ok=True);rows=json.loads((HERE/'micro_selected01/counts.json').read_text())
    summaries=[]
    for label in LABELS:
        chosen=[]
        for case,name in [('stable','stableLoop'),('alternating','alternatingLoop'),('phased','phasedLoop')]:
            p=HERE/'micro_selected01/raw'/f'{case}.{label}.counts.0.snapshot.jsonl'
            snap=[json.loads(s)for s in p.read_text().splitlines()];b=next(b for b in snap if b['function']==name);chosen.append(b)
            op=next(o for o in b['opcodes']if o['name']=='get_field_rdi');prev=next(o for o in b['opcodes']if o['pc']==op['pc']-1)
            should_fuse=label=='SPARSE'or(label=='SELECTIVE_FUSE'and case!='alternating')
            assert prev['name']==('v6_get_loc0'if should_fuse else'get_loc0')
            assert b['read_sites'][op['site_index']]['shape']
            summaries.append(dict(case=case,label=label,function=name,prefix_pc=prev['pc'],prefix=prev['name'],read_pc=op['pc'],read_opcode=op['name'],site=op['site_index']))
        (out/(label+'.txt')).write_text(bc.disassemble(chosen))
    csvout(out/'summary.csv',summaries)
    lines=['# 三版实际执行字节码','', '从运行后的私有执行镜像读取。完整输出：'+ ' · '.join(f'[{l}]({l}.txt)'for l in LABELS),'',
      '|输入|版本|前缀 PC / opcode|读 PC / opcode|','|---|---|---|---|']
    for r in summaries:lines.append(f'|{r["case"]}|{r["label"]}|{r["prefix_pc"]} {r["prefix"]}|{r["read_pc"]} {r["read_opcode"]}|')
    lines+=['','SELECTIVE 只把 alternatingLoop 的前缀留为普通 get_loc0，后面的 get_field_rdi 和 IC 记录仍在。稳定和阶段切换仍是 v6_get_loc0。缓存已填充只说明最终状态；实际尝试、命中、回退和更新看独立计数。']
    (out/'README.md').write_text('\n'.join(lines)+'\n');print('BYTECODE_PASS',flush=True)
if __name__=='__main__':main()
