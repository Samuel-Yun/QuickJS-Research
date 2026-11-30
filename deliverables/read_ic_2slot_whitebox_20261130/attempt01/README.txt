双槽读 IC 白盒分析，第一版

主文件：双槽读IC_源码白盒分析_v1.pptx
17 页，16:9，全部为可编辑文本、代码框和原生表格。
白底黑字，中文 KaiTi，英文 Times New Roman，代码 DejaVu Sans Mono。
每页备注附口语化讲稿和源码/数据出处，文本副本为 notes.md。

第 1–4 页从一个读点、两种对象布局讲到父版单槽与融合入口。
第 5–7 页完整连续展开双槽版 GET_READ_IC，包括所有回退、学习、异常和栈收尾。
第 8–11 页讲更新、冷读状态、shape 引用、GC 和修改布局后的保护。
第 12–15 页放短微测、阶段切换、DeltaBlue 和 Splay/Tree 的实际计数。
第 16 页放完整 Octane 17 项和 GM，第 17 页放完整 SunSpider 26 项和 GM。

源码依据为 on_demand_ctor_cache/modified 的冻结 SPARSE，以及
experiments/read_ic_2slot_20261130/attempt01/builds/work/READ_IC_2SLOT.release。
生成时核对冻结 manifest 和候选构建的全部源码哈希。
十个代码块经过 token 核对。代码仅调整换行和缩进，宏行尾续行符为阅读方便隐藏。
完整原文和位置保存在 source_blocks.json，代码核对在 content_audit.json。
探测函数和 GC 标记的节选均在页面标题及备注标明，其余主要更新/释放函数完整展示。

数据说明
A 使用 read_fusion_whitebox_20261129/attempt01 的五轮中位数。
父版 SPARSE 与双槽版使用 read_ic_2slot_20261130/attempt01 的同批正式单轮。
比较 A 时跨批次，最后一列只计算双槽相对本批父版的变化，页面上方已注明。
Octane 按 14 个 suite 分层等权 GM，SunSpider 按 26 项等权 GM。
43 项的三版数字及批次标签另存 slide_data.csv。
本次没有重跑全集。cold_trace.js 只补跑四次读取，独立计数存在 cold_counts。
冷读表的逐步状态由源码推演，旁边的总计数来自实际运行。

preview_all.png 为全页预览，preview_1.png 至 preview_17.png 为单页预览。
预览使用保存后的 PPTX XML、Chrome 和本机字体回退生成。
中文预览回退为 AR PL UKai CN，英文回退为 Liberation Serif。
layout_check.json 检查文本越界，final_audit.json 检查所有文字为黑色、表格原生可编辑、数据逐格一致。

在仓库根目录重新生成
python3 deliverables/read_ic_2slot_whitebox_20261130/attempt01/create_pptx.py
python3 deliverables/read_ic_2slot_whitebox_20261130/attempt01/preview_pptx.py

生成依赖 python-pptx。本机已有离线依赖位于 /tmp/read-ic-slide-deps。
