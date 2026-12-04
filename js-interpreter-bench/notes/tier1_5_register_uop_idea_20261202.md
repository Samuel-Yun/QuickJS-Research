# 研究备忘：Tier-1 收官锚点（`SINGLE16_v3`）与 Tier-1.5 寄存器微指令解释器蓝图

- **首次记录**：2026-12-02
- **最近更新**：2026-12-03
- **当前状态**：`Tier-1 已收官（SINGLE16_v3）` | `Tier-1.5 暂存（BACKLOG，待导师确认后再决定是否启动）`

---

## 一、Tier-1 最终锚点与核心实证结论（2026-12-03 更新）

### 1. 当前 Tier-1 终版冠军：`SINGLE16_v3`
- **实验目录**：`js-interpreter-bench/experiments/single_vs_2slot_v3_20261203/attempt01/`（补丁：`SINGLE16_v3.patch`，结果：`results.md` / `octane.csv` / `sunspider.csv`）。
- **核心组成（从全项目 83 个实验目录、483 个候选实现中淘洗出的 7 项正交组件）**：
  1. **16 B 指针标签单槽读 IC**（`uintptr_t target` 低 1 bit 区分 `JSShape *` 与 `ProtoRead *`，`sizeof(ReadICSite) == 16 B`，每条 64 B cache line 整齐塞满 4 个位点、零跨行撕裂）；
  2. **`v6_get_loc0` / `v6_get_arg0` 借用融合读**（消除临时 receiver 引用计数与分派）；
  3. **`PROTO_SLIM`（epoch 单态原型读 IC）**；
  4. **`FullPlan` + `INIT_FREE` + 负缓存**（按需直接构造计划）；
  5. **`Clean-NEST`**（委托/嵌套构造计划，带 `CtorTicket` 校验；*注意：汇报/论文需透明拆账，因其仅命中 `RayTrace` 的 Prototype.js `Class.create` 模板，约占 Octane 总增益 5.5–6.0 pp*）；
  6. **全 8 种数值 `TypedArray` IC**（`Uint8`/`Int32`/`Float64` 保持内联专用指令，其余 5 种走按值返回的外置快路径，杜绝 `&val` 栈溢出）；
  7. **`from_eval` 第 2 次延迟准备**（仅延迟 `eval` 来源函数，避免 `Typescript` `N=1` 递归遍历丢失 IC）。
- **同平台 i9-14900（CPU 2）四相位去布局彩票成绩**：
  - **Octane（14-suite GM）**：`43.4303 ms`（相对四相位 `A = 51.2460`：**−15.25%**；默认相位 `m16 = 43.2105`）；
  - **SunSpider（26 项 GM）**：`11.8480 ms`（相对四相位 `A = 12.2179`：**−3.03%**；默认相位 `m16 = 11.8599`）；
  - **跨引擎参照**：43 项中已有 **16 项** 直接反超同机 `V8_ON --jitless`（Octane 4/17：`RayTrace −14.0%`、`NavierStokes −18.4%`、`Gameboy −13.5%`、`zlib −0.2%`；SunSpider 12/26）；
  - **汇编与体量**：`JS_CallInternal` 固定栈帧 `0x288`、`10,718` 条指令、`1,710` 条跳转（比 24 B 双槽版少 44 条指令）；全量改动约 1,750 行（`quickjs.c` 侵入 < 500 行），ASan/UBSan + 语义测试 + `qjsc -c` 往返全通过。

### 2. Tier-1 关键负结果与反直觉规律（重要论文资产）
- **严格单调退化定律（与 V8 完全相反）**：
  - `16 B 标签单槽 (−15.25% / −3.03%)` > `24 B 双槽 MRU (−14.68% / −2.00%)` > `外置 4–5 槽 PIC` > `64 KB Runtime StubCache`；
  - **与 V8 的 5 点本质差异**：① Miss 惩罚（V8 跨 ABI `Runtime_LoadIC_Miss` ~150–300 cycles vs QuickJS 内联 `find_own_property` ~15–25 cycles）；② 单态空间税（V8 压缩指针 8 B 零单态膨胀 vs QuickJS 24 B 跨 64 B 缓存行撕裂）；③ 分派架构（V8 独立 CSA 尾调用 Stub 零连坐 vs QuickJS 10,700 行单体 `JS_CallInternal` 寄存器/布局连坐）；④ V8 `SmiHandler`/`ConstantFromPrototype`；⑤ V8 多态核心目的是给上层 JIT（Maglev/TurboFan）喂类型，QuickJS 无 JIT。
- **其他已证伪路线**：`shape_id` 主路径、`OP_get_var` (`GLOBAL_SLOT`)、永久 `MEGA`、`JS_CLASS_ARRAY` 重复快化、通用 `StoreSite` 写 IC（即使 99.994% 命中仍慢 `access-nbody +6.99%`）、`get_field2` 方法融合（省不下 `Dup(receiver)`）、给外置 helper 传 `&val`（强制 `JSValue` 栈溢出 `+16B/+48B`）。

### 3. Tier-1 汇报/论文收尾待办（半天~1 天可补齐）
- 补测 **未参与调优的留出外部现代负载**（如 Acorn / MarkdownIt / Esprima 等，证明纯通用部分泛化有效）；
- 补测 **峰值内存 RSS / IC 元数据字节数 / 二进制 `.text` 增量**（画 Speed vs Memory 帕累托图对比 `A` 与 `V8 --jitless`）；
- 跑全量 **Test262** 语义正确性证明；
- 整理透明消融表（明确拆出“不含 `Clean-NEST` 的纯通用 IC 核心”与“含 `Clean-NEST` 完整版”）。

