"""Produce the result page and include the complete per-case tables."""
from common import *


def main():
    out = HERE/'analysis'
    summary = json.loads((out/'summary.json').read_text())
    with (out/'comparison.csv').open() as f:
        rows = list(csv.DictReader(f))
    lines = [
        '# READ_IC_2SLOT 单轮筛选',
        '',
        '两版均从 manifest 核对后的冻结 SPARSE 构建。正式计时是本批每版每项一个新进程，CPU 2，原输入和 N。机制计数由另外的诊断进程在 Run 区间采集。负数表示耗时下降。',
        '首次调度在套件内部形成固定先后，已保留到 timing_order_pilot，不纳入结果。下表只使用修正为每套内部交替先后的 timing01，一版一项一个进程。',
        '',
        '|套件|SPARSE GM ms/Run|双槽 GM ms/Run|变化|',
        '|---|---:|---:|---:|',
    ]
    for suite, name in [('octane','Octane'), ('sunspider','SunSpider')]:
        s = summary[suite]
        lines.append(f'|{name}|{s["SPARSE"]["GM_ms"]:.4f}|{s["READ_IC_2SLOT"]["GM_ms"]:.4f}|{s["change_percent"]:+.2f}%|')
    if all(summary[suite]['change_percent'] > 0 for suite in summary):
        lines += ['', '两套整体耗时在本轮都上升，未得到整体收益。']
    lines += ['', 'Octane 用 14 个 suite 分层等权 GM，SunSpider 用 26 项等权 GM。逐项耗时之和附在后面的完整表中。',
              '', '记录大小实测为 24B → 40B，每点增加 16B。主槽字段偏移与融合源码保持原值。统一记录布局也使 get_field2 记录增加 16B。两个版本均通过原有语义、保存/加载与 ROM 验证，新增副槽通过 GC 循环引用和 ASan/UBSan 检查。',
              '', '## 三个短微测', '', (HERE/'micro_results.md').read_text().strip(), '',
              '两种布局交替时，双槽版 60 次副槽命中，另 60 次实际走主槽融合，120 次读取不再查找和更新。额外 arg1 样例中没有融合，handler 主槽和副槽各命中 60 次，同样没有查找和更新。三布局轮转超过容量后仍正常回退、更新、淘汰，值校验通过。',
              '', '## 真实基准的计数与时间', '',
              '下面列出按副槽命中总数排序的前六项。计数保留完整 Run 区间总次数。普通查找计一次 handler 回退，描述符查询的多层遍历另见 CSV。', '',
              '|项目|耗时变化|副槽命中|普通查找 原→新|更新 原→新|',
              '|---|---:|---:|---:|---:|']
    ranked = sorted(rows, key=lambda r: int(r['READ_IC_2SLOT_secondary_hits']), reverse=True)
    for r in ranked[:6]:
        lines.append(f'|{r["name"]}|{float(r["change_percent"]):+.2f}%|{int(r["READ_IC_2SLOT_secondary_hits"]):,}|'
                     f'{int(r["SPARSE_normal_lookups"]):,} → {int(r["READ_IC_2SLOT_normal_lookups"]):,}|'
                     f'{int(r["SPARSE_updates"]):,} → {int(r["READ_IC_2SLOT_updates"]):,}|')
    delta = next(r for r in rows if r['name'] == 'DeltaBlue')
    tree = next(r for r in rows if r['name'] == 'access-binary-trees')
    diagnostics = json.loads((HERE/'counts01/samples.json').read_text())
    tree_ops = {r['label']:r['counts']['opcodes'] for r in diagnostics if r['name'] == 'access-binary-trees'}
    tree_puts = tree_ops['SPARSE'].get('put_field',0) - tree_ops['READ_IC_2SLOT'].get('put_field',0)
    tree_returns = tree_ops['SPARSE'].get('return_undef',0) - tree_ops['READ_IC_2SLOT'].get('return_undef',0)
    lines += ['', 'DeltaBlue 同时观察到副槽命中增加、融合命中减少。', '',
              '|DeltaBlue，完整 Run 区间|SPARSE|双槽|', '|---|---:|---:|']
    for field, title in [('fused_hits','融合命中'), ('handler_main_hits','handler 主槽命中'),
                         ('secondary_hits','副槽命中'), ('normal_lookups','普通查找'),
                         ('updates','更新'), ('total_dispatch','总分派')]:
        lines.append(f'|{title}|{int(delta["SPARSE_"+field]):,}|{int(delta["READ_IC_2SLOT_"+field]):,}|')
    lines += ['', f'该项副槽命中 {int(delta["READ_IC_2SLOT_secondary_hits"]):,} 次，融合命中减少 {int(delta["fused_hits_lost"]):,} 次，普通查找净减少 {int(delta["lookups_saved"]):,} 次。副槽成功并不会跳过 get_field_rdi，所以更多读取实际进入 handler。Release 耗时变化为 {float(delta["change_percent"]):+.2f}%。',
              '', '补充短例子按 A 连续 24 次、B 一次、A 连续 120 次执行，只统计最后 120 次。SPARSE 首次回退后把 A 放回主槽，后 119 次走融合。双槽版把 B 留在主槽，A 的 120 次全走副槽，融合为 0。两版均读对值，原始计数在 phase01。这说明“不交换槽位”的规则会让之后频繁出现的布局长期留在副槽。',
              '', f'Tree 本轮 Release 变化为 {float(tree["change_percent"]):+.2f}%，副槽命中为 {int(tree["READ_IC_2SLOT_secondary_hits"]):,}，普通查找为 {int(tree["SPARSE_normal_lookups"]):,} → {int(tree["READ_IC_2SLOT_normal_lookups"]):,}，融合命中为 {int(tree["SPARSE_fused_hits"]):,} → {int(tree["READ_IC_2SLOT_fused_hits"]):,}。诊断中 put_field 减少 {tree_puts:,} 次、return_undef 减少 {tree_returns:,} 次。具体触发原因本轮尚未定位。']
    if int(tree['READ_IC_2SLOT_secondary_hits']) == 0:
        lines += ['', 'Tree 的改善无法归因于副槽读取。']
    lines += ['', '部分没有副槽探测的项目也退化了。以下计数取自独立诊断进程。', '',
              '|项目|普通读 handler 进入 原→新|副槽探测|Release 变化|', '|---|---:|---:|---:|']
    all_counts = list(csv.DictReader((out/'all_counts.csv').open()))
    for name in ['NavierStokes', 'bitops-nsieve-bits', 'math-cordic']:
        r = next(r for r in rows if r['name'] == name)
        c = next(c for c in all_counts if c['name'] == name and c['label'] == 'READ_IC_2SLOT')
        lines.append(f'|{name}|{int(r["SPARSE_handler_entries"]):,} → {int(r["READ_IC_2SLOT_handler_entries"]):,}|{int(c["secondary_probes"]):,}|{float(r["change_percent"]):+.2f}%|')
    lines += ['', '这些项目的时间差无法用实际执行的副槽探测解释，相关原因尚未定位。因此整体耗时差也不能全部归因于探测次数。']
    lookups = sum(int(r['lookups_saved']) for r in rows)
    updates = sum(int(r['updates_saved']) for r in rows)
    hits = sum(int(r['READ_IC_2SLOT_secondary_hits']) for r in rows)
    lines += ['', f'43 项合计，双槽命中 {hits:,} 次，普通查找净减少 {lookups:,} 次，更新净减少 {updates:,} 次。各项 N 不同，这些总数仅汇总实际工作量，性能仍按前面的 GM 计分。', '']
    for suite, name in [('octane','Octane'), ('sunspider','SunSpider')]:
        s = summary[suite]
        lines.append(f'{name} 最大改善为 {s["best"]}，最大回退为 {s["worst"]}。')
    lines += ['', '副槽命中保留了当前缓存，省掉正常查找、shape 引用更新和旧槽释放。额外成本包括主槽失配后的条件与副槽探测、记录增大和更多 shape 引用。副槽命中仍经历 handler 的一次分派。',
              '', '一轮数据用于筛选。命中和工作量减少由计数确认，时间收益按本批 Release 结果判断；小幅时间差需要复测才能判断稳定性。本轮没有自动追加正式轮数。',
              '', '## Octane 完整结果', '', (out/'octane.md').read_text().strip(),
              '', '## SunSpider 完整结果', '', (out/'sunspider.md').read_text().strip(),
              '', '独立补丁为 [READ_IC_2SLOT.patch](READ_IC_2SLOT.patch)，复现命令和实现位置见 [README.md](README.md)。完整原始计时、诊断和逐项 CSV 分别位于 timing01、counts01、analysis。']
    (HERE/'results.md').write_text('\n'.join(lines)+'\n')
    print('REPORT_PASS', flush=True)


if __name__ == '__main__':
    main()
