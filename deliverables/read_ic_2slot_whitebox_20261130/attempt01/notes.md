## 1
这里的主角只有 readX 中的一个 o.x。预先创建两种对象，计时或计数时只轮流把它们传入同一个读取位置。A 对象的 x 在槽 0，B 对象的 x 在槽 1，数值也不同，所以读错对象或读错槽都会导致校验失败。这是实验 JS 的主体，页面省去包裹它的 IIFE 和输出语句，保留预热和正式读取的结构。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/validation01/alternating.js
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/validation01/micro_results.json

## 2
上面是实际执行缓冲区中的字节码，三版 readX 函数体都只有 7 字节。父版和双槽版仍然使用同样的 v6_get_arg0 与 get_field_rdi，容量放在旁边的 IC 记录里。父版探测只比较一个 shape，失配后正常查找，再由右边这个完整函数覆盖原记录并释放旧引用。左边是节选的主槽编译分支；RDI_CAPACITY 仍为 1，副槽由新增字段和 handler 中的检查实现，未启用原来的四槽 else 分支。IC[0] 是读点记录编号，delta 定位记录，prop_offset 才是属性槽号。

源码 / 数据：
A_bytecode/A.snapshots.jsonl
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/validation01/alternating.SPARSE.snapshot.jsonl
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/validation01/alternating.READ_IC_2SLOT.snapshot.jsonl
js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_runtime.inc:5
js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_runtime.inc:27

## 3
新增的是一个 shape 指针和一个属性下标，加上对齐空隙，本机 x86-64 的 sizeof 从 24 变成 40。主槽四个字段仍在原位置，融合入口继续读这些字段。记录是按函数读点数量统一分配的，所以保留 receiver 的 get_field2 也增加记录空间，但本轮没有给它增加副槽读取逻辑。页面完整保留结构体和实际编译断言。

源码 / 数据：
js-interpreter-bench/on_demand_ctor_cache/modified/read_ic_types.h:4
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_types.h:4
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/lifecycle01/record_sizes.json

## 4
这个宏在父版和双槽版中逐字相同。它先看对象标签、普通对象类别、exotic 标记和主槽 shape。命中时压入的是字段值，pc 加 5 跳过完整的 get_field_rdi，下一次分派直接到 return。失配时压入对象，下一条读取指令仍然执行，副槽放在那里，融合入口没有第二槽探测。

源码 / 数据：
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/quickjs.c:17874

## 5
先读左列，再接右列。本页把原来的主槽流程和新增的副槽完整放在一起，副槽检查位于对象 tag、class、exotic 和主槽探测之后。只有 keep 为零、已有主槽自有记录且当前布局已哈希才探副槽，匹配后读当前对象的当前槽值并直接跳到 done。副槽命中已经进入了读取 handler，仍然经历了这次分派。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_opcodes.inc，连续段 1/3

## 6
两槽都没有命中，后面继续执行原来的 find_own_property，先拿真实描述符。getter 等特殊描述符进入慢路径，普通自有字段还要检查普通对象、非 exotic、已哈希布局。keep 为一的读取继续用原 rdi_update 或原型更新，keep 为零才使用新的 rdi_update_own。这里缓存的是属性的位置，字段的新值每次从当前对象里读。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_opcodes.inc，连续段 2/3

## 7
done 标签是这几个结果的共同出口。JS_DupValue 已为读出的值增加引用，keep 为零时释放栈上的对象引用，再把同一格换成字段值。宏下面的两个 CASE 保留独立 handler 的入口。RDI_* 是原有诊断宏，未插桩 Release 中按原定义展开为空操作。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_opcodes.inc，连续段 3/3

## 8
这个完整函数只在原来的自有字段学习已经通过时调用，常走的主槽命中不会进入它。主槽为空、存在 holder 或遇到相同 shape 时保留原更新行为。正常学习不同 shape 时先持有新布局，把旧主槽的引用转交给副槽，然后发布新主槽，最后释放旧副槽。被移走的旧主槽已经有引用，所以转移时无需再增减一次引用计数。

源码 / 数据：
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_runtime.inc:40

## 9
先看冷缓存的第一笔，A 需要正常查找。B 到来时两槽失配，再查找一次，旧 A 移到副槽。第三笔 A 从副槽读出 3，缓存仍是主 B、副 A，所以第四笔 B 可以在融合入口直接读出 5。状态表是由源代码规则逐步推演的，下面实际诊断的融合一次、副槽一次、查找两次和更新两次与推演一致。

