先预热 24 次，再统计同一个静态读取点的 120 次读取。A.x=3，B.x=5，C.x=7。

|样例|版本|读取|融合命中/失配|handler 主槽命中|副槽探测/命中|普通查找|更新|淘汰副槽|
|---|---|---:|---:|---:|---:|---:|---:|---:|
|stable|SPARSE|120|120 / 0|0|0 / 0|0|0|0|
|stable|READ_IC_2SLOT|120|120 / 0|0|0 / 0|0|0|0|
|alternating|SPARSE|120|0 / 120|0|0 / 0|120|120|0|
|alternating|READ_IC_2SLOT|120|60 / 60|0|60 / 60|0|0|0|
|three_shapes|SPARSE|120|0 / 120|0|0 / 0|120|120|0|
|three_shapes|READ_IC_2SLOT|120|0 / 120|0|120 / 0|120|120|120|
|alternating_arg1|SPARSE|120|0 / 0|0|0 / 0|120|120|0|
|alternating_arg1|READ_IC_2SLOT|120|0 / 0|60|60 / 60|0|0|0|
