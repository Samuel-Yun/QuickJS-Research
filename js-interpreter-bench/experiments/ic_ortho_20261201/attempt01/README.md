# QuickJS 读、构造与写入 IC 组合实验

四版使用 manifest 校验过的冻结 SPARSE（06aada4）和原 benchmark 输入。默认编译批次固定 CPU 2、Asia/Shanghai 和 C locale。逐项轮换四版顺序，每版每项一个新进程，首次 Run 计入。Octane 17 项按 14 个 suite 分层等权，SunSpider 26 项等权。负数表示耗时下降。

| 版本 | 新增内容 | 增量对照 |
|---|---|---|
| SPARSE | 冻结代码，现场重测 | |
| ORTHO_3 | 指针双槽 MRU、多层原型读与构造票据、TypedArray 专用指令 | SPARSE |
| ORTHO_3_INIT | 从计划学习中去掉空 initial shape 资格和引用 | ORTHO_3 |
| ORTHO_3_STORE | 写入位置可学习已有可写自有字段，也可学习新增转换 | ORTHO_3_INIT |

附件对写入版的父版有两种写法。本次按末尾矩阵选择 `ORTHO_3_INIT`。两个增量在逐项 CSV 中另有相对各自直接父版的变化列。

自有读与原型读共用 24 B 记录。两个槽号均为 16 bit，65535 预留作原型标记，超出可缓存范围时走普通查找。副槽命中交换已持有的 shape 和槽号。原型快路先比较接收者 shape，再读票据与 holder。原型记录按需分配 16 B，命中读取 holder 槽中的当前值。标记和释放也按同一个标记区分两类引用。

TypedArray 使用六个等宽专用 opcode。训练放在原慢分支中的非内联函数。类型改变时恢复普通 opcode，并在该函数已有的四字节对齐空隙中记一个按 PC 哈希的禁止重训位。碰撞只会让同一函数的一些其它位点保留通用执行。普通密集数组的快路使用原有处理。字节码保存时还原六种专用 opcode。

INIT_FREE 删除未被命中路径读取的 initial shape 持有，保留构造身份、原型、最终布局和字段资格检查。写入版使用独立 32 B 记录，并复用原型 epoch。空记录在普通查找成功后可学习稳定布局上的自有可写字段。已学习的新增转换保留，同时可用其目标布局命中已存在字段的覆写。六个 TypedArray opcode 用尽了可用值，写入版复用 `put_field_shared` 的操作数最高位，区分旁表编号和原有的读缓存距离。准备阶段保证距离不占该位。可移植字节码保存时恢复 `put_field` 与 atom。

在本目录复现：

```sh
python3 build_ortho.py release aligned
python3 run_ortho.py validate
python3 run_ortho.py main
python3 run_ortho.py aligned
python3 build_ortho.py counts sanitize
python3 run_ortho.py validate-counts
python3 run_ortho.py sanitize
python3 run_ortho.py counts
python3 run_ortho.py report
```

主目录的 `results.md`、`octane.csv`、`sunspider.csv` 包含默认编译结果。对齐实验同样跑两个全集，记录在 `aligned/`，与该批对齐的 SPARSE 比较。两者使用完全相同的源码和各自对应的编译参数。对齐实验只检验耗时差对这组编译选项是否敏感。

Release 调试信息中的结构大小（B）如下。原型记录和写位置旁表另行分配。

| 版本 | JSShape | JSObject | ReadICSite | JSFunctionBytecode | FullPlan |
|---|---:|---:|---:|---:|---:|
| SPARSE | 56 | 64 | 24 | 160 | 96 |
| ORTHO_3 | 56 | 64 | 24 | 160 | 96 |
| ORTHO_3_INIT | 56 | 64 | 24 | 160 | 88 |
| ORTHO_3_STORE | 56 | 64 | 24 | 176 | 88 |

各版本目录保存独立补丁、原始验证记录、计时、统计和构建哈希。计数与 ASan/UBSan 构建独立于 Release，耗时不进入正式比较。

## 本轮结果

默认编译下，写入版是唯一两套几何平均耗时都下降的组合。相对 SPARSE，Octane 下降 1.12%，SunSpider 下降 0.30%。相对直接父版 ORTHO_3_INIT，分别下降 1.54% 和 1.10%。

- Tree 从 ORTHO_3 的 7.5821 ms/Run 降至 ORTHO_3_INIT 的 3.9609 ms/Run。独立诊断中，构造计划命中从 5,678,908 增至 10,769,918，新增覆盖全部能用构造原型链票据。写入版保住了这组构造计数。
- 写入版 RayTrace 有 16,034,244 次新增直写和 149,497 次直接覆写，耗时比 SPARSE 低 5.33%。Richards 有 33,773,548 次直接覆写。nbody 有 43,202,432 次写 IC 入口，其中 337,500 次直接覆写，占 0.78%，耗时比 SPARSE 高 10.21%。
- 合包的 Mandreel 有 15,278,611 次专用 TypedArray 读取，按类型退回的计数为零，耗时仍高 4.78%。NavierStokes 和 bitops-nsieve-bits 的专用 TypedArray 读写命中均为零。
- 对齐批次 ORTHO_3_INIT 的 Octane 和 SunSpider 分别比该批 SPARSE 快 1.39% 和 1.99%。NavierStokes 的差距从默认批次的 +12.12% 缩到 +2.82%，bitops-nsieve-bits 仍为 +11.58%。这组数据表明部分耗时差对对齐选项敏感。两个批次各只有一轮，无法拆出代码布局与其它运行差异各占多少。

三版均通过定向语义对照、字节码保存与 ROM 加载、ASan/UBSan 和独立计数验证。
