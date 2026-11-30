# 复现命令

当前目录：

```bash
cd /home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/selective_fuse_20261129/attempt01
```

从空的新 attempt 目录复跑时，按下面顺序执行。已有微测目录不覆盖；已有完整基准记录由 measure.py 从中断处继续。不要在已完成的本批目录中重新选另一份 profile 后混用旧二进制和旧计时。

```bash
python3 build.py --labels A SPARSE SPARSE_NO_FUSE --modes release counts
python3 micro.py parents
python3 train.py
python3 select.py
python3 build.py --labels SELECTIVE_FUSE --modes release counts
python3 validate.py
python3 micro.py selected
python3 micro.py heldout
python3 measure.py counts
python3 measure.py timing
python3 analyze.py
python3 snapshots.py
python3 report.py
python3 audit.py
```

- `micro.py parents`：先短测原 A，固定读取次数后跑稳定、交替、阶段切换；三版各五个新进程，诊断另跑。
- `train.py`：只用 SPARSE 采集原 Octane 17 项和 SunSpider 26 项，计数只在 Run 内开启，原 N 不变。
- `select.py`：固定 1,024 次与 5% 规则，输出 selected_sites.h 和来源记录。只用 training01 与 micro_parents01 中的 SPARSE；不读 heldout01。
- `micro.py selected`：SPARSE、NO_FUSE、SELECTIVE 同批再核对三组输入。
- `micro.py heldout`：同一个交替读点换成稳定或每八次切换的输入；不重新选点。
- `measure.py counts`：补测 NO_FUSE、SELECTIVE 的两套计数；SPARSE 的计数复用同一轮生成 profile 的 43 个进程，不从计数版取性能数字。
- `measure.py timing`：三版同批轮换，43 项各五个新进程，未插桩 Release，CPU 2，Asia/Shanghai、C locale，首次 Run 计入。

只重新生成报告，不重跑性能：

```bash
python3 analyze.py
python3 snapshots.py
python3 report.py
python3 audit.py
```

原始文件：micro_parents01、micro_selected01、heldout01、training01/raw、counts01/raw、timing01/raw。所有计时均记录命令、脚本哈希、二进制哈希、原始 stdout/stderr。

正式候选相对冻结 SPARSE 的补丁：`builds/SELECTIVE_FUSE.release.patch`。构建得到的原始源码包和逐文件哈希也在 builds/。没有改原 benchmarks、冻结源码或默认构建，没有提交或推送。
