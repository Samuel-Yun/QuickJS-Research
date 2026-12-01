# QuickJS IC 修正版同批筛选

五个独立构建都从仓库 manifest 校验过的冻结 SPARSE（06aada4）生成。实验所在 myx 为 09e10a853。原始用例、N、校验和 Setup/Run 边界沿用仓库。Intel Core i9-14900，x86-64，GCC 15.2.0。固定 CPU 2，C locale，Asia/Shanghai。每个测试项轮换五个版本的顺序，每版一个新进程，首次 Run 计入。Octane 按 14 个 suite 分层等权，SunSpider 按 26 项等权。表中负数表示耗时下降。

| 版本 | 实际改动 |
|---|---|
| SPARSE | 冻结源代码，当场重测 |
| TYPED_ONLY | Uint8Array、Int32Array、Float64Array 各自有单字节读写指令。普通密集数组快路沿用原处理。只在普通索引的慢分支训练，直接写入私有字节码。专用入口遇到其它类型、越界或需转换的右值时按原指令执行，保留已学类型。持久化时恢复原 opcode。 |
| PTR_MRU24 | 自有读的副槽与原型 holder 共用指针字段。两个偏移各用 16 bit，过大偏移走原查找。读记录 24 B，JSShape 56 B。两槽各自保活，命中副槽时交换现有引用和偏移，引用计数不动。融合只看主槽。 |
| PROTO_SLIM | keep=1 的继承读持有接收者 shape 和持有属性的对象，记录属性桶版本，读取当前槽值。继承位点按需申请 16 B 记录。构造仍查当前 prototype，原型链检查可共用总版本。每运行时有 260 B 版本数组及总版本，实际结构体还含对齐填充。 |
| STORE_PTR | 仅普通 put_field 改写为写点专用入口。32 B 记录持有转换源与目标 shape。目标 shape 上已存在的可写自有字段就地覆写，不检查原型。新增仍要通过普通对象、可扩展性、原型版本和容量守卫。其它情况先试原有的自有字段快路，然后照旧执行字段赋值。 |

偏移使用 `UINT16_MAX` 标记原型记录，避免写入把继承属性当成自有字段。指针交换没有引用计数操作，仍有缓存记录写入。版本计数饱和后保持禁用状态。Release 的调试信息确认 SPARSE、PTR_MRU24、PROTO_SLIM 和 STORE_PTR 均为 JSShape 56 B、JSObject 64 B、ReadICSite 24 B、FullPlan 96 B。原型版和写入版各自带独立失效逻辑，两者没有合并。

在本目录执行：

```sh
python3 build_refine.py release counts
python3 run_refine.py validate
python3 run_refine.py validate-counts
python3 run_refine.py release
python3 run_refine.py counts
python3 run_refine.py report
python3 build_refine.py sanitize
python3 run_refine.py sanitize
```

`*/NAME.patch` 为相对冻结 SPARSE 的独立补丁。各版本 `builds/*.json` 记录构建命令、编译器、源文件和二进制哈希。`*/release/` 保存每项的原始输出。`*/counts/` 是另编的诊断版，耗时不用作性能数据。`octane.csv`、`sunspider.csv` 和 `results.md` 保存完整逐项对照。

四版均通过定向语义差分、可移植字节码与 ROM 加载，以及 ASan/UBSan 检查。检查使用独立进程，不进入正式计时。

## 本轮结果

- **TYPED_ONLY** 的 Gameboy 和 zlib 分别快 9.10% 和 7.08%，对应 2,970 万和 1.36 亿次专用读取。NavierStokes、access-fannkuch、bitops-nsieve-bits 的训练和命中计数都为零，三项仍分别慢 7.95%、3.50%、10.05%。Mandreel 有 1,528 万次专用读，耗时仍上升 2.65%。
- **PTR_MRU24** 在 DeltaBlue 保住 SPARSE 的 7,011 万次融合命中。Splay 有 1,814 万次副槽命中，普通查找回退从 1,912 万次降至 98 万次，耗时下降 1.94%。
- **PROTO_SLIM** 的 Richards、DeltaBlue 分别快 5.87%、7.32%。诊断中 DeltaBlue 的原型读命中从 3,967 万次增至 5,431 万次，Boyer 有 821 万次构造链检查票据命中。SunSpider 整体仍慢 1.35%。
- **STORE_PTR** 的 RayTrace 有 1,603 万次转换命中，耗时下降 5.02%。Tree 耗时下降 21.13%，但独立诊断只记录到 254 次转换命中和零次本站目标布局覆写，单轮差距无法归给这两条快路。nbody 有约 4,320 万次写 IC 入口，目标布局覆写命中为零，耗时上升 8.46%。

诊断表中的 `ref_*` 因版本而异。TypedArray 版的三个字段表示训练、读取、直写。双槽版的 `ref_side` 是副槽命中与提升，`ref_fill` 是自有双槽填充。原型版的 `ref_hit`、`ref_fill`、`ref_ticket` 分别是原型读命中、原型记录填充和构造链票据命中。写入版的 `ic_hit` 仅计新增转换，`ref_hit` 仅计目标布局覆写，`ic_fallback` 计进入通用写入的次数。
