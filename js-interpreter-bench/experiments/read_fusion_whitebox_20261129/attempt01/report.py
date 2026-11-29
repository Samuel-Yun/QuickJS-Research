import statistics
from common import *
def loadcsv(p):
    with Path(p).open()as f:return list(csv.DictReader(f))
def main():
    out=HERE/'analysis';stats=json.loads((out/'summary.json').read_text());f=loadcsv(out/'fusion_total.csv');t=loadcsv(out/'all_timings.csv')
    gate=json.loads((HERE/'validation_gate.json').read_text());vd=Path(gate['directory'])
    top=sorted(f,key=lambda r:float(r['saved_div_A_dispatch_percent']),reverse=True)[:4]
    high_flat=sorted([r for r in f if int(r['saved_read_dispatch'])>0 and(int(r['faster_pairs'])<5 or float(r['SPARSE_vs_NO_FUSE_percent'])>=0)],key=lambda r:float(r['saved_div_A_dispatch_percent']),reverse=True)[:3]
    zero=sorted(f,key=lambda r:float(r['saved_div_A_dispatch_percent']))[:4]
    lines=['# 属性读取与融合：白盒实验','',
      'A 与 SPARSE 均按冻结包 manifest 核对；NO_FUSE 只删准备阶段的两种前缀改写。正式计时为三版 × 43 项 × 5 个新进程，共 645 个；计数另跑 129 个进程。CPU 2，GCC 同一版本与 -O2 参数，原 N、输入、校验、Setup/Run 边界，首次 Run 计入。负数表示耗时下降。','',
      '```js','function ownRead(o) { return o.x; }','```','',
      '```text','A:        0 get_arg0     1 get_field x                 6 return',
      'SPARSE:   0 v6_get_arg0  1 get_field_rdi x IC[0] delta=6  6 return',
      'NO_FUSE:  0 get_arg0     1 get_field_rdi x IC[0] delta=6  6 return','```','',
      'SPARSE 命中时，直接把字段值压栈，跳过后一条读指令。NO_FUSE 先把对象压栈，再由同一读 IC 按槽号取值。两者都能避免按名字查找；融合额外省的是临时对象引用的增减和一次分派。','',
      '下面几行摘自冻结 SPARSE 的 `V6_PREPARED_BORROW`，中间普通对象守卫已省略，完整源码节选见 [implementation.md](implementation.md)：','',
      '```c','ReadICSite *site = (ReadICSite *)(pc + 1 + get_u32(pc + 1));',
      '/* ……对象类型与 shape 守卫…… */',
      '*sp++ = JS_DupValue(ctx, object->prop[site->prop_offset].u.value);',
      'pc += 5;','```','',
      '|套件|SPARSE / NO_FUSE：GM 耗时变化|SPARSE / A：GM 耗时变化|五轮 SPARSE / NO_FUSE 的 GM 变化|',
      '|---|---:|---:|---|']
    for suite in ['octane','sunspider']:
        s=stats[suite];reps=s['per_rep_SPARSE_div_NO_FUSE_GM']
        lines.append(f'|{suite}|{s["SPARSE"]["vs_NO_FUSE_percent"]:+.2f}%|{s["SPARSE"]["vs_A_percent"]:+.2f}%|'+', '.join(f'{(x-1)*100:+.2f}%'for x in reps)+'|')
    lines+=['','Octane 按 14 个 suite 分层等权；SunSpider 按 26 项等权。上表主值由各项五次耗时中位数计算，五轮列按同轮进程配对计算。','',
      '|融合节省的分派比例较高的项目|每 Run 融合命中|命中 / A 总分派|SPARSE / NO_FUSE 耗时|更快对数|',
      '|---|---:|---:|---:|---:|']
    for r in top:lines.append(f'|{r["name"]}|{float(r["saved_read_dispatch_per_Run"]):,.1f}|{float(r["saved_div_A_dispatch_percent"]):.3f}%|{float(r["SPARSE_vs_NO_FUSE_percent"]):+.2f}%|{r["faster_pairs"]}/5|')
    worst=[]
    for suite in ['octane','sunspider']:
        w=max([r for r in t if r['suite']==suite],key=lambda r:float(r['SPARSE_vs_NO_FUSE_percent']))
        fc=next(r for r in f if(r['suite'],r['case'])==(suite,w['case']))
        worst.append(f'{w["name"]} {float(w["SPARSE_vs_NO_FUSE_percent"]):+.2f}%（融合命中 {int(fc["saved_read_dispatch"]):,} 次）')
    lines+=['','两套各自最大回退：'+'；'.join(worst)+'。零融合项的时间变化不能解释成融合命中省了多少工作。']
    lines+=['', '融合命中不少、但五对耗时未全部同向变快的例子：'+('；'.join(f'{r["name"]}（分派归一化 {float(r["saved_div_A_dispatch_percent"]):.2f}%，耗时 {float(r["SPARSE_vs_NO_FUSE_percent"]):+.2f}%，{r["faster_pairs"]}/5 更快）'for r in high_flat)or'本批未出现')+'。',
      '', '分派比例只回答少执行多少条指令，不是时间上限。不同 opcode 成本不同，守卫、查找及 getter/内置函数等下游工作仍会执行。A 与 SPARSE 还差了构造等其他优化，因此主比较用 SPARSE / NO_FUSE。']
    consistent=sum(int(r['dispatch_delta_minus_fuse_hits'])==0 for r in f)
    lines+=['',f'诊断中，{consistent}/43 项的 NO_FUSE 总分派减去 SPARSE 总分派，恰好等于融合命中数。完整差值和读取回退/更新对照保留在融合总表中；不把 A 与 SPARSE 的总分派差当作融合收益。']
    if(HERE/'zero_control01/summary.json').exists():
        z=json.loads((HERE/'zero_control01/summary.json').read_text());pr=z['SPARSE_div_NO_FUSE_paired']
        lines+=['',f'额外的纯整数零融合对照也各跑五次：SPARSE {z["SPARSE"]["median_ms"]:.3f} ms，NO_FUSE {z["SPARSE_NO_FUSE"]["median_ms"]:.3f} ms，变化 {z["SPARSE_vs_NO_FUSE_percent"]:+.2f}%；逐对范围 {(min(pr)-1)*100:+.2f}%～{(max(pr)-1)*100:+.2f}%。该例没有属性读、没有融合，因此这部分差异不能归因于省了属性读分派。']
    lines+=['','硬件 perf 采样不可用，耗时占比未测。未用指令计数替代时间占比。','',
      '完整数据：[Octane 耗时](analysis/octane_timings.md) · [SunSpider 耗时](analysis/sunspider_timings.md) · [融合总表 CSV](analysis/fusion_total.csv) · [arg0/loc0 分行 CSV](analysis/fusion_by_prefix.csv) · [全部计数 CSV](analysis/all_counts.csv) · [逐对时间比](analysis/paired_ratios.csv)。[复现命令](commands.md)，[计数口径](methodology.md)。']
    lines+=['', '原始记录：[645 条 Release 计时 CSV](timing01/raw_timings.csv) · [独立计数原始 JSON](analysis/raw_counts.json) · [零融合对照原始计时](zero_control01/raw_timings.csv) · [逐条原始文件哈希](raw_hashes.json)。',
      '', '复现材料：[NO_FUSE 的完整正式补丁](builds/SPARSE_NO_FUSE.release.patch) · [源码身份与环境](provenance.json) · [同编译参数记录](compile_commands.json) · [最终核对](audit.json) · [微样例计数](validation_counts.csv)。',
      '', '两套 CSV：[Octane 耗时](analysis/octane_timings.csv) / [计数](analysis/octane_counts.csv)；[SunSpider 耗时](analysis/sunspider_timings.csv) / [计数](analysis/sunspider_counts.csv)。',
      '', '源码包：[A](builds/A-source.tar.gz) · [SPARSE](builds/SPARSE-source.tar.gz) · [NO_FUSE](builds/SPARSE_NO_FUSE-source.tar.gz)。冻结源码未改，不提交、不推送。']
    (HERE/'README.md').write_text('\n'.join(lines)+'\n')
    rich=next(r for r in f if r['case']=='Richards.Richards');delta=next(r for r in f if r['case']=='DeltaBlue.DeltaBlue')
    tag=next(r for r in f if r['case']=='string-tagcloud');aes=next(r for r in f if r['case']=='crypto-aes')
    so=stats['octane']['SPARSE'];ss=stats['sunspider']['SPARSE']
    ofast=sum(x<1 for x in stats['octane']['per_rep_SPARSE_div_NO_FUSE_GM'])
    short=['# 属性读取融合：本轮结论','',
      f'**开启融合后，Octane GM 变化 {so["vs_NO_FUSE_percent"]:+.2f}%，{ofast}/5 轮更快；SunSpider 变化 {ss["vs_NO_FUSE_percent"]:+.2f}%。** 三版每项各五个新进程，645 个正式计时全部通过原校验；另跑 129 个独立计数进程。','',
      '```js','function ownRead(o) { return o.x; }','```',
      '```text','A:        0 get_arg0     1 get_field x                6 return',
      'SPARSE:   0 v6_get_arg0  1 get_field_rdi x IC[0] delta=6  6 return',
      'NO_FUSE:  0 get_arg0     1 get_field_rdi x IC[0] delta=6  6 return','```','',
      '冻结 SPARSE 的融合命中分支如下（省略对象与 shape 守卫）：','',
      '```c','ReadICSite *site = (ReadICSite *)(pc + 1 + get_u32(pc + 1));',
      '*sp++ = JS_DupValue(ctx, object->prop[site->prop_offset].u.value);',
      'pc += 5;','```','',
      '两版读 IC 都能按槽号取当前值。融合直接压入字段值，不先压入对象；因此少了临时对象引用的增减，以及后一条读指令的分派。NO_FUSE 只取消准备阶段的 arg0/loc0 前缀改写，其余优化保留。','',
      '|项目|每 Run 融合命中|命中 / A 总分派|SPARSE / NO_FUSE 耗时|',
      '|---|---:|---:|---:|']
    for case in ['Richards.Richards','DeltaBlue.DeltaBlue','EarleyBoyer.Boyer']:
        r=next(r for r in f if r['case']==case)
        short.append(f'|{r["name"]}|{float(r["saved_read_dispatch_per_Run"]):,.0f}|{float(r["saved_div_A_dispatch_percent"]):.2f}%|{float(r["SPARSE_vs_NO_FUSE_percent"]):+.2f}%|')
    short+=['',
      f'主力是 loc0：Richards 的融合命中中约 {100*int(rich["SPARSE_loc0_hit"])/int(rich["saved_read_dispatch"]):.1f}% 来自 loc0，DeltaBlue 约 {100*int(delta["SPARSE_loc0_hit"])/int(delta["saved_read_dispatch"]):.1f}%。两项分别 {rich["faster_pairs"]}/5、{delta["faster_pairs"]}/5 对更快；string-tagcloud 的分派归一化比例 {float(tag["saved_div_A_dispatch_percent"]):.2f}%，耗时 {float(tag["SPARSE_vs_NO_FUSE_percent"]):+.2f}%，{tag["faster_pairs"]}/5 对更快。次数不能直接换算成时间上限。','',
      f'{consistent}/43 项中，NO_FUSE 多出的总分派恰好等于融合命中数；crypto-aes 使用当前时间生成 nonce，另保留其 {int(aes["dispatch_delta_minus_fuse_hits"]):,} 次分派差值。最大回退：'+ '；'.join(worst)+f'。额外零融合整数循环变化 {z["SPARSE_vs_NO_FUSE_percent"]:+.2f}%，不能把小时间差全归到融合。','',
      f'SPARSE 相比本批 A：Octane {so["vs_A_percent"]:+.2f}%、SunSpider {ss["vs_A_percent"]:+.2f}%，这是整版收益。正式 N、校验、首次 Run 和原计时边界保留；Octane 为 14 suite 分层 GM，SunSpider 为 26 项等权 GM。硬件采样不可用，未填写耗时占比。','',
      '[完整时间表与计数入口](README.md) · [arg0/loc0 分行表](analysis/fusion_by_prefix.csv) · [真实字节码和 C 源码](implementation.md) · [复现命令](commands.md)']
    (HERE/'short_report.md').write_text('\n'.join(short)+'\n')
    # Full source excerpts, kept separate so the short report stays readable.
    original=(PACKAGE/'original/quickjs.c').read_text();modified=(PACKAGE/'modified/quickjs.c').read_text();prepare=(PACKAGE/'modified/read_ic_prepare.inc').read_text()
    def cut(s,a,b):return s[s.index(a):s.index(b,s.index(a))]
    src=['# 三版字节码与实际 C 代码','',
      '以下 C 源码均直接从冻结包提取。诊断版只加计数，不改变守卫或更新条件。','',
      '## 最小脚本','', '```js',(HERE/'demo.js').read_text().rstrip(),'```']
    for l in LABELS:src+=['',f'## {l}：实际执行缓冲区快照','', '```text',(vd/f'{l}.bytecode.txt').read_text().rstrip(),'```']
    src+=['','## A：加载参数和局部变量','', '```c',
      '        CASE(OP_get_arg0): *sp++ = JS_DupValue(ctx, arg_buf[0]); BREAK;',
      '        CASE(OP_get_loc0): *sp++ = JS_DupValue(ctx, var_buf[0]); BREAK;','```',
      '', '## A：原属性读取宏（完整宏）','', '```c',cut(original,'#define GET_FIELD_INLINE(name, keep, is_length)','        CASE(OP_get_field):').rstrip(),'```',
      '', '## SPARSE：准备阶段的前缀与读指令改写','', '```c',cut(prepare,'        /* The following instruction','        } else if (op == OP_put_field').rstrip()+'\n        }','```',
      '', '## SPARSE：融合入口（完整宏）','', '```c',cut(modified,'#define V6_PREPARED_BORROW(slot)','\n#if !DIRECT_DISPATCH').rstrip(),'```',
      '', '```c','        CASE(OP_v6_get_loc0): V6_PREPARED_BORROW(var_buf[0]); BREAK;',
      '        CASE(OP_v6_get_arg0): V6_PREPARED_BORROW(arg_buf[0]); BREAK;','```',
      '', '## NO_FUSE：相对冻结 SPARSE 的全部正式改动','', '```diff',(HERE/'builds/SPARSE_NO_FUSE.release.patch').read_text().rstrip(),'```',
      '', '## SPARSE / NO_FUSE 共用的读 IC handler（完整文件）','', '```c',(PACKAGE/'modified/read_ic_opcodes.inc').read_text().rstrip(),'```',
      '', 'branchRead 的偏移 4 会跳到偏移 7，绕过偏移 6 的加载/融合前缀。因此直接进入读指令的那一半读取，不计为组合或融合尝试。验证程序对此有精确断言。','',
      'localRead 额外保留一个值为 0 的局部量，是为了避免编译器把紧邻的 put_loc0/get_loc0 合并为 set_loc0；展示和统计的始终是实际最终字节码。',
      '', '快照里的 IC 已填充只证明最终状态；是否命中由独立动态计数证明。保存/加载与字节码格式没有改动。']
    (HERE/'implementation.md').write_text('\n'.join(src)+'\n')
    print('REPORT_PASS',flush=True)
if __name__=='__main__':main()
