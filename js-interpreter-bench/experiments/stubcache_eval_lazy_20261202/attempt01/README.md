# eval 延迟准备和 Runtime 共享读缓存

以冻结的 `ORTHO_INIT_NEST` 为实测父版。构建脚本核对所有父版源文件的 SHA-256、GCC 15.2.0 和 Make 参数，并核对上一轮 `TYPED_LAZY_v2` 的源码清单。这两个候选按顺序派生，原实验目录保留。

| 版本 | 实现 |
|---|---|
| TYPED_EVAL_LAZY | 完整继承 v2 的 TypedArray 实现。按照父版的编译器祖先链识别直接或间接 eval，只有普通 eval 来源函数使用第二次安全入口的准备规则。静态、模块、生成器和异步函数恢复原有准备时机。反序列化沿用父版的 eager 处理。 |
| STUBCACHE_V8 | 原有主槽、次槽和融合命中路径沿用 TYPED_EVAL_LAZY。在两种字段读取的常规查找前探查 Runtime 表。命中直接取当前值或返回 undefined，位点记录不变。 |

每个 Runtime 按 `((shape >> 6) ^ atom) & 2047` 直接访问一个槽，命中还比较完整键。一个槽 32 B，共 65,536 B。回收 atom 的代际表额外用 512 B，Runtime 里还有一个 8 B 指针。分配失败时照常执行。shape 的反向链头占用原有 padding。编译断言核对 JSShape 为 56 B、ReadICSite 为 24 B、ProtoRead 为 16 B。没有新增 opcode。

共享表思路与缺失属性动作参考仓库已归档的 V8 `src/ic/stub-cache.h` 和 `src/ic/handler-configuration.cc`。V8 参考提交是 `aa8cf1f0c2c182ad3bee43a3c90f4567a1aa8b42`。这里的弱引用、表布局、直接映射以及 QuickJS 失效钩子为本实验实现。

## 弱引用失效

- 表项在接收者 shape 上串成索引链。冲突时单槽摘除，shape 取消哈希、搬移或释放前摘除它的所有槽。新建或克隆 shape 的链头为空。查表只访问一个桶。清理一个 shape 的成本取决于它占用的槽数。
- 自有数据项的属性名由接收者的 shape 保活。原型项和缺失项同时核对原有原型 epoch 与独立的 atom 回收代际。动态 atom 的编号在放回空闲表前使旧代际失效。代际饱和后拒绝该桶相关项，避免回绕命中。所有表项都不增减 atom、shape 或 holder 的引用计数。
- 原型链整条通过普通对象、非 exotic、已作为原型使用的检查后才能登记。活的接收者 shape 通过原有原型链间接持有 holder。原型字段增删、描述符或链路变化使旧 epoch 失效；覆盖普通字段值则继续从 holder 槽取实时值。GC 阶段停用探测和登记。Runtime 销毁先关闭缓存并清掉链头。
- 正常查找成功后先复制返回值和登记二级表，再走现有一级学习。一级学习释放旧引用时可能触发原生回调。二级表命中复用原有栈收尾，并且不发布一级记录。这个规则包含还没有一级记录的冷位点。

## 复现

```sh
python3 build_stub.py release
python3 run_stub.py verify full
python3 build_stub.py counts sanitize
python3 run_stub.py verify-counts verify-sanitize counts
```

正式计时使用 CPU 2、Asia/Shanghai、C locale、原 N 和输入校验，三个版本逐项轮换。每项每版一个新进程。Octane 17 项按 14 suite 分层等权，SunSpider 26 项等权。计数构建只在选定工作负载的原 Run 区间统计。测试覆盖 eval 的实际字节码准备时机、同一个 shape 的多个登记项、冲突、atom 编号复用、活值覆盖、原型变化、getter、Proxy、GC 和保存/加载。

逐项结果在 `results.md`、`octane.csv`、`sunspider.csv`。各版本的 `release/samples.json` 保存原始进程记录。`counts.csv` 保存独立计数。两个补丁以各自直接父版为基准。

## 默认编译结果

| 版本 | Octane GM | SunSpider GM | Octane 相对直接父版 | SunSpider 相对直接父版 |
|---|---:|---:|---:|---:|
| ORTHO_INIT_NEST | 43.9796 | 11.9610 | | |
| TYPED_EVAL_LAZY | 44.0095 | 11.9839 | +0.07% | +0.19% |
| STUBCACHE_V8 | 47.7119 | 12.2250 | +8.41% | +2.01% |

单位为 ms/Run。TYPED_EVAL_LAZY 保留了 Mandreel、zlib 和两个 CodeLoad 表项的局部收益。Typescript 本批相对 ORTHO_INIT_NEST 慢 1.23%，上一批 v2 与父版的差距为 4.37%。这是跨批对照。本轮直接证据是静态函数重新在编译期准备，以及同批的单轮耗时。

## 机制证据

- Typescript 在 TYPED_EVAL_LAZY 的正式工作量里发生 0 次延迟准备，上一批 v2 是 636 次。CodeLoad.JQuery 本轮仍发生 16,896 次延迟准备。
- Richards 的二级表命中 110,133,239 次，其中 104,426,496 次来自一级记录为空的位点。两种 v6 融合命中合计由 91,652,057 次降至 27,633,652 次。这个结果和 C 测试一致。C 测试先让一个位点登记二级表，随后确认另一个位点从表里读到值后仍为空。
- Typescript 的二级表缺失命中为 69,971 次，PdfJS 为 66,338 次。两项的大部分二级收益机会来自实际存在的字段。诊断表覆盖 12 个 STUBCACHE_V8 项目，按命中除以实际探查次数取二级表命中率。
- 默认编译中，STUBCACHE_V8 相对直接父版的 DeltaBlue、Richards、RayTrace 分别慢 28.74%、26.25%、24.65%。一级空位点反复经过原指令分派和二级探查，这是计数确认的一处实际路径变化。报告保留两个独立补丁，默认版本仍用 ORTHO_INIT_NEST。

两版通过 Release 差分、字节码和 ROM 往返、弱表生命周期检查及 ASan/UBSan。正式成绩只使用未插桩 Release 的单轮记录。