源码 / 数据：
cold_trace.js
cold_counts/{SPARSE,READ_IC_2SLOT}.json
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_runtime.inc:40

## 10
副槽里的 shape 是强引用。对象暂时不再出现时，记录仍持有它，GC 因而需要从函数字节码继续标记这个布局。副槽被淘汰时在更新函数里释放，整个函数字节码销毁时由左侧完整 rdi_free 清理两槽。右侧是 GC 的实际当前编译分支节选，未展示未启用的 else 分支；这部分新增行只有 secondary_shape 的标记。

源码 / 数据：
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/read_ic_runtime.inc:72
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/quickjs.c:6696
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/lifecycle01/gate.json

## 11
shape 缓存能安全使用槽号，靠的是布局变化时的实际保护。缓存持有已哈希 shape 后，修改对象的描述符会在这个函数里发现引用数不为一，先克隆，再把对象指向新布局。以后对象当前 shape 与旧缓存不同，就不会继续按旧槽读取。测试里把 x 删除并加上 z，或把 x 改成 getter，都保持父版的结果和 getter 调用次数。

源码 / 数据：
js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release/quickjs.c:10408
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/semantics.js
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/lifecycle01/gate.json

## 12
稳定布局的主槽和融合没有被副槽逻辑打断，所以副槽探测为零。A/B 交替时主 B 和副 A 都留下来，查找与更新都变为零。超过容量的 A/B/C 每次都还是失配，继续正常查找、更新并淘汰旧副槽。最后的 arg1 控制组绕过融合入口，让我们看到 handler 主槽 60 次、副槽 60 次，两个命中来自不同位置。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/validation01/micro_results.json

## 13
这不是额外修改策略，而是用一个很短的输入观察本轮既定规则。SPARSE 在最后一段第一次遇到 A 时查找并把 A 学回主槽，后面 119 次直接融合。双槽认为副槽已经可以读 A，所以保持主 B、副 A，后面的 120 次 A 都要进入 handler。输出数值两版一致，这个例子解释了为什么副槽命中很高时也可能更慢。页面 JS 是原诊断脚本的主体，begin/end 标记和 IIFE 放在附件。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/phase01/phase.counts.js
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/phase01/summary.json

## 14
读取总量两版相同，handler 的主槽命中数也完全一样。新增加的约 2521 万次副槽命中，主要对应原来的约 2516 万次融合命中损失，真正少掉的正常查找约 5.4 万次。因此新增命中不能全部解释成少做按名查找，更多读取实际上多执行了一次字段读分派。未插桩 Release 同批单轮慢 5.82%，计数版打印的时间没有放进这张时间表。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/analysis/comparison.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/analysis/all_counts.csv

## 15
Splay 本轮有直接的查找减少证据，同时 Release 时间改善 2.19%，仍然是一轮筛选。Tree 的副槽没有命中，读 IC 的融合和查找计数一样，不能用副槽读取解释它的 17.49% 改善。其 put_field 少了约 2839 万次、return_undef 少了约 946 万次，构造相关执行发生变化，但这轮没有继续定位触发原因。还有没有副槽探测的项目变慢，所以不能把整体时间差都算成探测本身的成本。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/results.md
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/counts01/samples.json

## 16
三版都是相同输入和 N 的毫秒每 Run。A 沿用最近一次读融合白盒实验的五轮中位数，父版和双槽用本轮同批单次结果，因此与 A 的比较跨批次。最后一列只计算双槽相对本批父版的耗时变化，正数更慢。Octane 按 14 个 suite 分层等权 GM。原始出场顺序有一批试跑，修正后按每套内部交替先后重跑正式一轮，表中仅使用正式 timing01。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/analysis/octane_timings.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/analysis/octane.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/timing01/protocol.json

## 17
三版都是相同输入和 N 的毫秒每 Run。A 沿用最近一次读融合白盒实验的五轮中位数，父版和双槽用本轮同批单次结果，因此与 A 的比较跨批次。最后一列只计算双槽相对本批父版的耗时变化，正数更慢。SunSpider 按 26 项等权 GM。原始出场顺序有一批试跑，修正后按每套内部交替先后重跑正式一轮，表中仅使用正式 timing01。

源码 / 数据：
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01/analysis/sunspider_timings.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/analysis/sunspider.csv
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_ic_2slot_20261130/attempt01/timing01/protocol.json
