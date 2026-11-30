## 1
沿用上次的完整脚本，Pair 和 construct 负责提供对象，先只沿 ownRead 往下看。A 与 SPARSE 的函数体都是 7 字节，旁边的 IC 记录另算。两条指令出现在同一个例子里，还不能说明读取缓存必须依赖第一个参数。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/tests/bytecode_demo.js
demo_bytecode/{A,method}.snapshots.jsonl

## 2
get_arg0 先给对象增加一份临时引用，再把它放到栈顶。get_field 通过 atom 表示的属性名调用 find_own_property，找到数据槽后取值，最后释放临时对象引用，把栈顶换成字段值。A 这里已经有内联的常规查找快路；IC 要额外记住布局和槽号，才能在后续命中时省掉按名查找。宏完整保留，只调整换行和续行符显示。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/original/quickjs.c : OP_get_arg0 / GET_FIELD_INLINE

## 3
先看反例：对象来自第二个参数，所以加载的是 get_arg1。实际字节码里仍然生成了 get_field_rdi，而且单独计数证明预热后的 100 次读取全部在这个 handler 中命中。第一个参数只被当作占位参数，没有通过它读取对象。缓存最终填充的快照只能证明状态，这里的命中数来自独立诊断。

源码 / 数据：
access_examples.js
access_bytecode/{A,method}.snapshots.jsonl
arg1_probe.js
arg1_counts/SPARSE.counts.json

## 4
从代码看，上面的 if 才负责把普通加载改成融合前缀，条件明确只写了 arg0 和 loc0。下面的 if 负责给字段读取安排记录，它不检查上一条是不是 arg0。循环里的写入共享分支也原样保留，避免把两条读取规则从实际准备流程中剪成另一种实现。整函数前面的分配失败处理会保留普通执行镜像，完整原文件放在源码附件。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_prepare.inc

## 5
这份记录里没有 arg0 或 arg1 的编号，保存的是属性名、布局和属性槽号。探测函数接收调用者传来的当前 shape，匹配时返回 prop_offset，失配时返回 UINT32_MAX。本版 RDI_CAPACITY 是 1，所以只执行上面的单槽分支；源码里的四槽 else 分支也完整保留在屏幕上，但它不参与本版编译。不同对象只要布局相同，就可以命中同一记录。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_types.h
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_runtime.inc

## 6
先看 JSValue obj = sp[-1]：这就是不依赖参数编号的直接证据。handler 消费自己的四字节操作数，定位 IC 记录，再检查对象与 shape；own 命中就按缓存槽号读当前值。keep=1 的 holder 分支服务于 get_field2_rdi 的直接原型读取，ownRead 的 keep=0 不走它。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_opcodes.inc : 连续段 1/3

## 7
这里先正常查描述符，访问器或特殊描述符交给慢路径。找到自有普通数据槽后，只有普通对象、非 exotic 且布局已哈希才更新缓存；pr - p->prop 是两个属性槽指针相减，得到元素下标。继承属性不会在这个 keep=0 的自有字段记录中学习成命中，keep=1 有另一段直接原型条件。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_opcodes.inc : 连续段 2/3

## 8
需要完整语义时调用 JS_GetPropertyInternal，异常仍然走原异常出口。done 标签把不同来源的结果收在一起，keep=0 释放栈上临时对象引用，再用属性值替换它。最后两个 CASE 表明：get_field_rdi 与 get_field2_rdi 都是独立入口，不需要先执行融合指令。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_opcodes.inc : 连续段 3/3

## 9
rdi_update 记录的是布局和槽号，不是把这次读出的 3 永久存进缓存。先给新 shape 增加引用，更新记录，再释放旧 shape 和 holder；对象以后改值而布局不变，命中仍会读取当前槽里的新值。右边保留完整原型更新函数，便于对照上一页 keep=1 分支；它也遵循先发布、后释放的顺序。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_runtime.inc

