READ_IC_2SLOT 从冻结 SPARSE_CTOR_IC（06aada4）派生。源码逐文件与 `on_demand_ctor_cache/manifest.json` 核对，身份和机器信息在 `provenance.json`。

每个读点仍保留原主槽字段，后面追加 `secondary_shape` 和 `secondary_offset`。在本机 x86-64 上，记录从 24B 增至 40B，每点多 16B。主槽字段偏移仍为 0、8、16、20。记录统一分配，因此 `get_field2_rdi` 的记录也付出这 16B 空间，其读取逻辑沿用父版。

`V6_PREPARED_BORROW` 只探主槽。`get_field_rdi` 主槽失配后，当前对象符合普通、非 exotic、已哈希条件，且主记录是自有字段记录时，才探副槽。副槽命中直接读当前属性值并进入原 `done` 收尾，缓存记录不变。它省去本次完整属性查找和缓存更新，仍执行了 `get_field_rdi` 的分派。

```c
if (!keep && site->shape && !site->holder_shape &&
    p->shape->is_hashed) {
    if (site->secondary_shape == p->shape) {
        val = JS_DupValue(ctx, p->prop[site->secondary_offset].u.value);
        goto name ## _done;
    }
}
```

这段位于原有对象 tag、class、exotic 和主槽探测之后。两槽失配后沿用原查找，只在原有自有数据字段填槽条件通过后更新。旧主槽有合法自有 shape 且与新 shape 不同时，把旧主槽持有的引用转移给副槽，持有新主槽，发布完记录后释放被淘汰的副槽。

```c
JSShape *old_secondary = s->secondary_shape;
js_dup_shape(shape);
s->secondary_shape = s->shape;
s->secondary_offset = s->prop_offset;
s->shape = shape;
s->prop_offset = offset;
js_free_shape_null(ctx->rt, old_secondary);
```

shape 生命周期沿用父版规则。缓存强持有已哈希 shape，`js_shape_prepare_update` 在引用数不为 1 时克隆后再改描述符，新增属性路径同样先处理共享 shape。副槽新增对应的 GC 标记和释放。添加值、删除字段、改 getter、换原型以及包含 reader/原型环的样例在 `semantics.js`。

`builds/READ_IC_2SLOT.release.patch` 是相对冻结 SPARSE 的独立补丁，只改四个源码文件。`builds/SPARSE.release.patch` 为空。计数构建的额外插桩单独保存在对应 `.counts.patch`，计时构建使用原编译选项，无计数。构建时的旧父版警告和一次修正前的诊断构建错误保存在 `builds/failed/`。

运行命令在本实验目录执行。

```bash
python3 build.py --modes release counts
python3 validate.py
python3 lifecycle.py
python3 phase_probe.py
python3 measure.py timing
python3 measure.py counts
python3 analyze.py
python3 report.py
python3 audit.py
```

初次运行 `validate.py` 和 `lifecycle.py` 建立验证目录。重跑验证请使用新的 attempt，保留已有原始记录。`measure.py` 会检查已有记录并继续未完成部分，不额外追加轮数。两版每项各启动一个正式进程，项目之间轮换出场顺序，CPU 2、Asia/Shanghai、C locale，沿用原输入、N、校验和 Setup/Run 边界，首个 Run 计入。计数另用独立进程，只在原 Run 区间启用，保留 Setup 已留下的缓存。

最初调度使用全列表交替，套件交错后造成套件内部固定先后。该批保存在 `timing_order_pilot/`，不纳入正式结果。修正后按各套件项目编号交替先后，正式一轮保存在 `timing01/`，审计核对每套内部的先后轮换。候选二进制相同。

从零复现时可新开 attempt 后执行上面的命令。

```bash
mkdir ../attempt02
cp common.py build.py candidate.py extra_counts.py whitebox.inc validate.py lifecycle.py measure.py analyze.py phase_probe.py audit.py report.py semantics.js ../attempt02/
cd ../attempt02
```

本批 LeakSanitizer 首次在沙箱内受 ptrace 限制，随后用同一二进制在沙箱外执行通过。两次记录均保留在 lifecycle01。补充的 `phase_probe.py` 只做短诊断，定位真实负载里观察到的融合命中减少现象。

三个机制样例先预热 24 次，再统计 120 次同一读点。`stable` 是单布局，`alternating` 是 A/B 交替且 x 分别位于槽 0/1，`three_shapes` 是 A/B/C 轮转且 x 分别位于槽 0/1/2。`alternating_arg1` 额外核对无融合入口的 handler 主槽/副槽行为。每份 JS 都同时由 Release 和诊断版执行并校验结果。

计数字段含义如下。

|字段|含义|
|---|---|
|fused_hits / fused_misses|arg0 与 loc0 融合完成/失配的读取|
|handler_main_hits|实际进入普通读 handler 后的主槽命中|
|secondary_probes / secondary_hits|副槽比较/命中|
|normal_lookups|普通读 handler 进入正常属性查找的次数，一次回退计一次|
|descriptor_queries|正常查找中实际调用 find_own_property 的次数，含原型层遍历|
|updates|普通读 handler 的原有自有字段填槽/更新次数|
|transfers / evictions|旧主槽转入副槽/淘汰一个已填充副槽的次数|

副槽命中独立计数。两槽稳定后，留在主槽的布局仍可能走融合，另一种布局走副槽。融合计数只在实际完成融合时增加。`get_field2_rdi` 的 own/prototype/回退原始计数保留在诊断 JSON 中。

完整计时和计数在 `timing01/` 与 `counts01/`，原始进程记录和校验输出均保留。汇总在 `analysis/`，CSV 同时给出原始总次数和每 Run 次数，Markdown 表按每 Run 展示。Octane 按 14 个 suite 分层等权 GM，SunSpider 按 26 项等权 GM。耗时变化为 `(双槽 / SPARSE - 1) × 100%`，负数更快。这是一轮筛选。
