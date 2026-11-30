# 16B 双槽读 IC

`COMPACT_READ_IC_MRU.patch` 基于 `read_ic_2slot_20261130/attempt01` 的 READ_IC_2SLOT。构建先校验冻结 SPARSE 的源码，再应用父版变更和本次补丁。保留原字节码操作数格式、构造计划和全局 shape 转换缓存。

每条读记录从 40B 降至 16B。`JSShape` 从 56B 增至 64B，新增 `shape_id` 放在偏移 56，原成员偏移保持。`JSRuntime` 仍是 2216B。读 IC 继续持有已有 atom，shape 只存 ID，不再增加引用计数或参与 shape 的 GC 标记。全局 shape 转换缓存和构造计划对 shape 的持有规则照旧。

ID 在每个 runtime 内单调递增。初始已哈希 shape、转换后的新布局和克隆后的已哈希布局在 `js_shape_hash_link` 发布新 ID。`js_shape_hash_unlink` 在追加属性、描述符或原型变更之前作废旧 ID。未哈希 shape 保留作废标记，因此在未哈希状态下改布局无需消耗 ID。复制给新对象的同一份已哈希布局使用同一个 ID。ID 用尽后，新布局通过正常查找，计数器停在 `UINT32_MAX - 1`。旧的有效 ID 仍可命中。

`get_field_rdi` 只存自有属性的两个 `(ID, offset)`。副槽命中会交换两对整数，下次读同一布局可以直接融合。交换有写记录的成本，严格 A/B 交替时会每次进入副槽。`get_field2_rdi` 照旧记录一个自有条目或一对接收者和原型 ID。`offset[1] == UINT16_MAX` 区分原型记录，供 `put_field_shared` 排除原型记录。实际属性槽号达到 65535 便不填缓存，照旧查找；释放字节码时保留原 atom 清理。原序列化路径仍从 `site->atom` 恢复可移植字节码。

在本目录执行以下命令。正式基准每项仅运行新版一次。父版耗时来自其 `analysis/comparison.csv`，源码和输入哈希会核对。`run.py` 已完成的正式记录可复用，换目录可重新采样。独立计数只额外跑六个指定项目，计数时间不进入正式表。

```bash
python3 build.py release counts sanitize
python3 run.py validate
python3 run.py release
python3 run.py counts
python3 run.py lifecycle
python3 run.py report
```

`results.md` 为 43 项对比和六项独立诊断。`release/` 与 `counts/` 保存原始输出。`validation/` 保存测试结果，包括 C 层测试直接检查引用计数、同地址换 ID、扩容、删除和 32 位空间耗尽后回退。ASan/UBSan 运行专项回归、GC 循环、已有码点和安全用例，保留原有 runtime 释放检查。
