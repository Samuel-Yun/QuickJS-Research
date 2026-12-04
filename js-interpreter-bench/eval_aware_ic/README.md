# EVAL_AWARE_IC

中文名为「按来源准备的 IC」。静态和模块函数在编译时准备 IC，普通 eval 来源函数延迟到第二次安全入口。这个版本也保留原有的 TypedArray 专用指令与新增数值类型快路，索引读助手按值返回结果。

## 冻结身份

这是 2026-12-03 冻结的性能候选，原实验标签为 `TYPED_EVAL_LAZY_v3`，父版为 `ORTHO_INIT_NEST`。后续提到「冻结的 EVAL_AWARE_IC」时，源码以本目录的归档和哈希清单为准。

后续同批四相位实验以本版本的 24 B 双槽实现为对照，[COMPACT_SINGLE_IC（紧凑单槽 IC）](../compact_single_ic/README.md) 的 Octane 和 SunSpider GM 分别快 0.67% 和 1.05%。其原实验标签为 `SINGLE16_v3`，目前两套等权综合成绩最好。

| 文件 | 内容 |
|---|---|
| [EVAL_AWARE_IC-source.tar.gz](EVAL_AWARE_IC-source.tar.gz) | 44 个经过核对的 Release 源文件，足以构建 qjs 和 qjsc |
| [独立补丁](ORTHO_INIT_NEST-to-EVAL_AWARE_IC.patch) | 从父版到本版，涉及 `quickjs.c` 和 `typed.inc` |
| [manifest.json](manifest.json) | 源码、归档、补丁和已测二进制的 SHA-256，以及构建参数和测量出处 |
| [results](results/) | 和冻结父版同批的 43 项四相位逐项数据、344 条原始记录及整体 GM |

## 成绩

| 四相位 GM（ms/Run） | Octane | SunSpider |
|---|---:|---:|
| ORTHO_INIT_NEST | 44.2927 | 11.9567 |
| EVAL_AWARE_IC | 43.7415（−1.24%） | 11.9819（+0.21%） |

表内百分比相对同批父版。相对历史四相位原版 A，Octane 快 14.64%，SunSpider 快 1.93%，两套耗时比等权几何平均快 8.51%。冻结沿用这些实测成绩。

## 编译

在本目录执行以下命令。正式 Release 使用 GCC 15.2.0。

```bash
mkdir -p build
tar -xzf EVAL_AWARE_IC-source.tar.gz -C build
make -C build -j2 -o repl.c qjs qjsc
./build/qjs --help
```

冻结时从归档重新编译了 qjs 和 qjsc，示例输出与实测版本一致。对父版应用补丁后，44 个源码文件的哈希也全部与归档一致。
