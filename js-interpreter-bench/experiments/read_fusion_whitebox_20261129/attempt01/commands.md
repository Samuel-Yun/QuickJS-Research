# 复现命令

在本实验目录执行：

```bash
cd /home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/read_fusion_whitebox_20261129/attempt01
```

构建原版 A、冻结 SPARSE、只关闭融合的 NO_FUSE；Release 无插桩，counts 是独立计数/字节码查看构建：

```bash
python3 build.py --modes release counts
```

小样例验证和实际执行字节码快照。每次建立新的 validationNN 目录，不覆盖旧记录：

```bash
python3 validate.py
```

三版全集，每版每项五个新进程；已有记录会复用，从中断处继续。计数另跑完整原 N，每版每项一个新进程：

```bash
python3 measure.py timing
python3 measure.py counts
```

额外零融合对照。该命令只运行一次，目录已存在时会停止，防止覆盖：

```bash
python3 control.py
```

生成逐项 CSV、融合总表、短报告、源码与字节码说明，核对来源及全部原始记录：

```bash
python3 analyze.py
python3 report.py
python3 audit.py
```

按原工具单独查看冻结 A / SPARSE 的 ownRead 字节码（该工具的 method 就是冻结 SPARSE；NO_FUSE 的快照由 validate.py 输出）：

```bash
python3 ../../../on_demand_ctor_cache/tools/bytecode.py demo.js --engine both --function ownRead --function localRead
```

直接运行本轮三版 Release 的示例：

```bash
taskset -c 2 builds/work/A.release/qjs demo.js
taskset -c 2 builds/work/SPARSE.release/qjs demo.js
taskset -c 2 builds/work/SPARSE_NO_FUSE.release/qjs demo.js
```

原始正式计时位于 timing01/raw，原始诊断位于 counts01/raw；analysis 内是全部逐项 CSV 与逐对比值。计数版输出的时间不用于比较性能。重新从零跑另一批，应复制实验脚本到新的 attempt 目录，保留这批结果。
