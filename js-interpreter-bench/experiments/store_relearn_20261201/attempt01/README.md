# 纯覆写写点重新学习

基线为上一轮默认编译的 `ORTHO_3_STORE`。构建脚本重新生成父版并核对源码哈希。候选 `STORE_RELEARN` 只改已有可写自有数据字段的缓存更新条件，补丁相对父版。

`access-nbody` 的 `Body` 是工作函数内部声明。每个 Run 生成新的 `Body.prototype`，从而使用新的对象 shape。同一个已准备的写位点保留上个 Run 的缓存，父版的 `!site->to` 将它锁在第一个已学布局上。

新的条件是 `!site->from`。纯覆写点换布局时发布新 shape 和槽号，转换计划仍由原有规则管理。已有属性赋值先提交，再释放旧 shape，避免释放过程触发原生析构时还需要用旧属性指针。

正式计时固定 CPU 2，C locale，Asia/Shanghai。两版每项各启动一个新进程，逐项交替先后，先测 nbody。初次 Run 计入。使用原输入、N 和校验。Octane 按 14 个 suite 分层等权，SunSpider 按 26 项等权。

```sh
python3 relearn.py release validate time report
python3 relearn.py counts validate-counts diagnose report
python3 relearn.py sanitize validate-sanitize
```

各版本目录保存构建源文件哈希、原始计时和定向计数。计数和 ASan/UBSan 用独立构建。两套完整逐项表和整体 GM 在 `results.md`、`octane.csv` 和 `sunspider.csv`。

## 本轮实测

nbody 两版均进入写 IC 43,202,432 次。父版覆写命中 337,500 次（0.7812%），重新学习版命中 43,200,000 次（99.9944%）。学习次数从 12 增到 1,536，恰好是 128 个 Run 各 12 次。新增转换命中均为 507 次。

未插桩 Release 的 nbody 从 11.6553 降到 11.4487 ms/Run（−1.77%）。相比上一批的 SPARSE 仍慢 8.24%，属于跨批次比较。nbody 单项按 26 项等权折算，给 SunSpider GM 带来约 −0.07%。整套 SunSpider GM 变化为 −0.39%，Octane 为 +0.44%，计时均为同批单轮。

Richards 的覆写计数一致。RayTrace 新增直写计数一致，覆写学习从 7 次增至 19,718 次。DeltaBlue 的覆写学习从 24 次增至 11,280 次。这些计数说明重新学习也发生在其它写点。单轮时序只用于筛选。

16 个布局阶段的定向测试中，父版 800 次写入命中 49 次，候选命中 784 次。针对新增转换的定向测试，两版都保住原转换。差分语义、ROM 加载及 ASan/UBSan 均通过。
