# Ideas 4–6：三个独立的解释器 IC

每版从冻结 SPARSE 独立生成。补丁在各候选同名目录。Release 计时固定 CPU 2、C locale、Asia/Shanghai。用相同的 43 项、输入哈希、N、校验与首次 Run 边界。三版每项各一个新进程，按项目轮换出场次序。SPARSE 使用历史单轮。独立计数仅覆盖定向项目的 Run。

**STORE_EPOCH** 沿用旧写入候选的观察位置，在已经确认普通赋值合法、原转换逻辑找到现成目标 shape 时取样。只记录无需扩容的转换，每点 24B。目标 shape 强持有，源 shape 用 ID。原型资格记录在名称的桶版本里，原型节点可以是未哈希的普通对象。进入快路还需检查对象类别、非 exotic、可扩展性及属性容量。提交顺序为目标 shape、字段值、释放旧 shape。原型上的写入也会使该名称版本失效。构造计划、共享写点和普通属性读保持冻结版本的执行路径。

**KEYED_QUICKEN** 使用剩余 6 个单字节 opcode，读、写各有密集数组、数值 TypedArray 和通用终态。Uint8Array、Int32Array、Float64Array 属于同一组，按实际类取基址和元素表示；跨组失配进入通用终态。越界、非整数属性名、需要转换的 TypedArray 右值和数组扩展交回原处理。界内 TypedArray 直写仅接受无需调用用户代码的数值，Float64 保留负零。修改实际 opcode，没有旁表。写可移植字节码时还原普通索引指令；加载时拒绝运行期专用码。原版已经内联普通密集数组，新增处理器的主要差异是 TypedArray 直达。未加入前缀借用融合。

**GLOBAL_SLOT** 针对 `get_var / put_var` 原本必须查全局对象的分支。正常初始化的 var_ref 仍直接访问原绑定。按函数字节码的闭包索引分配 8B 条目，同一索引的读写共用。全局对象的布局版本在新增、删除、描述符变动和压缩时递增；这是挂在全局对象上的布局 ID，原全局 shape 通常未哈希。读使用当前槽值，也可读当前 VarRef；写保留只读/变动检查，词法绑定、TDZ、访问器及继承行为使用原有路径。定向 JS 显示普通新建全局通常接回已有 VarRef，另外用原生夹具构造自有数据描述符验证目标慢路径确实能填槽与复用。夹具不属于正式基准。

本目录复现。需要前面实验的构建脚本，以及仓库归档的 SPARSE 报告与校验记录。

```bash
python3 build_ideas.py release counts
python3 run_ideas.py validate
python3 run_ideas.py release
python3 run_ideas.py counts
python3 run_ideas.py report
```

可另外独立运行内存/未定义行为检查，避免干扰正式计时。

```bash
python3 build_ideas.py sanitize
python3 run_ideas.py sanitize
```

`results.md`、两份 CSV 和 `summary.json` 保存对比。三版各自保留 `release/`、`counts/`、`validation/` 和补丁。构建产物可由脚本恢复。
