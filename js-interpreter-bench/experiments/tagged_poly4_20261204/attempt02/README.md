# METHOD_PIC4

冻结版 `COMPACT_SINGLE_IC` 的后续对照。本实验只给 `get_field2_rdi` 增加四槽缓存。该指令读取属性后保留接收者，常用于方法调用。每个读点仍占 16 B，遇到第二种可缓存布局才申请 104 B 的多态表。表中既能记自有数据属性，也能记通过原型找到的数据属性。

`get_field_rdi` 的单槽及 `V6_PREPARED_BORROW` 融合沿用父版。两种读指令的常规属性查找都保留在解释器循环内。方法读点发生单态失配且已有四槽表时，才调用一次外置探测。探测验证接收者 shape 和原型 epoch，返回属性槽地址。调用者马上复制当前值。探测期间不会分配、替换记录或释放引用。没有命中计数或命中后调整槽位的写入。

[补丁](COMPACT_SINGLE_IC-to-METHOD_PIC4.patch) · [四槽实现](poly.inc) · [白盒测试](poly_state.c) · [反汇编统计](assembly.json)

## 默认相位结果

| 套件 | 项目数 | COMPACT_SINGLE_IC | METHOD_PIC4 | 耗时变化 |
|---|---:|---:|---:|---:|
| Octane | 17 | 43.2815 | 43.6798 | +0.92% |
| SunSpider | 26 | 11.8667 | 11.9523 | +0.72% |
| AWFY | 14 | 972.9355 | 977.9730 | +0.52% |
| WTB | 9 | 671.5847 | 675.4724 | +0.58% |

单位为 ms/Run。[逐项结果](results.md)包含全部 66 项，[原始记录](samples.json)包含 132 次运行。

## 复现

```sh
python3 bench.py release sanitize assembly verify measure
python3 phases.py build measure
```

第一条命令用冻结清单核对源码，分别构建两版，并用 Release 和 ASan/UBSan 验证语义和字节码往返。当前环境的 LeakSanitizer 未运行。语义验证涵盖融合字节码、连续切换四种布局、溢出替换、原型变化和 getter、混合自有/原型槽、Proxy 和循环引用回收。

计时使用未插桩的 Release，CPU 2，C locale，Asia/Shanghai。Octane 17 项用 14 套件分层等权 GM，SunSpider 26 项等权 GM。AWFY 14 项和 Web Tooling Benchmark 9 项复用仓库上一轮本地驱动，各自计算等权 GM。每项每版一个新进程，交换执行顺序，沿用各套件的输入、参数与校验。

四相位对照只复测脚本列出的 10 个项目。相位是 `JS_CallInternal` 的入口地址对 64 取模。父版使用冻结清单已核对的相位二进制，候选只插入一段不会被执行的填充函数。两版都使用本批默认相位数据，再各跑其余三个相位。相位反映对代码布局变化的敏感度。

## 定向四相位结果

| 套件 | 项目 | 配对耗时变化中位数 | 候选更快的相位 |
|---|---|---:|---:|
| octane | Richards | +1.11% | 1/4 |
| octane | DeltaBlue | -0.14% | 2/4 |
| octane | RayTrace | +2.10% | 0/4 |
| octane | Splay | +2.79% | 0/4 |
| octane | Typescript | +1.10% | 0/4 |
| sunspider | 3d-raytrace | +1.49% | 0/4 |
| sunspider | access-nbody | +6.61% | 0/4 |
| awfy | DeltaBlue | +0.21% | 2/4 |
| awfy | Richards | +0.34% | 2/4 |
| wtb | acorn-wtb | -0.07% | 2/4 |

四相位方向混合的项目包括 Octane DeltaBlue、AWFY Richards 和 WTB acorn。SunSpider 3d-raytrace 的明显回退没有重现，但四相位仍均慢。access-nbody 则在四相位都慢 5% 以上。基于上述结果，本次的叠加条件未满足。

[四相位逐项 CSV](phases/comparison.csv) · [四相位原始记录](phases/samples.json)
