# 属性读取与融合：白盒实验

A 与 SPARSE 均按冻结包 manifest 核对；NO_FUSE 只删准备阶段的两种前缀改写。正式计时为三版 × 43 项 × 5 个新进程，共 645 个；计数另跑 129 个进程。CPU 2，GCC 同一版本与 -O2 参数，原 N、输入、校验、Setup/Run 边界，首次 Run 计入。负数表示耗时下降。

```js
function ownRead(o) { return o.x; }
```

```text
A:        0 get_arg0     1 get_field x                 6 return
SPARSE:   0 v6_get_arg0  1 get_field_rdi x IC[0] delta=6  6 return
NO_FUSE:  0 get_arg0     1 get_field_rdi x IC[0] delta=6  6 return
```

SPARSE 命中时，直接把字段值压栈，跳过后一条读指令。NO_FUSE 先把对象压栈，再由同一读 IC 按槽号取值。两者都能避免按名字查找；融合额外省的是临时对象引用的增减和一次分派。

下面几行摘自冻结 SPARSE 的 `V6_PREPARED_BORROW`，中间普通对象守卫已省略，完整源码节选见 [implementation.md](implementation.md)：

```c
ReadICSite *site = (ReadICSite *)(pc + 1 + get_u32(pc + 1));
/* ……对象类型与 shape 守卫…… */
*sp++ = JS_DupValue(ctx, object->prop[site->prop_offset].u.value);
pc += 5;
```

|套件|SPARSE / NO_FUSE：GM 耗时变化|SPARSE / A：GM 耗时变化|五轮 SPARSE / NO_FUSE 的 GM 变化|
|---|---:|---:|---|
|octane|-3.00%|-8.09%|-3.15%, -2.80%, -3.03%, -3.13%, -3.05%|
|sunspider|-0.14%|-3.77%|-0.45%, -0.01%, -0.04%, -0.09%, -0.10%|

Octane 按 14 个 suite 分层等权；SunSpider 按 26 项等权。上表主值由各项五次耗时中位数计算，五轮列按同轮进程配对计算。

|融合节省的分派比例较高的项目|每 Run 融合命中|命中 / A 总分派|SPARSE / NO_FUSE 耗时|更快对数|
|---|---:|---:|---:|---:|
|DeltaBlue|136,942.9|10.124%|-11.13%|5/5|
|Richards|89,504.0|9.317%|-19.12%|5/5|
|access-binary-trees|125,403.0|6.481%|-1.32%|4/5|
|RayTrace|295,303.2|5.906%|-2.28%|4/5|

两套各自最大回退：RegExp +0.66%（融合命中 0 次）；bitops-bits-in-byte +5.03%（融合命中 0 次）。零融合项的时间变化不能解释成融合命中省了多少工作。

融合命中不少、但五对耗时未全部同向变快的例子：access-binary-trees（分派归一化 6.48%，耗时 -1.32%，4/5 更快）；RayTrace（分派归一化 5.91%，耗时 -2.28%，4/5 更快）；string-tagcloud（分派归一化 2.90%，耗时 -0.60%，3/5 更快）。

分派比例只回答少执行多少条指令，不是时间上限。不同 opcode 成本不同，守卫、查找及 getter/内置函数等下游工作仍会执行。A 与 SPARSE 还差了构造等其他优化，因此主比较用 SPARSE / NO_FUSE。

诊断中，42/43 项的 NO_FUSE 总分派减去 SPARSE 总分派，恰好等于融合命中数。完整差值和读取回退/更新对照保留在融合总表中；不把 A 与 SPARSE 的总分派差当作融合收益。

额外的纯整数零融合对照也各跑五次：SPARSE 1096.529 ms，NO_FUSE 1087.976 ms，变化 +0.79%；逐对范围 -0.40%～+1.02%。该例没有属性读、没有融合，因此这部分差异不能归因于省了属性读分派。

硬件 perf 采样不可用，耗时占比未测。未用指令计数替代时间占比。

完整数据：[Octane 耗时](analysis/octane_timings.md) · [SunSpider 耗时](analysis/sunspider_timings.md) · [融合总表 CSV](analysis/fusion_total.csv) · [arg0/loc0 分行 CSV](analysis/fusion_by_prefix.csv) · [全部计数 CSV](analysis/all_counts.csv) · [逐对时间比](analysis/paired_ratios.csv)。[复现命令](commands.md)，[计数口径](methodology.md)。

原始记录：[645 条 Release 计时 CSV](timing01/raw_timings.csv) · [独立计数原始 JSON](analysis/raw_counts.json) · [零融合对照原始计时](zero_control01/raw_timings.csv) · [逐条原始文件哈希](raw_hashes.json)。

复现材料：[NO_FUSE 的完整正式补丁](builds/SPARSE_NO_FUSE.release.patch) · [源码身份与环境](provenance.json) · [同编译参数记录](compile_commands.json) · [最终核对](audit.json) · [微样例计数](validation_counts.csv)。

两套 CSV：[Octane 耗时](analysis/octane_timings.csv) / [计数](analysis/octane_counts.csv)；[SunSpider 耗时](analysis/sunspider_timings.csv) / [计数](analysis/sunspider_counts.csv)。

源码包：[A](builds/A-source.tar.gz) · [SPARSE](builds/SPARSE-source.tar.gz) · [NO_FUSE](builds/SPARSE_NO_FUSE-source.tar.gz)。冻结源码未改，不提交、不推送。