## 10
解释器取走 opcode 时就把 pc 加了一，所以执行偏移 0 的 v6 指令时，pc 已指向偏移 1 的字段读 opcode。pc+1 指向四字节 delta，读到 6 后加到这个操作数字段地址，得到偏移 8 的同一份 IC。命中时借用参数槽里的对象，压入的是属性值，随后 pc 从 1 加 5 到 6，直接执行 return；失配时压入的才是对象。参数槽仍持有对象，因此借用路径不用先增加这份临时对象引用。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/quickjs.c : OP_v6_get_arg0 / V6_PREPARED_BORROW
demo_bytecode/method.snapshots.jsonl

## 11
get_arg 读取调用者传来的参数，get_loc 读取当前函数保存的局部变量，它们最后都可以把对象放到操作数栈。本例先做空值检查，编译后在偏移 7 确实保留了一次独立 get_loc0，于是准备阶段把它换成 v6_get_loc0。若只是紧邻赋值再读取，编译器可能合成 set_loc0，所以要看最终字节码，不能只看 JS 写法猜有没有融合。当前实现只专门融合 arg0 和 loc0，其他槽上的字段读仍能独立用 IC。

源码 / 数据：
access_examples.js
access_bytecode/method.snapshots.jsonl
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/on_demand_ctor_cache/modified/quickjs.c : OP_get_loc0 / OP_v6_get_loc0

## 12
这段代码在字节码上保留了一个合法的字段读入口。flag 为真时先把 b 放到栈上，然后从偏移 4 跳到 7，根本没有执行前面的 v6 指令。flag 为假才会执行偏移 6 的融合前缀；两条路线共用偏移 7 的读记录。独立 handler 不仅服务于第二个参数，也服务于这种直接进入读取指令的控制流。

源码 / 数据：
access_examples.js
access_bytecode/method.snapshots.jsonl

## 13
两处检查读的是同一个访问点记录，不是各自有一份缓存。稳定布局命中后不会进入 handler，所以不发生第二次检查；在这组普通对象、仅 shape 不匹配的输入上，失配后才会重复探测，再走正常查找并更新。arg1 的 100 次命中证明独立读 IC 的路径确实执行了。分支例子里只有一半路线经过前缀，不能把所有字段读都数成融合尝试。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/validation04/counts.json
arg1_counts/SPARSE.counts.json

## 14
实验只在准备阶段删去前缀改写，不是在每次读取时加一个关闭开关。后面的字段读仍生成 get_field_rdi，所以它会自己完成 shape 探测、读取、失配查找和更新。NO_FUSE 的同布局独立计数为 100 次 handler 进入、100 次 own 命中。用它对照 SPARSE，才是在看融合这一步的净效果，不能把整版相对 A 的收益全算成融合。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/builds/SPARSE_NO_FUSE.release.patch
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/validation04/stable_arg.SPARSE_NO_FUSE.json

## 15
这里引用已经完成的同批五轮白盒实验，没有为 PPT 重新跑全集。Octane 按 14 个 suite 分层等权，SunSpider 按 26 项等权；都是耗时，负数更快。9.32% 和 10.12% 只是按 A 总分派量归一化的机制计数，不是时间提速上限；融合还省掉临时引用等工作，不同指令成本也不一样。这两项主要来自 loc0，再次说明不要把整个读取优化理解成只围绕第一个参数。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/analysis/summary.json
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/analysis/fusion_total.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/analysis/fusion_by_prefix.csv

## 16
这页把“关融合”和“关读 IC”分开：NO_FUSE 仍然执行原来的读 IC 失配和更新流程。零命中微测中，关闭融合只回收约三成相对 A 的额外时间，剩余五个百分点没有消失。这里比较的是版本净差，不是采样得到的某个 C 函数耗时占比。属性读 IC 不必绑定 get_arg0；当前 v6 前缀才是依赖后续 get_field_rdi 的那层融合，下一步定位剩余成本应继续拆读 IC 本身。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/selective_fuse_20261129/attempt01/micro_parents01/summary.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/selective_fuse_20261129/attempt01/analysis/zero_hit_cost_split.json
