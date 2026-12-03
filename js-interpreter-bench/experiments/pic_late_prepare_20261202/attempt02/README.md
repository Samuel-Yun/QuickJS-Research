# TypedArray 修复和三条独立 MRU 补丁

父版为上一批的 `ORTHO_INIT_NEST`。重新构建时校验全部父版源文件的哈希。三个 MRU 候选分别从 `TYPED_LAZY_v2` 派生，补丁可以各自应用在 v2 上。

| 版本 | 改动 |
|---|---|
| TYPED_LAZY_v2 | 恢复 Uint8、Int32、Float64 的六个内联读写指令。新增五种类型在普通索引指令原来训练 IC 的分支里直接读写。延迟准备沿用 v1。 |
| PROTO_MRU | 原型读仍有四槽。副槽命中就把接收者 shape、holder 和字段偏移交换到主槽。保留原 `get_field2_rdi`，没有方法读取融合。 |
| OWN_MRU | 外置自有读命中就把 shape 和偏移换回主槽。主槽命中清除未升级位点的连续失配次数，包括融合命中。 |
| WRITE_MRU | 原有写入快路加按需副槽。主、副槽均为自有字段覆写时，副槽命中先换主，再写入。新增属性转换仍走原有守卫和处理顺序。 |

TypedArray 的 1 字节 opcode 共 256 个编码值，本版保留原来的 opcode 表。已有三个类型首次遇到时仍训练专用 opcode，后续沿用内联指令。新五类不改写 opcode，稠密普通数组的快路没有进入外置函数。非数值、越界和有转换副作用的情况沿原语义执行。

读记录保持 24 B。原型扩展记录按需从 16 B 增至 88 B，自有读扩展按需分配 88 B。写记录 40 B，副槽按需再分配 40 B。三处交换转移记录已有的引用，交换本身没有 shape 或 holder 的引用计数操作。自有读主槽增加一次检查，只在记录了未升级失配次数时写回。

## 复现

```sh
python3 build_v2.py release --label ORTHO_INIT_NEST --label TYPED_LAZY_v2
python3 run_v2.py zlib-probe
python3 build_v2.py release
python3 run_v2.py verify full
python3 build_v2.py counts sanitize
python3 run_v2.py verify-counts verify-sanitize counts
python3 phase_v2.py build run
```

默认编译使用 CPU 2，五个版本逐项轮换，每版每项一个新进程。初始 zlib 检查按 v1、父版、v2 的顺序执行，父版和 v2 的这两条记录纳入默认批次。Octane 有 17 项，按 14 suite 分层等权；SunSpider 有 26 项，等权计算耗时几何平均。输入、校验、N 和首次 Run 计入口径沿用上一轮。四相位只复测列出的靶点。

逐项计时在 `results.md`、`octane.csv`、`sunspider.csv`。各版本 `release` 下留存正式原始记录。`counts.csv` 和各版本 `counts` 下的诊断建构数据单独保存。`phases/results.md` 和 `phases/raw.jsonl` 记录四相位结果和额外进程输出。

## 默认编译结果

| 版本 | Octane GM | SunSpider GM | Octane 相对 v2 | SunSpider 相对 v2 |
|---|---:|---:|---:|---:|
| ORTHO_INIT_NEST | 44.3099 | 11.9588 | | |
| TYPED_LAZY_v2 | 44.2855 | 11.9875 | | |
| PROTO_MRU | 43.9889 | 11.9708 | −0.67% | −0.14% |
| OWN_MRU | 44.1145 | 11.9942 | −0.39% | +0.06% |
| WRITE_MRU | 44.1401 | 11.9879 | −0.33% | +0.00% |

单位为 ms/Run。v2 相对最初父版的 Octane GM 减少 0.06%，SunSpider GM 增加 0.24%。同批 zlib 从 v1 的 5060.93 ms/Run 降到 v2 的 4479.67，最初父版为 4720.38。v2 的 Typescript 比最初父版慢 4.37%。原型版在两个套件的 GM 都是本批补丁中最低。

## 机制计数

- v2 的 zlib 有 170,253,237 次专用指令命中。其中 Int32 专用指令执行 146,763,198 次，Uint8 专用指令执行 23,490,039 次。另有 113,189,685 次新增类型快读写。Mandreel 的新增类型快读写合计 41,377,265 次。
- PROTO_MRU 的 DeltaBlue 副槽命中 1,154,453 次。上轮带方法融合的原型 PIC 为 8,564,694 次。本轮同时去掉了融合和加入主槽提升，这两份计数用于说明外置槽使用量的变化。
- OWN_MRU 的 access-nbody 清除连续失配计数 5,544 次，外置槽升级和命中均为 0。Typescript 升级 155 次、外置槽命中 2,590,812 次，普通自有读回退从 2,693,481 次降到 939,587 次。两项的默认耗时相对 v2 分别变化 −4.39% 和 +3.19%。
- WRITE_MRU 的 access-nbody 有 43,202,350 次写 IC 入口，其中 1,778 次副槽命中，1,524 次换主。上轮叠加版的副槽命中为 42,862,754 次。副槽使用量下降后，该项的默认耗时仍比 v2 慢 7.89%。access-binary-trees 只有 255 次进入写 IC，副槽命中数为 0。

## 四相位结果

- v2 的 zlib 中位数比 v1 快 9.85%，比 ORTHO_INIT_NEST 快 4.83%。Mandreel 和 CodeLoad.Closure 比 ORTHO_INIT_NEST 分别快 7.25% 和 2.23%。这四组对照均为四种布局全快。
- PROTO_MRU 相对 v2 的 Gameboy 中位数快 0.77%，四种布局都快。Richards 慢 1.93%，四种布局都慢。DeltaBlue 快 0.37%，两快两慢。
- OWN_MRU 相对 v2 的 access-nbody 快 2.12%，四种布局都快。Typescript 慢 2.48%，四种布局都慢。
- WRITE_MRU 相对 v2 的 access-nbody 慢 6.99%，四种布局都慢。Typescript 快 1.18%，四种布局都快。access-binary-trees 快 2.69%，该项目的写副槽零命中。

四个候选均通过 Release 语义对照、字节码保存和读取、独立计数检查及 ASan/UBSan。保留 v2 作为三条独立补丁的实验底座。默认版继续使用 ORTHO_INIT_NEST。
