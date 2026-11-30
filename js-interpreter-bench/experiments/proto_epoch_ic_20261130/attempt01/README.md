# 原型版本 IC

`PROTO_EPOCH_IC.patch` 是相对冻结 SPARSE 的完整补丁。构建复用前一轮校验过的 shape ID 生命周期。已哈希的普通接收者用 ID 验证，任意深度的普通原型节点可以是未哈希布局。首次正常查找确认普通数据槽或整条链查无此属性，沿走过的链核对对象类别。getter、Proxy、其他 exotic 类型继续由普通语义处理。

快路先校验接收者 ID 和该属性的版本桶。继承命中读取 holder 属性数组的当前值，保留原方法调用的 receiver。不存在命中返回 undefined。继承记录持有 holder 对象，GC 会标记并随记录更新或字节码释放。shape 仍用 ID 验证。保留强引用的 holder 可能比原有缓存保活更深的原型对象。

`is_prototype` 随对象的实际原型用途置位，包括建 shape、换链和构造计划登记的 prototype。构造计划验证实际 `.prototype` 对象的身份，版本相等时跳过 `plan_chain`。新给 `.prototype` 赋值的对象若尚未被用作原型，由这次身份检查和原学习路径处理。计划已失效但其写入资格仍成立时，完整重检后更新总版本。

新增、删除和描述符变化会使标记对象的对应桶和总版本递增。只覆写普通槽里的值时，直接读取活值即可，构造链的写入资格也保持。换链或压缩属性数组会递增全部桶，避免保留位置已变的槽号。任何计数达到 `UINT32_MAX` 都停止发布该版本的条目，已有版本不与其匹配。桶冲突只会使缓存提早回退。构造仍沿用 SPARSE 的原模板、初始 shape 资格和分配方式。

在本机 x86-64，读记录 24→32B，`JSShape` 56→64B，`JSRuntime` 2216→2480B，`JSObject` 保持 64B，`FullPlan` 保持 96B。命中跳过原型扫描。记录创建仍走普通查找并校验遇到的节点。

进入本目录执行。正式计时仅新版，43 项每项启动一个 Release 进程，父版读 `read_ic_2slot_20261130/attempt01/analysis/comparison.csv`。独立计数覆盖七个目标项目，以及 NavierStokes 和 access-binary-trees 两个回退对照。沿用原输入和 N，仅 Run 区间计数。

```bash
python3 build_epoch.py release counts sanitize
python3 run_epoch.py validate
python3 run_epoch.py release
python3 run_epoch.py counts
python3 run_epoch.py lifecycle
python3 run_epoch.py report
```

`results.md`、两份 CSV、`release/` 与 `counts/` 保存结果。语义测试覆盖三层命中、getter 和 Proxy、多层遮蔽和删除、改链、属性压缩、构造 setter/只读、换 prototype、GC 循环和字节码保存加载。最初的测试接收者使用对象字面量 `__proto__` 导致未哈希布局，语义正确但无法学习。该次记录留在 `validation_first_fixture/`，改用 `Object.create` 后实测三种动作均命中。
