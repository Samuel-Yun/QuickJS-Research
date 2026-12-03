# ORTHO 上的父子构造计划

`ORTHO_INIT_NEST` 从 `ORTHO_3_INIT` 派生，`ORTHO_STORE_NEST` 从 `ORTHO_3_STORE` 派生。两个父版按原构建 manifest 验证。两种旧模板的识别器取自已归档的 `NEST_COMBINED`，核对其原始文件哈希。补丁相对于各自父版。

- 每个 `new` 位点用 kind 和一个指针保存当前计划。FullPlan 仍走原有 fast path，数值和组成父子对象两种计划进入外置的专用函数。不同构造器可以先后在同一个位点替换计划。
- 同一目标已经证明不符合直接构造模板和 wrapper 模板时，负命中直接转普通构造。原型、实参类型、GC 预算等运行时失败不记作负例。扩展识别严格按 0、2、3 实参剪枝。
- 原型票据绑定结构版本和已查到的属性槽。版本命中后直接读取 `initialize` 和 `apply` 的当前值并验身份。仍检查 wrapper 当前的 `prototype` 和父计划中的实际子绑定。失效后重新解析，成功才更新票据。子计划只验证一次，再按原顺序分配两个新对象。快速分配前保留原有中断、栈和 GC 预算条件。
- 带写入 IC 的版本在准备阶段跳过两个构造识别器能识别的初始化体，让原来的 `put_field` 保留。两个版本都移除了原嵌套实验的环境开关。

默认编译批次包含 SPARSE、ORTHO_3_STORE 和两个候选。CPU 2、原输入与 N、原校验、C locale、Asia/Shanghai、首次 Run 计入。每版每项一个独立进程，轮换先后。Octane 按 14 suite 分层等权，SunSpider 按 26 项等权。

四相位用 `JS_CallInternal` 起始地址模 64 的 0、16、32、48。默认编译测量计入其对应相位，其余相位另轮换测一次。SPARSE 和 ORTHO_3_STORE 的非默认相位复用上一轮已校验的二进制并重新计时。四相位的 A 分母来自既有四相位基线。相位结果用于检查布局敏感性。

```sh
python3 build_nest.py release counts
python3 run_nest.py validate validate-counts release
python3 build_nest.py sanitize
python3 run_nest.py validate-sanitize counts
python3 build_nest.py phases
python3 run_nest.py phases
```

默认结果在 `results.md`、`octane.csv` 和 `sunspider.csv`。独立计数和单独的 ASan/UBSan 构建不参与计时。四相位原始记录及汇总保存在 `phases/`。

## 本轮结果

| 版本 | 默认 Octane GM | 默认 SunSpider GM | 四相位 Octane GM | 四相位 SunSpider GM |
|---|---:|---:|---:|---:|
| SPARSE | 47.3217 | 11.8628 | 47.7084 | 12.0641 |
| ORTHO_3_STORE | 46.8931 | 11.8242 | 47.4848 | 12.0062 |
| ORTHO_INIT_NEST | 44.0723（−6.87%） | 11.9470（+0.71%） | 44.2574（−7.23%） | 11.9605（−0.86%） |
| ORTHO_STORE_NEST | 44.1913（−6.62%） | 12.1095（+2.08%） | 44.0184（−7.73%） | 11.9957（−0.57%） |

耗时为 ms/Run。括号相对同一编译口径的本轮 SPARSE。四相位先按项目取中位数，再计算套件 GM。688 条计时含 172 条默认二进制记录，覆盖 43 个项目、4 个版本和 4 个相位。16 个二进制的哈希、逐项 N 和结果汇总经核对。四相位表里的 A 和 NEST_COMBINED 使用历史四相位数据。

四相位下，RayTrace 从 SPARSE 的 27.4872 降到两版的 10.8378 和 10.4398。独立计数中两版各命中 1,950,966 次父计划，其中 1,524,731 次直接执行了子计划。Tree 两版均快约 48%，且保留了 10,769,918 次普通构造计划命中。crypto-aes 的负缓存挡住了 2,617,970 次重复判型，两版耗时仍比 SPARSE 高 3.53% 和 2.08%。带写入 IC 的版本在 access-nbody 上慢 8.87%，无写入 IC 的版本快 0.61%。

默认编译下 ORTHO_INIT_NEST 的两套 GM 都低于另一候选。四相位下 ORTHO_STORE_NEST 的 Octane GM 最低，ORTHO_INIT_NEST 的 SunSpider GM 最低。两版均通过语义对照、字节码保存和 ROM 加载、ASan/UBSan。FourSite 和 FullPlan 分别保持 32 B 和 88 B。独立计数见 [mechanisms.md](mechanisms.md)，两套逐项表见 [默认编译](results.md) 和 [四相位](phases/results.md)。
