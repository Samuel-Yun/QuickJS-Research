# 三版实际执行字节码

从运行后的私有执行镜像读取。完整输出：[SPARSE](SPARSE.txt) · [SPARSE_NO_FUSE](SPARSE_NO_FUSE.txt) · [SELECTIVE_FUSE](SELECTIVE_FUSE.txt)

|输入|版本|前缀 PC / opcode|读 PC / opcode|
|---|---|---|---|
|stable|SPARSE|32 v6_get_loc0|33 get_field_rdi|
|alternating|SPARSE|32 v6_get_loc0|33 get_field_rdi|
|phased|SPARSE|32 v6_get_loc0|33 get_field_rdi|
|stable|SPARSE_NO_FUSE|32 get_loc0|33 get_field_rdi|
|alternating|SPARSE_NO_FUSE|32 get_loc0|33 get_field_rdi|
|phased|SPARSE_NO_FUSE|32 get_loc0|33 get_field_rdi|
|stable|SELECTIVE_FUSE|32 v6_get_loc0|33 get_field_rdi|
|alternating|SELECTIVE_FUSE|32 get_loc0|33 get_field_rdi|
|phased|SELECTIVE_FUSE|32 v6_get_loc0|33 get_field_rdi|

SELECTIVE 只把 alternatingLoop 的前缀留为普通 get_loc0，后面的 get_field_rdi 和 IC 记录仍在。稳定和阶段切换仍是 v6_get_loc0。缓存已填充只说明最终状态；实际尝试、命中、回退和更新看独立计数。