---

## 二、Tier-1.5 完整架构蓝图（IC 驱动微型二级寄存器微指令解释器）

### 1. 架构定位（No-JIT，纯 ISO C，接在 `SINGLE16_v3` 上方）
```text
[Tier-1: JS_CallInternal + SINGLE16_v3]
  ├── 冷/温函数与复杂语法（eval/with/try/generator）：永久留守 Tier-1
  ├── 在线收集单态反馈：ReadICSite(shape, offset)、ProtoRead(holder, epoch)、TypedArray、FourSite
  └── 函数入口 / 循环回边热度达到阈值（如调用 >= 32 或回边 >= 256）
        │  （一次性纯 C 抽象栈降级编译，< 0.2 ms）
        ▼
[Tier-1.5: JS_ExecMicroBlock (~250 行独立精简 C 循环，锁进 L1 I-Cache)]
  ├── 执行 64-bit 定长寄存器微指令流（MicroOp）
  └── 任意守卫失败 / 溢出 / 越界 / 中断 / 异常 → 精确 OSR/Deopt 退回 Tier-1 JS_CallInternal
```

### 2. 四大核心突破（打穿纯 Tier-1 理论上限 Octane −21% / SunSpider −6.6%）
1. **栈转寄存器 + 引用计数消除（RC Elision）**：对象走 **Borrowed 借用寄存器**（由 `var_buf`/`arg_buf` 托底，0 `Dup`/0 `Free`），数值走 **Unboxed `int32_t`/`double` 原始数组**（彻底消除 16 B `JSValue` 拆装箱与 RC 流量）。
2. **守卫提升与冗余 Shape 检查消除（Guard Hoisting）**：块内追踪 `known_shape[reg]`，对同一对象连续访问 `o.x/o.y/o.z` 仅在块首守卫一次 `UOP_GUARD_SHAPE`，其余裸读槽位；循环不变量数组守卫（`GUARD_DENSE_ARR`/`GUARD_TYPED_ARR`）提到循环前。
3. **64-bit 定长中粗粒度融合微指令**：
   ```c
   typedef struct MicroOp {
       uint8_t  op;    /* ~20–32 条核心微指令 */
       uint8_t  dst;   /* 目标虚拟寄存器 (0..31) */
       uint8_t  src1;  /* 源寄存器 1 (0..31) */
       uint8_t  src2;  /* 源寄存器 2 或子模式 */
       uint32_t imm;   /* prop_offset / 常量池下标 / 跳转目标 uOp PC / deopt_id */
   } MicroOp;
   ```
   将 `get_loc + get_loc + add + put_loc` 等 3~5 条栈字节码压成 1 条寄存器 uOp，动态分派数直降 60%–75%。
4. **单态小方法内联（Stage 2）**：消费 Tier-1 `ProtoRead` + `proto_epoch`，把 `Richards`/`DeltaBlue` 短小单态方法直接内联进调用者 uOp 流。

### 3. 3-Pass 极简纯 C 编译器（~800–1200 行）
- **Pass 1（白名单扫描与基本块定界，~150 行）**：仅接受白名单指令，遇不支持语法置 `uop_disabled = 1` 零风险退回 Tier-1。
- **Pass 2（抽象栈模拟 → 发射 uOp，~450 行）**：`get_loc/get_arg` 只压编译期抽象栈（0 运行时指令）；消费 `SINGLE16_v3` 的 `ReadICSite` 发射去重守卫 + 裸读；`put_loc` 原地改写前一条算术的 `dst`（Copy Elimination）。
- **Pass 3（生成紧凑 `DeoptEntry` 表，~150 行）**：仅在带守卫 uOp 上绑定退回 `pc`、脏拆箱局部槽掩码与活跃栈深度。

### 4. 安全铁律（零 UAF / 零 RC 泄漏）
1. **阶段一对象只借不拥有、中间全用无 RC 原始标量**：Deopt 时无任何悬空 owned 临时值需释放，只需把脏标量局部槽重新装箱写回 `var_buf[i]`（覆盖前 `JS_FreeValue`）+ 重建少量活跃栈值 + `pc = deopt->pc`。
2. **中断与异常全走 Deopt**：循环回边保留轻量 `js_poll_interrupts`，异常/中断全交回 `JS_CallInternal`。
3. **强制 Deopt 压力测试 + ASan/UBSan**：循环中途故意改 shape、触发 `int32` 溢出、越界、改原型链，验证逐 bit 等价与 0 泄漏。

### 5. 务实分期工作量与启动前侦察
- **启动前 10 分钟侦察**：先 dump `NavierStokes`（`lin_solve`）、`Richards`（`schedule`）、`access-nbody`（`advance`）的 `qjsc` 字节码，手工核对 uOp 压缩率。
- **Stage 1（无调用叶函数/热循环 MVP，预计 2–4 天）**：~16 条 uOp，验 `NavierStokes` / `Mandreel` / `access-nbody` / `RayTrace` 再提速 20%–50%，ASan 零泄漏，非热点 0 退化。
- **Stage 2（全集扩展 + 单态小方法内联 + Test262，预计 2–4 周）**：预期四相位 Octane **−25% ~ −32%**、SunSpider **−15% ~ −25%**。
- **Stage 3（论文级 4 层消融 + 外部负载 + 内存评估，预计 ~1 周）**：
  - 仅 Tier-1（`SINGLE16_v3`）：主投 **SPE / CC / VEE / MPLR / DLS**；
  - Tier-1 + Tier-1.5 完整版：具备冲刺 **CGO / CC / VEE** 的实质竞争力。
