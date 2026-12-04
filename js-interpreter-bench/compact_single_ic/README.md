# COMPACT_SINGLE_IC

中文名为「紧凑单槽 IC」。每个属性读取位点使用 16 B，只保留一个缓存记录。记录用指针最低位区分自有属性的 shape 和原型读取记录。配套的 `v6_get_arg0`、`v6_get_loc0` 仍可在自有属性命中时直接完成读取。

## 冻结身份

2026-12-03 冻结，原实验标签为 `SINGLE16_v3`。父版是 [EVAL_AWARE_IC](../eval_aware_ic/README.md)，即同批实验的 24 B 双槽对照。后续使用 `COMPACT_SINGLE_IC` 时，以本目录的归档和清单为准。

| 文件 | 内容 |
|---|---|
| [源码包](COMPACT_SINGLE_IC-source.tar.gz) | 44 个 Release 源码文件，可独立构建 qjs 和 qjsc |
| [相对父版补丁](EVAL_AWARE_IC-to-COMPACT_SINGLE_IC.patch) | 6 个变动文件，可用 `patch -p1` 应用到解压后的父版源码 |
| [manifest.json](manifest.json) | 源码、补丁、源码包和实测二进制的 SHA-256，以及构建和测量出处 |
| [四相位数据](results/) | 43 项逐项结果、344 条同批原始记录和整体 GM |
| [定向检查](tests/single_slot.js) | 自有读、原型读、状态切换、共享写入与 GC 循环 |

## 四相位成绩

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
| EVAL_AWARE_IC | 43.7234 | 11.9737 |
| COMPACT_SINGLE_IC | 43.4303（−0.67%） | 11.8480（−1.05%） |

单位为 ms/Run，括号相对同批双槽父版。相对历史四相位原版 A，Octane 和 SunSpider 分别快 **15.25%** 和 **3.03%**，两套耗时比等权几何平均下降 **9.35%**。正式成绩沿用 [原同批实验](../experiments/single_vs_2slot_v3_20261203/attempt01/results.md) 的记录。

## 编译与检查

在本目录执行。实测版使用 GCC 15.2.0。

```bash
mkdir -p build
tar -xzf COMPACT_SINGLE_IC-source.tar.gz -C build
make -C build -j8 -o repl.c qjs qjsc
./build/qjs --std tests/single_slot.js
```

通过后输出 `SINGLE16_TEST_OK`，这是原测试脚本保留的标记。

冻结时从归档重建了 qjs 和 qjsc。qjs 的 `.text` 和 `.rodata` 与默认实测二进制逐字节一致，定向检查和 `qjsc -c` 均通过。给冻结父版应用补丁后，44 个源码文件的 SHA-256 与归档一致。
