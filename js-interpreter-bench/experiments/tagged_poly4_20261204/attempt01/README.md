# TAGGED_POLY4_IC

从冻结的 COMPACT_SINGLE_IC 独立派生。构建时核对父版源码包、包内 44 个文件及 GCC 15.2.0 版本。Octane 和 SunSpider 都用 GCC Release 实测父版和候选。

## 单轮结果

| 套件 | COMPACT_SINGLE_IC | TAGGED_POLY4_IC | 耗时变化 |
|---|---:|---:|---:|
| Octane GM | 43.18529 | 43.83731 | +1.51% |
| SunSpider GM | 11.83553 | 12.06149 | +1.91% |

最大回退是 Octane 的 RayTrace（+5.89%）和 SunSpider 的 3d-raytrace（+24.56%），最大改善分别是 Mandreel（−3.00%）和 bitops-bits-in-byte（−3.14%）。剔除 3d-raytrace，SunSpider 其余 25 项的 GM 仍慢 1.09%。两套单轮筛选均未见净收益。

## 读点怎样迁移

- 每个读点仍是 16 B。指针低两位区分空位点或单态自有属性、单态原型属性和多态表。现有融合指令与共享写仍直接比较单态 shape 指针。
- 第二种可缓存的 shape 才申请 104 B 的四槽表。新布局进第 0 槽，旧布局进第 1 槽。表满后轮换替换，原型版本过期时可以更新同一 shape 的记录。
- 四槽同时处理自有数据属性和原型数据属性。原型命中还要核对属性名所在桶的 epoch，然后从 holder 的当前槽取值。只读自有属性的多态表不需要访问 epoch 或 holder 数组。布局把普通探测所需字段放在前 54 B，分配地址采用普通对齐。
- 连续命中第 0 槽 1,024 次后把该槽移回单态记录。先复制读出的值，再释放其他槽持有的引用。探测按值返回 `JSValue`，未命中用内部 `JS_UNINITIALIZED` 表示。缓存分配失败时按正常查找所得的结果继续执行。
- 单态快路留在解释器，失配后进入外置函数。这个函数先试多态记录，仍失配就执行原来的按名查找。字节码格式、融合规则、写 IC 和构造 IC 沿用父版。

核心实现见 [poly.inc](poly.inc)，完整改动见 [补丁](COMPACT_SINGLE_IC-to-TAGGED_POLY4_IC.patch)。[反汇编统计](assembly.json) 直接数 `JS_CallInternal` 的机器指令。两版的固定栈帧都是 `0x288`（648 B），静态指令为 10,718 → 10,527。

## 复现

在本目录运行以下命令：

```sh
python3 build_poly4.py release
python3 build_poly4.py assembly
python3 build_poly4.py sanitize
python3 run.py verify
python3 run.py verify-sanitize
python3 run.py measure
```

验证输出保存在 `TAGGED_POLY4_IC/validation/`。内容包括仓库已有读属性与语义测试、真实四槽记录的检查，以及编译为 C 再加载执行的字节码往返。ASan 和 UBSan 已通过。当前运行环境下 LeakSanitizer 无法运行，泄漏检测单独未测。计时使用未插桩的 Release，每项每版一个新进程，互换出场顺序，固定 CPU 2、`Asia/Shanghai` 和 C locale。沿用原始输入、N、校验和 Run 边界，首次 Run 计入。Octane 按 14 个 suite 分层等权算 GM，SunSpider 按 26 项等权算 GM。

逐项耗时见 [results.md](results.md)，CSV 见 [Octane](octane.csv) 和 [SunSpider](sunspider.csv)。[samples.json](samples.json) 记录 86 个进程的完整输出，`protocol.json` 记录运行顺序。已完成且匹配输入和二进制哈希的计时会被复用。
