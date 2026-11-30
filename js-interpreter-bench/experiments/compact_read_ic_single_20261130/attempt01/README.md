# 16B 单槽读缓存

本实验以冻结 SPARSE 为对照。编译改动见 `COMPACT_READ_IC_SINGLE.patch`。读记录使用按 runtime 递增的布局 ID，一次只缓存一个结果。自有读使用一个接收者 ID。继承读使用接收者和直接原型各一个 ID，共同验证一个结果。共享写入通过持有者 ID 排除继承记录，原描述符与可写性检查照常执行。

在 x86-64 上，读记录从 24B 降到 16B。四个字段均为 32 位，分别是接收者 ID、直接原型 ID、属性槽号和 atom。将槽号改为 16 位仍占 16B，因此保留原版的 32 位槽号。读记录继续持有 atom，布局用 ID 验证，移除了读记录的 shape 引用和 GC 标记。已哈希布局退出哈希表时立即使旧 ID 失效，重新发布时得到新 ID。未哈希布局和 ID 耗尽后的新布局用普通路径。沿用紧凑双槽实验的 ID 生命周期，`JSShape` 从 56B 增到 64B。

稳定微测仍走 `v6_get_arg0` 融合，A/B 严格交替仍每次查找和更新。这个对照保留单槽替换策略，供评估布局 ID、记录缩小和引用维护取消后的组合效果。

在本目录执行。父版时间取自 `read_ic_2slot_20261130/attempt01/analysis/comparison.csv`。计数进程与 Release 计时分开，六个计数项目沿用紧凑双槽的定向范围。已有的同一批次测量记录可续跑。

```bash
python3 build_single.py release counts sanitize
python3 run_single.py validate
python3 run_single.py release
python3 run_single.py counts
python3 run_single.py lifecycle
python3 run_single.py report
```

`results.md` 包含全部 43 项耗时、整体 GM 和六项计数。`release/` 和 `counts/` 存原始输出。`validation/` 存语义、序列化、ID 生命周期及 ASan/UBSan 结果。
