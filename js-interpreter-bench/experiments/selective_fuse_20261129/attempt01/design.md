# SELECTIVE_FUSE 改了哪里

正式候选只改变准备阶段。下面是实际 `read_ic_prepare.inc` 的关键节选：

```c
SFDecision sf_choice=sf_decide(ctx,b);
/* ……原有的复制、链接和扫描…… */
if ((op == OP_get_loc0 || op == OP_get_arg0) &&
    pos + 1 < b->byte_code_len && pc[1] == OP_get_field &&
    !sf_skip(&sf_choice,pos+1)) {
    *pc = (op == OP_get_loc0) ? OP_v6_get_loc0 : OP_v6_get_arg0;
}
```

下一段属性读的改写照旧执行：即使前缀没有融合，后面的 `get_field` 仍生成 `get_field_rdi`，保留相同的 ReadICSite。

`sf_decide` 在 [selective_prepare.inc](selective_prepare.inc)。先按最终字节码长度找可能匹配的函数组；长度不匹配就返回空列表。需要匹配时，读取改写前的最终字节码、源码和位置，生成稳定函数指纹，再取得该函数的关闭 PC 列表。`sf_skip` 只在准备阶段按原 `get_field` 的 PC 查这个列表。

关闭列表在 [selected_sites.h](selected_sites.h)，由 [select.py](select.py) 自动生成。里面只有函数指纹、字节码长度、PC；没有按 benchmark、函数名或属性名写的启用分支。文件名、函数源码等参与身份识别，是否关闭只由实测次数和命中率决定。

正式候选没有修改 `V6_PREPARED_BORROW`、`GET_READ_IC`、`rdi_update` 或构造 IC。没有每次读取要判断的开关，没有新增 opcode，也没有增加 ReadICSite、FourSite 或 JSFunctionBytecode 的正式布局。13 条常量策略记录在本机共 416 字节；函数指纹与 PC 查询的工作发生在准备阶段，若准备发生在 Run 内，就正常计入时间。

只有诊断构建增加 `sf_profile` 指针和 [sf_profile.inc](sf_profile.inc) 中的 C 计数记录。记录不持有 JSValue 或 shape，不改变 GC 标记；按静态定义合并重复编译的计数，在独立诊断进程结束时由系统回收。它们不进入正式 Release。

[三版真实字节码](bytecode/README.md) 显示：交替读点从 `v6_get_loc0` 留回 `get_loc0`，紧随的 `get_field_rdi` 仍在；稳定与阶段切换点仍融合。命中和回退情况由独立计数确认，不拿最终缓存已填充的快照充当命中日志。

RayTrace 关闭的点位于原脚本 435 行的构造包装中，对应 `this.initialize` 的读取。`initialize` 在构造对象的原型上，当前普通 `get_field_rdi` 的自有字段快路不能缓存它。计数中该点有 8,524,032 次融合尝试、零命中、同样多的 handler 回退、零更新。关闭后前置尝试为零，后面的 8,524,032 次回退仍保留；这版只省前面那次探测，没有把继承读取改成缓存命中，也没有跳过 wrapper / apply / initializer。

完整相对冻结 SPARSE 的改动见 [正式补丁](builds/SELECTIVE_FUSE.release.patch)。固定阈值、输入来源和所有选中点在 [selection.json](selection.json)。
