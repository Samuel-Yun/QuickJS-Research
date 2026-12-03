# 共享读缓存的一级准入线

以 `attempt01` 为源。检查三版的完整 Release 源文件 SHA-256，以及 GCC 15.2.0 和构建参数。新候选的 Release 补丁只有 `GET_READ_IC` 中的一处变化。

```c
if (site->shape && (keep || site->alt.secondary_shape) &&
    stub_cache_probe(ctx, p, atom, &val))
    goto name ## _done;
```

`get_field_rdi` 在自有属性两槽都填过、且当前访问已经过原有主副槽检查后才查共享表。`get_field2_rdi` 只要求一级非空，短路条件会避开原型记录所在的 union 成员。命中共享表照旧不写一级。弱表本身、opcode、记录结构、一级命中和 `v6` 融合处理未修改。

## 复现

```sh
python3 build_gate.py counts release
python3 run_gate.py verify verify-counts counts
python3 build_gate.py sanitize --label STUBCACHE_V8_v2
python3 run_gate.py verify-sanitize default build-phases phases
```

默认批次逐项轮换三个版本。四相位用 `JS_CallInternal` 的入口地址模 64 划分为 0、16、32、48。默认二进制按实际相位计入，另外三个相位各跑一次全集。四相位沿用现有未执行 NOP 填充的方法。父版的非默认相位使用已核对哈希的现有二进制，这一批重新计时。所有正式计时使用 CPU 2、相同的输入、N、校验和首次 Run 计入规则。

默认原始记录在各版 `release/samples.json`。四相位原始记录在 `phases/raw.jsonl`，二进制和相位对应关系由 `phases/manifest.json` 记录。四相位整体结果先对每项取四相位中位数，再算 Octane 的分层 GM 或 SunSpider 的等权 GM。同时保留每相位的 GM 和逐项耗时。

## 计数验证

| 项目 | 旧共享表 v6 融合完成 | 新门禁 v6 融合完成 | TYPED_EVAL_LAZY v6 融合完成 |
|---|---:|---:|---:|
| Richards | 27,633,652 | 91,652,057 | 91,652,057 |
| DeltaBlue | 4,032,918 | 70,114,777 | 70,114,777 |
| RayTrace | 21,536,617 | 37,798,814 | 37,798,814 |
| Typescript | 7,059,926 | 12,268,205 | 12,581,867 |

新候选的 10 个定向项目中，`stub_hits_empty_site` 均为 0。`access-nbody` 仍进行 131,421,229 次 L2 探查，其中 131,419,332 次命中自有字段。原版和新版在该项均无 v6 融合命中。这一项的热路径仍值得单独看耗时。

内部 C 测试先用一个位点登记共享表，再让另一个位点依次填好一级两槽，验证第三种布局命中共享表后，一级记录保持不变。计数脚本另外确认 OWN、PROTO、MISSING 三种二级命中都可触达。

## 默认编译全集

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.0793 | 11.9399 |
| TYPED_EVAL_LAZY | 44.0780 | 12.0141 |
| STUBCACHE_V8_v2 | 44.4376 | 12.3275 |

单位为 ms/Run。三版默认入口都是 m16。STUBCACHE_V8_v2 相比 TYPED_EVAL_LAZY 的变化为 Octane +0.82% 和 SunSpider +2.61%。Release 差分、字节码与 ROM 往返、生命周期以及新候选的 ASan/UBSan 均通过。

## 四相位全集

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.3250 | 11.9553 |
| TYPED_EVAL_LAZY | 44.0918（−0.53%） | 12.0666（+0.93%） |
| STUBCACHE_V8_v2 | 44.4790（+0.88%） | 12.3121（+2.03%） |

括号相对直接父版。STUBCACHE_V8_v2 在两个套件的四个相位里都更慢。逐项四相位中位数里，Richards 快 2.39%，DeltaBlue 慢 0.59%，RayTrace 慢 1.57%，access-nbody 慢 21.57%。门禁修复了三个目标项的融合命中流失，access-nbody 仍有 1.31 亿次 L2 探查。默认版保留 ORTHO_INIT_NEST。

bitops-bitwise-and 和 bitops-3bit-bits-in-byte 随布局翻转。NavierStokes 的 TYPED_EVAL_LAZY 在四个相位均比 ORTHO_INIT_NEST 慢。math-spectral-norm 的 TYPED_EVAL_LAZY 在 m48 有一条 8.5163 ms/Run 记录，其他三个相位为 6.0559、6.3580、6.2509。原始数据保留，统计方式照旧。

最终核对了 516 个不同的套件、项目、版本和相位组合，包含作为 m16 纳入的 129 条默认编译记录。12 个测量二进制哈希与相位清单一致。
