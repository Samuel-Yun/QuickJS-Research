# 备忘想法：IC 驱动的 Tier-1.5 微型寄存器微指令解释器（Super-Block / uOp Executor）

- **记录日期**：2026-12-02
- **当前状态**：`BACKLOG（暂存）` — **等待 Tier-1 稀疏 IC 收尾并经导师确认阶段成果与课题边界后，再决定是否启动**。

---

## 一、前置锚点：为什么先收尾 Tier-1？

1. **Tier-1 是 Tier-1.5 的基础设施与类型反馈源**：只有 Tier-1 稳定、干净、无膨胀，Tier-1.5 才能直接消费其在线收集的单态反馈（`shape`、`prop_offset`、`proto_epoch`、`CtorPlan`/`NEST`、`TypedArray` 类型）。
2. **Tier-1 现状与纯 IC 理论天花板（同平台 i9-14900，4 相位去布局彩票中位数）**：
   - 当前最佳：`ORTHO_INIT_NEST`（Octane **−13.64%**，SunSpider **−2.11%**）、`ORTHO_STORE_NEST`（Octane **−14.10%**，SunSpider **−1.82%**）。
   - 现实纯 Tier-1 IC 天花板：Octane **−19% ~ −24%**（中性 **−21.2%**，硬外边界 **−28.1%**）；SunSpider **−5.2% ~ −8.8%**（中性 **−6.6%**，硬外边界 **−17.2%**）。
   - 现有工作已拿下 Octane 现实纯 IC 上限的约 **65%**。
3. **Tier-1 剩余高 ROI 收尾项**（优先完成并向导师汇报）：
   - 补全 `TypedArray` Keyed IC 剩余类型（`i16/u16/u32/f32`，主攻 `Mandreel` 与 `PdfJS`）；
   - `get_field2` + 方法调用 IC（主攻 `DeltaBlue` / `Richards` / `Typescript` / `PdfJS`）；
   - 低开销 2~4 路不死锁多态 PIC（主攻 `Typescript` / `DeltaBlue`）；
   - 消除 SunSpider 19 项非 IC 护栏项上的代码膨胀微退化（可白捡 `−1.4 ~ −1.8 pp`）；
   - 补齐论文/汇报必备数据：内存 RSS / IC 元数据字节数、`.text` 体积、Test262 语义全通过、现代真实负载（Acorn / MarkdownIt 等）。

---

## 二、Idea 6 核心设计（Tier-1.5：IC-Driven Register Micro-Interpreter）

### 1. 架构定位（与 Tier-1 互补，不相悖）
- **零机器码生成（No-JIT）**：100% 纯 ISO C 实现，完全保留 QuickJS 可移植性、极小体积与 W^X / 嵌入式安全约束（类似 CPython 3.13/3.14 的 PEP 659 → Tier-2 uOp 解释器路线）。
- **两级协作**：
  - **Tier-1（`JS_CallInternal` + 按需稀疏 IC）**：负责冷代码/中等热度代码，零冷函数元数据开销，并在线收集单态反馈；
  - **Tier-1.5（`JS_ExecMicroBlock`）**：仅对极少数热点函数或热循环，消费 Tier-1 IC 反馈，即时降级编译为一段极紧凑的 **64-bit 定长寄存器微指令流（uOps）**，运行在独立的 ~200 行精简解释循环中。

### 2. 三大突破点（打穿纯 Tier-1 栈式 IC 天花板）
1. **守卫提升（Guard Hoisting / 冗余 Shape 检查消除）**：
   - 在基本块/循环入口检查一次 `GUARD_SHAPE(r_obj, S)`，块内多次字段访问（如 `o.x + o.y + o.z`）全部退化为无守卫 `LOAD_OWN_RAW(r_dst, r_obj, off)`。
2. **引用计数消除（RC Elision via Borrowed Virtual Registers）**：
   - 显式区分**借用寄存器（Borrowed）**与**拥有寄存器（Owned）**，临时表达式与对象引用全程 **0 次 `JS_DupValue` / `JS_FreeValue`**——专门针对 QuickJS 引用计数栈式解释器的独有痛点。
3. **热循环标量拆箱 + 零主循环膨胀**：
   - `int32` / `float64` 拆箱进原始 C 寄存器数组，覆盖纯 IC 无法优化的数值与数组循环（`NavierStokes`、`Mandreel`、`zlib`、`Crypto`、SunSpider `bitops-*`/`math-*`/`3d-morph`）；
   - `JS_CallInternal` 保持精瘦，避免寄存器溢出与 64B 布局彩票，保障冷代码与非 IC 护栏项零退化。

### 3. 工程关键约束与风险清单
- **指令格式**：优先采用 **64-bit 定长 uOp**（`op:8 | dst:8 | src1:8 | src2:8 | imm32:32`），x86-64 单次对齐加载解码，`imm32` 直接携带 `prop_offset` / 常量索引 / 跳转偏移；偏向中粗粒度融合微指令，避免 1:1 细粒度翻译导致分派开销抵消收益。
- **精确 Deopt / OSR 与 RC 一致性**：任何守卫失败（`shape` 变化、`int32` 溢出、越界、抛异常）退回 `JS_CallInternal` 时，必须精确重建 `pc`、`sp` 及全部 `JSValue` 引用计数，全程以 ASan/LSan + Test262 强校验。
- **跨调用边界**：初期仅覆盖叶函数与无 JS 调用热循环，验证收益后再评估单态小方法内联或微解释器内直调。

---

## 三、启动后的低风险 MVP 验证步骤（待导师拍板后执行）

1. **MVP 范围**：基于冻结的 Tier-1 最佳版，实现 ~12~16 条 64-bit uOp（`GUARD_SHAPE`/`GUARD_DENSE_ARR`/`GUARD_TYPED_ARR`/`GUARD_INT32`、`LOAD/STORE_OWN_RAW`、`ARR/TA_GET/SET`、`ADD/SUB/MUL_I32/F64`、`CMP_JMP`、`DEOPT`）。
2. **选 2~3 个靶点验证**：
   - OO 热点：`Richards` / `DeltaBlue` 核心循环（验证守卫提升 + RC 消除）；
   - 数值数组热点：`NavierStokes` / `Mandreel`（验证拆箱 + 消栈 + 消边界检查）。
3. **推进门禁**：靶点相比 Tier-1 再降 **15%–35%+**、ASan/LSan 零泄漏、非热点基准 0 退化，再全面扩展并跑完整 4 层消融（`A` → `Tier-1` → `Tier-1.5` → `V8 --jitless`）。

---

## 四、论文投稿定位备忘

- **仅 Tier-1 收尾版**：主攻 **SPE（CCF-B/SCI） / CC（CCF-B） / VEE（CCF-B） / MPLR / DLS**（故事：无 JIT、极小内存、RC 解释器的按需稀疏 IC 体系 + 64B 布局彩票中性化评测 + 帕累托分析）。
- **Tier-1 + Tier-1.5 完整版**：补齐了真正的 *Code Generation & Optimization*（IC 驱动字节码→寄存器 uOp 编译、守卫提升、RC 借用消除与纯 C OSR/Deopt），具备冲刺 **CGO / CC / VEE** 的实质竞争力（预期 Octane **−25% ~ −32%**，SunSpider **−12% ~ −22%**）。
