属性读 IC 与 get_arg0：白盒讲解初版

打开：属性读IC与get_arg0_白盒分析_v1.pptx
共 16 页，16:9，原生文本、代码框和表格均可编辑。
每页备注有口语化讲稿和代码/数据出处；notes.md 是备注的文本副本。
preview_all.png 是全页预览；preview_1.png 至 preview_16.png 为单页预览。

讲解顺序
1. 原 bytecode_demo.js 与 A/SPARSE 字节码。
2. A 的完整 GET_FIELD_INLINE。
3. 第二参数反例：get_arg1 后面的读 IC 实际命中 100 次。
4. 准备阶段：融合改写和读 IC 改写是两条规则。
5. 记录定义和完整 rdi_probe；当前编译容量为 1。
6–8. 按顺序完整展开 GET_READ_IC，包括回退、更新及收尾。
9. 完整 rdi_update / v6_proto_update。
10. 完整融合宏与 pc、delta 的地址计算。
11–12. 局部变量、直接跳入字段读的分支。
13–14. 独立机制计数，以及只关闭融合的对照。
15–16. 已有完整基准和零命中微测，分别说明融合的净时间差。

代码依据
js-interpreter-bench/on_demand_ctor_cache/original/
js-interpreter-bench/on_demand_ctor_cache/modified/
均按该包 manifest.json 校验，使用冻结 SPARSE，未使用其他优化候选。
C 代码调整换行并隐藏宏行尾续行符；实际代码 token 已与原文件逐块核对。
source_blocks.json 保留八个完整代码块原文；content_audit.json 是核对结果。
修改前后完整 GET_READ_IC 的分支、栈处理和异常出口均在页面中。

本次新增证据
demo_bytecode/ 和 access_bytecode/：工具实际读取执行镜像得到的快照。
arg1_counts/：独立计数构建的输出；计数前预热 20 次，再测 100 次读取。
其中 SPARSE 的融合尝试为 0，get_field_rdi 进入及 own 命中均为 100。
计数进程的 wall_ms 不是正式计时数据，没有放进性能表。
正式基准没有为本 PPT 重跑。

已有数据来源
第 13、14、15 页：
js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/
第 16 页：
js-interpreter-bench/experiments/selective_fuse_20261129/attempt01/
  micro_parents01/summary.csv
  analysis/zero_hit_cost_split.json
两批数据分开标注。没有把版本净耗时差称为函数采样占比。

复现字节码（在仓库根目录运行；输出用新目录）

python3 js-interpreter-bench/on_demand_ctor_cache/tools/bytecode.py \
  deliverables/read_ic_binding_20261129/attempt01/bytecode_demo.js \
  --engine both --function ownRead \
  --output deliverables/read_ic_binding_20261129/attempt01/demo_bytecode_rerun

python3 js-interpreter-bench/on_demand_ctor_cache/tools/bytecode.py \
  deliverables/read_ic_binding_20261129/attempt01/access_examples.js \
  --engine both --function readSecond --function readLocal --function branchRead \
  --output deliverables/read_ic_binding_20261129/attempt01/access_bytecode_rerun

复现第二参数独立计数（使用已有白盒实验的 counts 构建）

TZ=Asia/Shanghai LC_ALL=C taskset -c 2 \
  js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/builds/work/SPARSE.counts/qjs \
  deliverables/read_ic_binding_20261129/attempt01/arg1_probe.js

stdout 应为 sum=300；stderr 的 WB_COUNTS 中：
arg0_fuse_attempt=0，loc0_fuse_attempt=0，rdi_enter=100，rdi_own_hit=100。
原始二进制 SHA-256 和本次脚本 SHA-256 已记录在 arg1_counts/SPARSE.json。

重新生成 PPT
python3 deliverables/read_ic_binding_20261129/attempt01/create_pptx.py
依赖 python-pptx；当前机器离线依赖位于 /tmp/read-ic-slide-deps。

预览
python3 deliverables/read_ic_binding_20261129/attempt01/preview_pptx.py
使用本机 Chrome，将保存后的 PPTX 原生文本和表格转成 HTML 检查。
这不是 PowerPoint 自身的渲染器；检查结果在 layout_check.json。
PPT 指定中文 KaiTi、英文 Times New Roman，代码 DejaVu Sans Mono。
本机预览中文用 AR PL UKai CN，英文字体用 Liberation Serif 回退。

本次只新增这一交付目录；冻结源码未改动，没有提交、推送。
