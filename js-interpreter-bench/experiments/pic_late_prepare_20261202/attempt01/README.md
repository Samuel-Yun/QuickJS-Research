# TypedArray、延迟准备和多态 IC

三个累计候选都对照冻结的 `ORTHO_INIT_NEST`。扩展写 IC 从已有 ORTHO 写入实现移植，补丁以 `ORTHO_INIT_NEST` 为基准。原有构造计划与 benchmark 输入保留。

| 阶段 | 实现 |
|---|---|
| TYPED_LAZY | Idea 1 和 Idea 5。保留 Uint8 专用指令，其余七种目标数值 TypedArray 共用两个外置读写入口。普通函数第二次冷入口准备 IC，生成器和异步函数保留提前准备。 |
| PROTO_PIC | 加 Idea 2。保留 24 B 读位点，第二种接收者布局出现后扩为 4 槽，由同一属性 epoch 验证。融合 get_arg0/get_loc0 与满足条件的 get_field2，保留方法的接收者。 |
| READ_WRITE_PIC | 加 Idea 3 和 Idea 4。原双槽持续换入后升级为 1 个主槽和 5 个外置槽。外置槽循环替换。写入主槽走内联覆盖，副槽、转换、学习和释放都放到外置处理函数。 |

TypedArray 写入仅为普通数值提供快路，需调用 JS 转换的值走原始语义。两种读 PIC 继续拥有它们保存的 shape，原型读 PIC 另外拥有 holder。原型变更后全表需通过共享 epoch 才能再用。主槽读取使用原有布局，普通读升级前把替换计数编码到次槽偏移的高位，在次槽命中时清零。主槽命中保持原执行路径，因此阈值衡量的是双槽反复换入，主槽命中不清除该计数。读偏移超出 8191 的新普通读位点仍可通过通用查找。

ProtoPIC 使用带独立 holder 和 offset 的通用 4 槽表示，每个读位点 24 B。初始的原型记录为 16 B，扩展后为 88 B。普通读 PIC 升级时按需分配 88 B。写入版的每个静态写记录为 40 B，第二槽按需再加 40 B。延迟准备利用函数字节码头已有的填充，递归或重入时保留正在执行的字节码镜像。本实验外置新增 PIC 的探测和更新、扩展 TypedArray 操作、写入 IC 的整个未命中路径。已有普通属性查找的内联实现继续保留。

默认编译全集为 Octane 17 项和 SunSpider 26 项，各版本各项目只跑一次，固定 CPU 2，逐项轮换。Octane 按 14 suite 分层等权，SunSpider 按 26 项等权。四相位检查针对各阶段的三个目标项目，比较直接父版，复用默认编译记录作为对应相位。相位只改变解释器入口附近的布局，默认全集仍单独报告。

## 默认编译结果

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.1176 | 11.9357 |
| TYPED_LAZY | 44.0869（−0.07%） | 11.8605（−0.63%） |
| PROTO_PIC | 44.2544（+0.31%） | 11.9965（+0.51%） |
| READ_WRITE_PIC | 43.9920（−0.28%） | 12.0689（+1.12%） |

单位为 ms/Run，百分比相对本批父版。第一阶段同时改 TypedArray 和准备时机，第三阶段同时改普通读和写 IC。阶段时间反映合包结果。

- Mandreel 新增约 2,584 万次 TypedArray 快读和 1,554 万次快写，第一阶段耗时 −4.94%。同阶段 zlib 耗时 +8.11%。
- 原型 PIC 在 Richards 的外置槽命中约 435 万次，方法读取融合完成约 612 万次。这两类计数有重叠。阶段二 Richards 相对阶段一快 5.50%。
- 阶段三把 Typescript 的普通自有读回退从约 269 万次降到 97 万次，耗时相对阶段二快 2.28%，相对初始父版慢 2.67%。Boyer 没有外置读槽或写副槽命中。
- `access-nbody` 有约 4,286 万次写副槽命中，占新写 IC 入口的 99.21%。默认编译相对初始父版慢 24.65%。这组数据说明副槽覆盖已经很高，计时仍需评估副槽处理、普通读 PIC 和解释器布局的共同成本。

## 四相位定向结果

- 第一阶段的 Mandreel 和 CodeLoad.Closure 四种布局都更快，耗时中位数分别减少 7.30% 和 2.70%。PdfJS 有三个布局更快，中位数减少 1.24%。
- 第二阶段 Richards 的中位数减少 2.53%，四种布局各有两次快、两次慢。DeltaBlue 的中位数增加 0.63%，Typescript 增加 1.71%。
- 第三阶段相对第二阶段，Typescript 的中位数减少 2.17%，Boyer 减少 1.13%，各有三个布局更快。Boyer 在独立计数里两类新槽位均为零命中。access-nbody 四种布局都更慢，中位数增加 19.92%。

保留 ORTHO_INIT_NEST 作为默认版。第一阶段的 Mandreel 收益可以跨这四种布局复现，同时该阶段的默认编译 zlib 回退超过 8%。

```sh
python3 build_pic.py release
python3 run_pic.py verify release
python3 build_pic.py counts sanitize
python3 run_pic.py verify-counts verify-sanitize counts
python3 phase_gate.py build run
```

父版重新构建时的源码哈希、GCC 15.2.0 和构建命令均与原实验清单核对一致。逐项计时见 `results.md` 和两个 CSV，原始进程输出见各版本的 `release/samples.json`。各版本的 `builds/release.json` 保存构建身份。独立计数见 `mechanisms.md`，四相位定向报告见 `phases/results.md`。
