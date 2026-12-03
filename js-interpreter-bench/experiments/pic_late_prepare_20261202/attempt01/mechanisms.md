# 关键工作负载的独立计数

## TYPED_LAZY

| 项目 | new_typed_get | new_typed_put | late_prepare | proto_extra_fill | proto_extra_hit | method_fused | own_pic_upgrade | own_pic_hit | write_alt_hit | numeric_fast | nested_fast | nested_child_fast |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|RayTrace|0|0|40|0|0|0|0|0|0|5,046,731|1,950,956|1,524,727|
|PdfJS|1,677,356|2,558,975|292|0|0|0|0|0|0|0|0|0|
|Mandreel|25,839,726|15,537,181|93|0|0|0|0|0|0|0|0|0|
|Gameboy|531,350|6,387,670|373|0|0|0|0|0|0|0|0|0|
|CodeLoad.Closure|0|0|6|0|0|0|0|0|0|0|0|0|
|CodeLoad.JQuery|0|0|16,912|0|0|0|0|0|0|0|0|0|

## PROTO_PIC

| 项目 | new_typed_get | new_typed_put | late_prepare | proto_extra_fill | proto_extra_hit | method_fused | own_pic_upgrade | own_pic_hit | write_alt_hit | numeric_fast | nested_fast | nested_child_fast |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|Richards|0|0|32|3|4,346,877|6,121,441|0|0|0|0|0|0|
|DeltaBlue|0|0|68|50|8,564,694|12,233,164|0|0|0|0|0|0|
|RayTrace|0|0|40|1|164,862|115,708|0|0|0|5,046,731|1,950,956|1,524,727|
|PdfJS|1,677,356|2,558,975|292|42|179,076|38,267|0|0|0|0|0|0|
|Typescript|0|0|636|8,845|388,690|2,686,415|0|0|0|0|0|0|

## READ_WRITE_PIC

| 项目 | new_typed_get | new_typed_put | late_prepare | proto_extra_fill | proto_extra_hit | method_fused | own_pic_upgrade | own_pic_hit | write_alt_hit | numeric_fast | nested_fast | nested_child_fast |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|Richards|0|0|32|3|4,346,877|6,121,441|0|0|0|0|0|0|
|DeltaBlue|0|0|68|50|8,564,694|12,233,164|0|0|212,979|0|0|0|
|RayTrace|0|0|40|1|164,862|115,708|1|761,579|23,295|5,046,731|1,950,956|1,524,727|
|EarleyBoyer.Boyer|0|0|32|0|0|0|0|0|0|0|0|0|
|Typescript|0|0|636|8,845|388,690|2,686,415|218|2,903,391|495,496|0|0|0|
|access-nbody|0|0|12|508|572,516|576,338|44|83,670,328|42,862,754|0|0|0|

