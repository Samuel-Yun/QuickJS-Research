# 外置数组索引慢路径

新候选 `TYPED_EVAL_LAZY_v4` 直接由 `TYPED_EVAL_LAZY_v3` 派生。冻结对照为 `ORTHO_INIT_NEST`。构建核对上一轮源文件的 SHA-256、GCC 15.2.0 和原构建参数。

- 普通索引读在原慢分支调用 `js_get_array_el_slow`。TypedArray 训练、扩展类型读和普通属性读取都在该函数内。成功读、异常和栈清理沿用解释器原有收尾。
- 普通索引写的慢分支调用 `js_put_array_el_slow`，由它完成 TypedArray 训练、快写或普通写，再走原有的统一释放、退栈和异常出口。删除了旧版在解释器里单独处理扩展快写的入口和 dispatch。
- 两个外置函数借用现有 VM 栈上的实参，通用属性操作前才更新当前 PC。TypedArray 快路只消费无引用计数的整数索引及数值，通用属性操作沿用已有所有权规则。专用 TypedArray 指令、延迟准备、普通稠密数组快路和命名属性 IC 保留原设计。

## Release 反汇编

| 版本 | JS_CallInternal 固定栈保留 | 指令数 | 跳转指令数 |
|---|---:|---:|---:|
| ORTHO_INIT_NEST | 0x288 | 10,745 | 1,710 |
| TYPED_EVAL_LAZY_v3 | 0x288 | 10,762 | 1,715 |
| TYPED_EVAL_LAZY_v4 | 0x288 | 10,681 | 1,702 |

这里统计反汇编中整个函数的静态指令。实际调用点和函数序言在 `assembly.md`。

14 个定向项目中，v3 与 v4 的新增类型读写、原有专用指令命中和延迟准备计数逐项相同。NavierStokes、access-nbody、math-partial-sums 和 crypto-aes 的这五个计数均为零。Mandreel 的新增类型快读写为 41,377,265 次，zlib 为 113,189,685 次。Release 与计数语义对照、字节码/ROM、求值顺序和异常、ASan/UBSan 均通过。

## 复现

```sh
python3 build_outline.py release counts
python3 run_outline.py assembly verify verify-counts counts
python3 build_outline.py sanitize --label TYPED_EVAL_LAZY_v4
python3 run_outline.py verify-sanitize default build-phases phases
```

三版固定 CPU 2，用原输入、N、校验和首次 Run 规则同批轮换。默认全集作为实际相位纳入一次，另外三种相位各跑完整套件。四相位统计对每项取中位数，再计算 Octane 分层等权 GM 和 SunSpider 等权 GM。独立计数使用同样的 Run 区间，并核对 v3 与 v4 的 TypedArray 快路及延迟准备次数。

默认与四相位逐项结果分别在 `results.md` 和 `phases/results.md`。原始进程记录在各版 `release/samples.json` 与 `phases/raw.jsonl`。本轮还保留 `phases/sunspider_sensitivity.json`，按相同口径核对去掉 access-nbody 后的变化。

## 默认编译结果

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.1757 | 12.0049 |
| TYPED_EVAL_LAZY_v3 | 43.7821（−0.89%） | 11.9935（−0.10%） |
| TYPED_EVAL_LAZY_v4 | 43.9670（+0.42%） | 12.0748（+0.59%） |

单位为 ms/Run，括号相对各自的直接父版。各版本只换了对应的候选源码。

## 四相位结果

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.2927 | 11.9567 |
| TYPED_EVAL_LAZY_v3 | 43.7415（−1.24%） | 11.9819（+0.21%） |
| TYPED_EVAL_LAZY_v4 | 43.7987（+0.13%） | 12.0038（+0.18%） |

v4 相对冻结父版 Octane 快 1.12%，SunSpider 慢 0.39%。v4 与 v3 同批四相位对照，两套 GM 都是两快两慢。Octane 的 Mandreel、zlib 和两个 CodeLoad 仍比冻结父版快，依次为 −8.93%、−5.71%、−1.74% 和 −0.39%。

- 相对 v3，NavierStokes、3d-raytrace、math-partial-sums、crypto-aes 的四相位中位数分别减少 2.41%、1.29%、3.48%、2.04%，各自四个相位都更快。
- access-nbody 相对 v3 减少 1.15%，两快两慢。相对冻结父版四个相位都慢，中位数慢 5.39%。bitops-bits-in-byte 相对 v3 慢 5.48%，四个相位都慢。
- 去掉 access-nbody 后，剩余 25 项相对冻结父版的 GM 由 v3 的 −0.04% 变为 v4 的 +0.20%。因此 v4 的回退还有一半左右来自其它项目。保留 v4 实验，默认版仍使用 ORTHO_INIT_NEST。

date-format-xparb 的冻结父版默认相位为 19.5387 ms/Run，另外三个相位在 17.2 ms/Run 附近。记录原样纳入默认结果，四相位沿用逐项中位数。

正式记录共 516 条，含 129 条默认相位记录。所有项目、N、版本和相位组合齐全，12 个测量二进制哈希与清单一致。
