# 属性读取融合：本轮结论

**开启融合后，Octane GM 变化 -3.00%，5/5 轮更快；SunSpider 变化 -0.14%。** 三版每项各五个新进程，645 个正式计时全部通过原校验；另跑 129 个独立计数进程。

```js
function ownRead(o) { return o.x; }
```
```text
A:        0 get_arg0     1 get_field x                6 return
SPARSE:   0 v6_get_arg0  1 get_field_rdi x IC[0] delta=6  6 return
NO_FUSE:  0 get_arg0     1 get_field_rdi x IC[0] delta=6  6 return
```

冻结 SPARSE 的融合命中分支如下（省略对象与 shape 守卫）：

```c
ReadICSite *site = (ReadICSite *)(pc + 1 + get_u32(pc + 1));
*sp++ = JS_DupValue(ctx, object->prop[site->prop_offset].u.value);
pc += 5;
```

两版读 IC 都能按槽号取当前值。融合直接压入字段值，不先压入对象；因此少了临时对象引用的增减，以及后一条读指令的分派。NO_FUSE 只取消准备阶段的 arg0/loc0 前缀改写，其余优化保留。

|项目|每 Run 融合命中|命中 / A 总分派|SPARSE / NO_FUSE 耗时|
|---|---:|---:|---:|
|Richards|89,504|9.32%|-19.12%|
|DeltaBlue|136,943|10.12%|-11.13%|
|EarleyBoyer.Boyer|753,731|4.46%|-3.48%|

主力是 loc0：Richards 的融合命中中约 93.4% 来自 loc0，DeltaBlue 约 97.1%。两项分别 5/5、5/5 对更快；string-tagcloud 的分派归一化比例 2.90%，耗时 -0.60%，3/5 对更快。次数不能直接换算成时间上限。

42/43 项中，NO_FUSE 多出的总分派恰好等于融合命中数；crypto-aes 使用当前时间生成 nonce，另保留其 2,871 次分派差值。最大回退：RegExp +0.66%（融合命中 0 次）；bitops-bits-in-byte +5.03%（融合命中 0 次）。额外零融合整数循环变化 +0.79%，不能把小时间差全归到融合。

SPARSE 相比本批 A：Octane -8.09%、SunSpider -3.77%，这是整版收益。正式 N、校验、首次 Run 和原计时边界保留；Octane 为 14 suite 分层 GM，SunSpider 为 26 项等权 GM。硬件采样不可用，未填写耗时占比。

[完整时间表与计数入口](README.md) · [arg0/loc0 分行表](analysis/fusion_by_prefix.csv) · [真实字节码和 C 源码](implementation.md) · [复现命令](commands.md)
