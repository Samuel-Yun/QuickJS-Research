# 按值返回和共享缓存采样回退

本轮为默认与四相位构建重用冻结的 `ORTHO_INIT_NEST`，核对上一轮三版的 Release 源码清单、GCC 15.2.0 和构建参数。旧实验目录保留。

| 版本 | 改动 |
|---|---|
| TYPED_EVAL_LAZY_v3 | `typed_get_extra` 按值返回 `JSValue`。正常结果走原读完成分支，`JS_UNINITIALIZED` 走普通查找。TypedArray 的其它逻辑和 eval 准备策略沿用旧版。 |
| STUBCACHE_V8_v3 | 同样改 TypedArray 的返回路径，并让 `stub_cache_probe` 按值返回。共享表每 32 次通过接收者资格检查的探查，有一次直接走原慢查找和一级更新。 |

采样计数是每个 Runtime 一个 `uint32_t`。它在探查入口更新，二级表项和一级位点记录没有因为二级命中发生交换。周期是 Runtime 的探查总次数；一个位点与其他位点交错运行时，可以超过 32 次才分到一次采样。返回的 `JS_UNDEFINED` 仍表示缺失命中。一级满槽门禁、原有 shape/atom/holder 失效规则和融合命中分支继续使用原实现。缓存分配因 4 B 计数和对齐从 66,048 B 增至 66,056 B。

## 汇编与定向验证

| 版本 | `JS_CallInternal` 固定栈保留 |
|---|---:|
| ORTHO_INIT_NEST | 0x288 |
| TYPED_EVAL_LAZY | 0x298 |
| STUBCACHE_V8_v2 | 0x2b8 |
| TYPED_EVAL_LAZY_v3 | 0x288 |
| STUBCACHE_V8_v3 | 0x288 |

`assembly.md` 保留实际的函数序言和调用点。新版本从返回寄存器检查 `JS_UNINITIALIZED`，无需把解释器的 `val` 地址传给两个外置助手。函数固定栈保留大小支持这一变化，但无法表示整个解释器的全部寄存器分配。

内部测试让单个位点先填满一级，再用第三种固定布局触发 L2。前 31 次读保持原有一级记录，第 32 次采样回退后更新主槽，后续 64 次读的探查计数保持不变。测试覆盖缺失、原型和自有属性，以及上一轮的生命周期和序列化验证。

| 项目 | v2 探查 | v3 探查 | v3 采样回退 |
|---|---:|---:|---:|
| access-nbody | 131,421,229 | 164,286 | 5,133 |
| Richards | 5,706,746 | 4,685,833 | 146,432 |
| DeltaBlue | 9,574,254 | 1,163,099 | 36,346 |
| RayTrace | 466,022 | 556,772 | 17,399 |
| Typescript | 4,705,569 | 3,104,189 | 97,005 |

`access-nbody` 少了 99.875% 的探查。`Typescript` 的 v6 融合完成次数由 12,268,205 升至 12,701,501，同时按名查找计数由 86,988 升至 186,529。后者包含采样后重走查找的成本。v3 的采样回退计数按运行期合格探查核对为每 32 次一次。

## 复现

```sh
python3 build_v3.py release counts
python3 run_v3.py assembly verify verify-counts counts
python3 build_v3.py sanitize
python3 run_v3.py verify-sanitize default build-phases phases
```

正式计时固定 CPU 2，三版同批轮换，沿用原输入、N、校验和首次 Run 规则。默认编译全集在四相位中按各版实际地址纳入一次。每项每版每相位一个新进程。四相位 GM 先求每项中位数，再按套件规则汇总。机制计数单独测量。

逐项结果分别写入 `results.md` 和 `phases/results.md`，各版 `release/samples.json` 与 `phases/raw.jsonl` 留存原始记录。`counts.csv` 对照本批与上一轮的计数。补丁分别以各自上一版为基准。

## 默认编译全集

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.0329 | 11.9580 |
| TYPED_EVAL_LAZY_v3 | 43.6830（−0.79%） | 11.9765（+0.15%） |
| STUBCACHE_V8_v3 | 44.0983（+0.95%） | 12.2645（+2.40%） |

单位为 ms/Run，括号相对各自的直接父版。两版均通过 Release 和计数语义对照、保存/加载、ROM、内部生命周期检查及 ASan/UBSan。

## 四相位全集

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.2679 | 11.9480 |
| TYPED_EVAL_LAZY_v3 | 43.6979（−1.29%） | 11.9789（+0.26%） |
| STUBCACHE_V8_v3 | 44.0997（+0.92%） | 12.1313（+1.27%） |

TYPED_EVAL_LAZY_v3 的 Octane GM 在四种布局下均更低，SunSpider GM 在四种布局下均略高。NavierStokes 四种布局仍慢，逐项中位数从 44.0291 增到 45.5442（+3.44%）。固定栈保留恢复不足以消除这一项的回退。

STUBCACHE_V8_v3 两套 GM 在四种布局下均高于直接父版。access-nbody 的四相位中位数是 12.1743 ms/Run，上轮 v2 为 13.9398 ms/Run（跨批下降 12.66%）。本批直接父版为 11.3307 ms/Run，v3 仍慢 7.45%。Richards 相对直接父版变化 −0.17%，DeltaBlue +0.50%，Typescript +2.35%。

默认版保留 ORTHO_INIT_NEST。正式记录共 516 条，含 129 条默认相位记录。全部项目、N、版本和相位组合齐全，12 个二进制哈希与清单一致。
