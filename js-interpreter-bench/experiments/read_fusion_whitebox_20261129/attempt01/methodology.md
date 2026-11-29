# 统计与计时口径

源码以 `on_demand_ctor_cache/manifest.json` 为准，逐文件校验 original/modified。冻结方法为 06aada4 的 SPARSE_CTOR_IC。仓库当前提交、编译器、CPU、原始源码哈希见 provenance.json。A / SPARSE 的 Release 源码与冻结包完全相同；NO_FUSE 仅删除 read_ic_prepare.inc 的前缀改写。保留所有 handler，不给热路径添加开关。

## 动态组合与分派

诊断构建在解释器真正取指分派的入口计数。前一条 PC、opcode 和计数区间 epoch 保存在当前 JS_CallInternal 激活的 C 局部变量中；递归不共用，生成器恢复和异常重启时清空前一 PC。只有本次进入 get_field、前一条实际执行的是 get_arg0/get_loc0，且 PC 正好相差 1 字节，才算一次组合。字节码静态相邻但运行时从 goto 直接进入 get_field，不计组合。

A 的“合格组合”按冻结 prepare 的相邻 opcode / 边界条件判定，是可改写前缀的机会数，不是属性具备缓存资格的次数。这个准备规则不排除属性读指令上的分支入口。内存分配失败与大于 UINT32_MAX 的执行镜像会令整个函数保留原指令；A 不实际创建 SPARSE 执行镜像，因此不会模拟内存分配。本批是否出现未改写的普通 get_field，在 SPARSE/NO_FUSE 的 plain_get_field 列直接保留，不能默认它为零。

总分派量包括 Run 循环驱动及其调用的 JS（包括 getter）；C 内置函数内部不产生 JS opcode 分派。不是 CPU 指令数量，也不是耗时。

## Run 边界

诊断脚本只在原起始时钟之后、原 for 循环之前加入 __wb_begin()，在循环之后、结束时钟之前加入 __wb_end()。不计加载、Setup、校验、TearDown，也不清空 Setup 建立的 IC。原脚本的 N、循环、输入和校验不变。正式 Release 始终运行未经这些改动的原脚本。

诊断标记本身的三次字节码分派明确排除：begin 返回后的 drop，以及 end 的 get_var/call0；C 断言校验这三条实际 opcode。开始前的 get_var/call0 发生在计数关闭时，end 返回后的 drop 发生在计数关闭后。开始和结束时钟也在计数区间外。于是计数中包含原循环控制指令，不包含新增标记的指令。全局 marker 是诊断宿主注册的普通 C 函数，没有 JS getter 或副作用。

每版每项另开一个诊断进程，沿用完整 N。CSV 同时给出整区间整数和除以 N 的每 Run 次数。计数版耗时不用于性能结论。

## 读取不能重复算

对于不保留 receiver 的 get_field：

```
逻辑读取数 = 普通 get_field 实际次数 + get_field_rdi handler 进入次数 + 融合命中数
handler own 命中率 = handler own 命中 / handler 进入次数
含融合的 own 快路覆盖 = (handler own 命中 + 融合命中) / 逻辑读取数
```

融合失配不额外算一次读取，真正的读取会进入后面的 handler。每种前缀分别断言：尝试 = 命中 + 失配。handler 断言：进入 = own 命中 + 回退。rdi_own_update 只统计执行 rdi_update 的次数，既可能首次填充，也可能更新已有记录，不把它当成合格读取次数。

get_field2 单列：普通 get_field2 + get_field2_rdi 进入；后者分为 own / direct prototype / 回退，三者之和等于进入次数。分别记录 own 更新和 prototype 更新。普通方法属性读取与后续 call_method 的成本不合并。

没有额外执行属性查找来推断全面的“缓存资格”。这项未测，不用填槽次数代替。get_length / get_array_el / super 读取等不混进这里要求的 get_field/get_field2 两类，但它们的 dispatch 仍计入总分派量。

## 两个分派比例

```
机制计数比例 = SPARSE 两种融合命中之和 / A 总分派
理想组合比例 = A 两种合格组合之和 / A 总分派
```

都不是整项时间的提速上限。前者也不等于 A 与 SPARSE 总分派的差值：SPARSE 还保留了构造 IC 等其他优化，可能跳过整个构造函数及里面的读取。三版的原始动态总数全部保留，不强行要求它们的逻辑读取次数相同。

crypto-aes 还保留了原程序 `var nonce = (new Date()).getTime()`（第 190 行）。不同进程的 nonce、密文和转义回调可以不同。本批该项没有融合，NO_FUSE 与 SPARSE 的诊断总分派仍相差 2,871 次，get_field2 也相差 297 次；完整 opcode 差值见 data_dependent_counts.json。这是原负载的数据相关路径差异，不将其写成融合省下的工作，也不固定 Date 或改写基准来凑齐次数。

## Release 计时

三版同批、每项五轮、每轮各一个新进程，按轮次和项目轮换出场顺序。CPU 2，TZ=Asia/Shanghai，C locale。加载与 Setup 不计入；首次 Run 计入；不增加热身，不改变原 N、输入、校验。

主值是每版五次 ms/Run 的中位数。逐对比值用同一项同一轮的 SPARSE / NO_FUSE，保留五个比值、中位数、范围、快/慢方向。比值中位数与中位数相除分开列。Octane 先在 suite 内对各表项取 GM，再对 14 个 suite 等权 GM；SunSpider 对 26 项等权 GM。逐项耗时之和另存，不代替 GM。

NO_FUSE 也删除了准备阶段识别、改写前缀的工作。CodeLoad 等在 Run 内执行 eval 的项目，会把这部分准备成本计入正式耗时。因此主比较衡量“启用这项融合”的净变化，不能把差值全解释成 dispatch 的成本。即使解释器 C handler 源码未变，重新编译后代码地址也可能变化；本轮两版 JS_CallInternal 大小相同，入口地址相差 64 字节，记录见 machine_code_sizes.json。

额外的纯整数对照无属性读或融合，三版也各跑五个新进程。若它也有变化，不能把所有差值都归因于融合。完整套件内的弱/零覆盖项同样保留。

perf 硬件采样受系统权限限制，见 sampling.json；没有耗时占比数据。不用 Callgrind 的指令数冒充时间占比。
