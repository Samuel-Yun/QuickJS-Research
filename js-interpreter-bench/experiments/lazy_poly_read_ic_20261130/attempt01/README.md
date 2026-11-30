# 惰性多态读 IC

`LAZY_POLY_READ_IC.patch` 以冻结 SPARSE 为基线，复用紧凑单槽的 shape ID。策略只接在 `get_field_rdi` 的自有普通数据属性路径。接收者和直接原型的 `get_field2_rdi` 沿用紧凑单槽代码。

位点仍是 16B。空 shape ID 表示尚未学习；槽号高两位区分 MONO、STRIKE1、POLY 和 MEGA。MONO 第一次遇到另一种可缓存布局时保留主槽，设 strike。主槽读取命中时清除 strike。下一次可缓存失配如果还带着 strike，才分配池条目并装入主布局和当前布局。第一次失配只置位，不记录那次的布局和槽号。分配失败返回 MONO，当前 JS 读值照常交付。

每个函数字节码多一个可空指针，完整结构体从 160B 到 168B。位点升级后，槽号字段的低 30 位保存池下标，原先在自有读闲置的 holder ID 字段保存主布局的槽号。主布局仍可走融合。其余布局由该函数池中的 4-way 条目处理，主槽计入四个槽。每个条目 32B，每个池表头 8B，容量按倍数增长。池只存整数，字节码释放时一并释放。

第五种可缓存布局触发 MEGA，位点清除主 ID，后续跳过融合 ID 比较和侧池探测。已经拿到的池条目随函数统一释放。共享写入在 MONO/STRIKE1 可继续复用主槽，读取位点升级以后由原属性设置流程处理。便携字节码保存时照旧恢复属性 atom，加载时重新开始学习。

验证包括 1000:1 偶发失配、严格 A/B 交替、四种布局、五种布局、同一函数的多个位点、共享写回退、只读属性、getter、Proxy、池分配失败和普通/ROM 字节码加载。最初只调低内存上限时，已有 arena 仍可分配小块。修正的测试占满对应 size class 后才触发实际失败，先前记录保留为 `validation/allocator.initial_fixture.json`。

在本目录执行以下命令。正式测试 43 项各一个新版 Release 进程。历史 SPARSE 和 16B 单槽用作两列对照。独立计数覆盖七个重点项目和出现较大回退的 Gameboy。

```bash
python3 build_lazy.py release counts sanitize
python3 run_lazy.py validate
python3 run_lazy.py sanitize
python3 run_lazy.py release
python3 run_lazy.py counts
python3 run_lazy.py report
```

`results.md` 和两份 CSV 提供全量数据。原始输出在 `release/`、`counts/`、`validation/`。
