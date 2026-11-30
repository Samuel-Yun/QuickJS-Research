import csv
import json
import statistics
from pathlib import Path

HERE = Path(__file__).resolve().parent
summary = json.loads((HERE/'summary.json').read_text())
rows = json.loads((HERE/'samples.json').read_text())
counts = json.loads((HERE/'diagnoses.json').read_text())
p = json.loads((HERE/'protocol.json').read_text())
lines = [
    '# 单布局与双布局交替读取：A / SPARSE / READ_IC_2SLOT', '',
    '三版现场同批测量，使用同一份 read.js；每次启动新进程，三版顺序轮换。',
    f'固定 CPU 2、C locale、Asia/Shanghai。每次计时读取 {p["N"]:,} 次，按用户要求每组每版只列首轮一次。',
    '收到只跑一次的要求后已停止追加。此前已产生的额外轮次保留在 raw/，不进入此表和 samples.json。',
    '原生 performance.now 只测循环；对象/输入准备、24 次预热、校验与输出不计时。',
    '计时包含选取对象、调用 readX、属性读取、累加和循环控制，不是单独一条属性读取的耗时。',
    '正式 Release 无插桩；独立诊断统计 100,000 次读取。没有修改任何引擎源码，也没有重跑全集。', '',
    '```js', 'function readX(o) { return o.x; }',
    'var a = {x: 3, a: 0};', 'var b = {pad: 99, x: 5};',
    'var sequence = stable ? [a, a] : [a, b];',
    'for (var i = 0; i < N; i++) sum += readX(sequence[i & 1]);', '```', '',
    '## 耗时（负百分比更快）', '',
    '|输入|版本|耗时 ms|相对 A|相对 SPARSE|',
    '|---|---|---:|---:|---:|'
]
for r in summary:
    lines.append(f'|{r["mode"]}|{r["label"]}|{r["median_ms"]:.3f}|'
                 f'{r["vs_A_percent"]:+.2f}%|{r["vs_SPARSE_percent"]:+.2f}%|')
lines += ['', '## 每轮原始时间（ms）', '', '|输入|轮次|A|SPARSE|READ_IC_2SLOT|双槽 / SPARSE|',
          '|---|---:|---:|---:|---:|---:|']
for mode in ['stable', 'alternating']:
    for rep in range(1, 2):
        d = {r['label']: r['elapsed_ms'] for r in rows if r['mode']==mode and r['rep']==rep}
        lines.append(f'|{mode}|{rep}|{d["A"]:.3f}|{d["SPARSE"]:.3f}|{d["READ_IC_2SLOT"]:.3f}|'
                     f'{(d["READ_IC_2SLOT"]/d["SPARSE"]-1)*100:+.2f}%|')
lines += ['', '## 独立机制计数', '',
          '|输入|版本|逻辑读取|融合命中|融合失配|handler 主槽命中|副槽探测|副槽命中|普通查找|更新|',
          '|---|---|---:|---:|---:|---:|---:|---:|---:|---:|']
count_rows = []
for r in counts:
    c = r['counts']['counters']
    keys = ['arg0_fuse_hit','arg0_fuse_miss','rdi_own_hit','secondary_probe','secondary_hit','rdi_fallback','rdi_own_update']
    lines.append(f'|{r["mode"]}|{r["label"]}|{r["N"]:,}|'+'|'.join(f'{c[k]:,}' for k in keys)+'|')
    count_rows.append(dict(mode=r['mode'],label=r['label'],logical_reads=r['N'],**{k:c[k] for k in keys}))
with (HERE/'counts.csv').open('w', newline='') as f:
    w=csv.DictWriter(f,fieldnames=list(count_rows[0]));w.writeheader();w.writerows(count_rows)
lines += ['', '预热后两布局已学到。计数原始记录保留在 counts/。',
          '相同 readX 函数和对象布局的实际字节码、槽号已在 ../validation01/ 验证，本轮不重做快照。',
          '首次诊断附带快照输出失败，其计数与日志保留在 counts/snapshot_failed.stable.SPARSE.json；取消附带快照后诊断成功。', '',
          '## 复现', '', '从仓库根目录运行（已有构建二进制及其 SHA-256 会先校验）：', '', '```bash',
          'python3 js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/micro_timing01/run.py',
          'python3 js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/micro_timing01/report.py', '```', '',
          '脚本保留已完成记录；要独立重测，请复制到新的同级 micro_timing 目录，避免覆盖本批原始数据。',
          '源码按 manifest 原始字节核验；旧构建采用 read_text/write_text，另核对换行归一化后的源码哈希。',
          'pilot.json 是选 N 的短测，不进入正式表。协议和二进制身份见 protocol.json。']
(HERE/'results.md').write_text('\n'.join(lines)+'\n')
print('\n'.join(lines[:25]))
