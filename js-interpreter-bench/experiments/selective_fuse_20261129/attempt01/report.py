from common import *
def readcsv(p):
    with Path(p).open()as f:return list(csv.DictReader(f))
def main():
    stats=json.loads((HERE/'analysis/summary.json').read_text());cost=json.loads((HERE/'analysis/zero_hit_cost_split.json').read_text())
    policy=json.loads((HERE/'selection.json').read_text());mechanisms=readcsv(HERE/'analysis/all_mechanisms.csv')
    lines=['# SELECTIVE_FUSE：离线选择性融合','',
      '**结论：本轮整体收益很小，暂不推进运行时版本。** RayTrace 有局部改善，但 Octane 整体五轮有快有慢，未参与选择的输入会明显失去原有融合收益。零命中微测中，关闭融合只回收约三成额外耗时，主要差距仍未消除。','',
      '冻结 SPARSE 为底座。规则固定为：一个静态读点至少尝试 1,024 次，融合命中率低于 5% 才关闭。共选中 '+str(len(policy['selected']))+' 个点，其中交替布局微测 1 个，其余来自真实基准。没有调整阈值、改读 IC 或改构造 IC。','',
      '## 零命中时，额外成本在哪里','',
      '三组输入在同一个 JS 文件中使用三个同形静态读点，分别采集各自分布；每组跨版本的 JS、读取次数和校验完全相同。后面的 heldout 则复用已经关闭的同一个 alternatingLoop 位点，只改变对象序列。','',
      '|输入|A 中位数 ms|SPARSE ms|NO_FUSE ms|','|---|---:|---:|---:|']
    micro=json.loads((HERE/'micro_parents01/summary.json').read_text())
    for case in ['stable','alternating','phased']:
        vals={r['label']:r for r in micro if r['case']==case};lines.append('|'+case+'|'+'|'.join(f'{vals[l]["median_ms"]:.3f}'for l in ['A','SPARSE','SPARSE_NO_FUSE'])+'|')
    lines+=['',f'交替布局实际融合命中为 0。关融合回收 {cost["SPARSE_minus_NO_FUSE_ms"]:.3f} ms，只占 SPARSE 相对 A 额外耗时的 {cost["removed_share_of_SPARSE_A_gap_percent"]:.1f}%；NO_FUSE 仍比 A 慢 {cost["NO_FUSE_vs_A_percent"]:.2f}%。所以融合入口不是这组零命中额外成本的主要部分。剩余差距需要继续拆读 IC 的失配、查找、更新及代码布局影响，本轮没有把它冒充已测出的函数耗时。','',
      '## 完整套件：三版同批，每项各五个新进程','',
      '|套件|NO_FUSE / SPARSE GM|SELECTIVE / SPARSE GM|SELECTIVE 五轮 GM 变化|','|---|---:|---:|---|']
    for suite in ['octane','sunspider']:
        s=stats[suite];lines.append(f'|{suite}|{s["SPARSE_NO_FUSE"]["percent"]:+.2f}%|{s["SELECTIVE_FUSE"]["percent"]:+.2f}%|'+', '.join(f'{(v-1)*100:+.2f}%'for v in s['SELECTIVE_FUSE']['per_rep_ratios'])+'|')
    lines+=['','负数更快。Octane 按 14 suite 分层等权，SunSpider 按 26 项等权；原 N、输入、校验、Setup/Run 边界和首次 Run 均保留。原始五次时间、范围和逐对比值全部保留。','',
      '|项目|实际关闭的活跃位点|避免的探测 / Run|失去的融合命中 / Run|SELECTIVE / SPARSE|','|---|---:|---:|---:|---:|']
    chosen=[r for r in mechanisms if int(r['selected_training_sites'])>0 or r['name']in ['Richards','DeltaBlue']]
    for r in chosen:lines.append(f'|{r["name"]}|{r["actually_disabled_active_sites"]}|{float(r["net_avoided_probes_per_Run"]):,.1f}|{float(r["net_lost_fuse_hits_per_Run"]):,.1f}|{float(r["SELECTIVE_percent"]):+.2f}%|')
    for suite in ['octane','sunspider']:
        worst=max([r for r in mechanisms if r['suite']==suite],key=lambda r:float(r['SELECTIVE_percent']))
        lines+=['',f'{suite} 最大回退：{worst["name"]} {float(worst["SELECTIVE_percent"]):+.2f}%，该项关闭 {worst["actually_disabled_active_sites"]} 个活跃位点。']
    lines+=['','## 未参与选择的输入','',
      '同一个 alternatingLoop 定义不变，只把输入改为全同布局，或每 8 次才换一次布局。这两组没有参加生成关闭列表。策略在准备时已经固定，不会因输入变好自动恢复融合。','',
      '|输入|SPARSE ms|NO_FUSE ms|SELECTIVE ms|SELECTIVE / SPARSE|','|---|---:|---:|---:|---:|']
    held=json.loads((HERE/'heldout01/summary.json').read_text())
    for case in ['heldout_stable','heldout_burst8']:
        v={r['label']:r for r in held if r['case']==case};lines.append('|'+case+'|'+'|'.join(f'{v[l]["median_ms"]:.3f}'for l in LABELS)+f'|{v["SELECTIVE_FUSE"]["vs_SPARSE_percent"]:+.2f}%|')
    lines+=['', '这只能讨论微测输入分布变化，不能据此宣称规则已迁移到其他真实应用。','', '## profile 成本与实现范围','']
    train=json.loads((HERE/'training01/complete.json').read_text());mcounts=json.loads((HERE/'micro_parents01/counts.json').read_text());wall=train['wall_ms']+sum(r['wall_ms']for r in mcounts if r['label']=='SPARSE')
    lines+=[f'生成选点数据使用 43 个真实负载诊断进程和 3 个微测诊断进程，进程 wall time 合计 {wall/1000:.2f} 秒。另有构建成本未包含在这个数里；恢复执行时的 BUILD_EXISTS 校验时间不作为首次编译时间。表里的 Release 时间只测已经携带离线列表的引擎，不宣称首次端到端运行也提速。',
      '', '函数定义身份来自：文件名的路径无关部分、源码位置、函数源码、归一化最终字节码、参数/局部变量信息和常量。atom 按文本编码，随后形成两个固定种子的 64-bit 指纹；选点键为 128-bit 函数指纹 + 原始 get_field PC。重复编译的同一静态定义合并计数；未使用运行时地址匹配。',
      '', '准备时先用字节码长度排除不可能匹配的函数，再生成指纹、查列表。关闭的前缀保留 get_arg0/get_loc0，后面的 get_field 仍改成 get_field_rdi。V6_PREPARED_BORROW、GET_READ_IC、缓存更新和构造 IC 的正式代码均未改。没有每次读取要判断的开关，没有新 opcode、JIT 或新增每点运行时记录。',
      '', '准备期间的指纹计算和列表查询若发生在 Run 内，会计入 Release 时间；这一成本没有从结果中减掉。常量关闭表约占 '+str(len(policy['selected'])*32)+' 字节（本机 sizeof 对齐）。独立诊断的函数旁表只用于计数，不进入 Release。',
      '', '[三版实际字节码](bytecode/README.md) · [微测原始数据](micro_parents01/raw_timings.csv) · [选择后微测](micro_selected01/summary.csv) · [未参与选择的输入](heldout01/summary.csv)',
      '', '[Octane 完整逐项表](analysis/octane.md) · [SunSpider 完整逐项表](analysis/sunspider.md) · [关闭点和实际计数](analysis/all_mechanisms.csv) · [所有静态点计数](analysis/all_site_counts.csv) · [五次原始时间](timing01/raw_timings.csv) · [逐对比值](analysis/paired_ratios.csv)',
      '', '[固定选点列表](selected_sites.csv) · [完整训练数据](training_sites.csv) · [独立补丁](builds/SELECTIVE_FUSE.release.patch) · [复现命令](commands.md) · [来源和环境](provenance.json)']
    lines+=['', '实现和复现：[关键 C 改动](design.md) · [最终核对](audit.json) · [源码包](builds/SELECTIVE_FUSE-source.tar.gz)。',
      '', '完整 CSV：[Octane 时间](analysis/octane_timings.csv) / [关闭点与计数](analysis/octane_mechanisms.csv)；[SunSpider 时间](analysis/sunspider_timings.csv) / [关闭点与计数](analysis/sunspider_mechanisms.csv)。',
      '', '本轮只关闭了 Octane 中的真实位点，SunSpider 的 26 项没有关闭活跃位点。其时间变化仍原样保留，不归为减少探测带来的收益。冻结源码未改，不提交、不推送。']
    (HERE/'README.md').write_text('\n'.join(lines)+'\n');print('REPORT_PASS',flush=True)
if __name__=='__main__':main()
