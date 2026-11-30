# 三版字节码与实际 C 代码

以下 C 源码均直接从冻结包提取。诊断版只加计数，不改变守卫或更新条件。

## 最小脚本

```js
function ownRead(o) { return o.x; }
function localRead(o) { var obj = o; var bias = 0; return obj.x + bias; }
function branchRead(a, b, flag) { return (flag ? b : a).x; }
var a = {x: 3, a: 0}, b = {x: 5, b: 0};
var result = 0;
for (var i = 0; i < 20; i++) {
    result += ownRead(a) + localRead(a);
    result += branchRead(a, b, i & 1);
}
print(result);
```

## A：实际执行缓冲区快照

```text
函数 [1] ownRead  parent=0  args=1 locals=0 bytes=7
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg0                    (o)
000001  get_field                  x
000006  return                     

函数 [2] localRead  parent=0  args=1 locals=2 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg0                    (o)
000001  put_loc0                    (obj)
000002  push_0                     0
000003  put_loc1                    (bias)
000004  get_loc0                    (obj)
000005  get_field                  x
000010  get_loc1                    (bias)
000011  add                        
000012  return                     

函数 [3] branchRead  parent=0  args=3 locals=0 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg2                    (flag)
000001  if_false8                  ->6
000003  get_arg1                    (b)
000004  goto8                      ->7
000006  get_arg0                    (a)
000007  get_field                  x
000012  return
```

## SPARSE：实际执行缓冲区快照

```text
函数 [1] ownRead  parent=0  args=1 locals=0 bytes=7
offset  opcode                     操作数
------------------------------------------------------------------------
000000  v6_get_arg0                
000001  get_field_rdi              x  IC[0] delta=6
000006  return                     
  IC[0] x: 自有字段, offset=0

函数 [2] localRead  parent=0  args=1 locals=2 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg0                    (o)
000001  put_loc0                    (obj)
000002  push_0                     0
000003  put_loc1                    (bias)
000004  v6_get_loc0                
000005  get_field_rdi              x  IC[0] delta=10
000010  get_loc1                    (bias)
000011  add                        
000012  return                     
  IC[0] x: 自有字段, offset=0

函数 [3] branchRead  parent=0  args=3 locals=0 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg2                    (flag)
000001  if_false8                  ->6
000003  get_arg1                    (b)
000004  goto8                      ->7
000006  v6_get_arg0                
000007  get_field_rdi              x  IC[0] delta=8
000012  return                     
  IC[0] x: 自有字段, offset=0
```

## SPARSE_NO_FUSE：实际执行缓冲区快照

```text
函数 [1] ownRead  parent=0  args=1 locals=0 bytes=7
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg0                    (o)
000001  get_field_rdi              x  IC[0] delta=6
000006  return                     
  IC[0] x: 自有字段, offset=0

函数 [2] localRead  parent=0  args=1 locals=2 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg0                    (o)
000001  put_loc0                    (obj)
000002  push_0                     0
000003  put_loc1                    (bias)
000004  get_loc0                    (obj)
000005  get_field_rdi              x  IC[0] delta=10
000010  get_loc1                    (bias)
000011  add                        
000012  return                     
  IC[0] x: 自有字段, offset=0

函数 [3] branchRead  parent=0  args=3 locals=0 bytes=13
offset  opcode                     操作数
------------------------------------------------------------------------
000000  get_arg2                    (flag)
000001  if_false8                  ->6
000003  get_arg1                    (b)
000004  goto8                      ->7
000006  get_arg0                    (a)
000007  get_field_rdi              x  IC[0] delta=8
000012  return                     
  IC[0] x: 自有字段, offset=0
```

## A：加载参数和局部变量

```c
        CASE(OP_get_arg0): *sp++ = JS_DupValue(ctx, arg_buf[0]); BREAK;
        CASE(OP_get_loc0): *sp++ = JS_DupValue(ctx, var_buf[0]); BREAK;
```

## A：原属性读取宏（完整宏）

```c
#define GET_FIELD_INLINE(name, keep, is_length)                         \
            {                                                           \
                JSValue val, obj;                                       \
                JSAtom atom;                                            \
                JSObject *p;                                            \
                JSProperty *pr;                                         \
                JSShapeProperty *prs;                                   \
                                                                        \
                if (is_length) {                                        \
                    atom = JS_ATOM_length;                              \
                } else {                                                \
                    atom = get_u32(pc);                                 \
                    pc += 4;                                            \
                }                                                       \
                                                                        \
                obj = sp[-1];                                           \
                if (likely(JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT)) {   \
                    p = JS_VALUE_GET_OBJ(obj);                          \
                    for(;;) {                                           \
                        prs = find_own_property(&pr, p, atom);          \
                        if (prs) {                                      \
                            /* found */                                 \
                            if (unlikely(prs->flags & JS_PROP_TMASK))   \
                                    goto name ## _slow_path;            \
                            val = JS_DupValue(ctx, pr->u.value);        \
                            break;                                      \
                        }                                               \
                        if (unlikely(p->is_exotic)) {                   \
                            /* XXX: should avoid the slow path for arrays \
                               and typed arrays by ensuring that 'prop' is \
                               not numeric */                           \
                            obj = JS_MKPTR(JS_TAG_OBJECT, p);           \
                            goto name ## _slow_path;                    \
                        }                                               \
                        p = p->shape->proto;                            \
                        if (!p) {                                       \
                            val = JS_UNDEFINED;                         \
                            break;                                      \
                        }                                               \
                    }                                                   \
                } else {                                                \
                name ## _slow_path:                                     \
                    sf->cur_pc = pc;                                    \
                    val = JS_GetPropertyInternal(ctx, obj, atom, sp[-1], 0); \
                    if (unlikely(JS_IsException(val)))                  \
                        goto exception;                                 \
                }                                                       \
                if (keep) {                                             \
                    *sp++ = val;                                        \
                } else {                                                \
                    JS_FreeValue(ctx, sp[-1]);                          \
                    sp[-1] = val;                                       \
                }                                                       \
            }
```

## SPARSE：准备阶段的前缀与读指令改写

```c
        /* The following instruction is still ordinary, not rewritten yet.
           Both replacements preserve instruction lengths and branch entries. */
        if ((op == OP_get_loc0 || op == OP_get_arg0) &&
            pos + 1 < b->byte_code_len && pc[1] == OP_get_field) {
            *pc = (op == OP_get_loc0) ? OP_v6_get_loc0 : OP_v6_get_arg0;
        }
        if (op == OP_get_field || op == OP_get_field2) {
            b->read_ic_sites[index].atom = get_u32(pc + 1);
            *pc = (op == OP_get_field) ? OP_get_field_rdi : OP_get_field2_rdi;
            last_read = &b->read_ic_sites[index];
            put_u32(pc + 1, (uint8_t *)&b->read_ic_sites[index++] - (pc + 1));
        }
```

## SPARSE：融合入口（完整宏）

```c
#define V6_PREPARED_BORROW(slot) do {                                    \
    JSValueConst receiver = (slot);                                    \
    if (JS_VALUE_GET_TAG(receiver) == JS_TAG_OBJECT) {                   \
        JSObject *object = JS_VALUE_GET_OBJ(receiver);                  \
        ReadICSite *site = (ReadICSite *)(pc + 1 + get_u32(pc + 1));      \
        if (object->class_id == JS_CLASS_OBJECT && !object->is_exotic && \
            site->shape == object->shape) {                            \
            *sp++ = JS_DupValue(ctx, object->prop[site->prop_offset].u.value); \
            pc += 5;                                                   \
            break;                                                     \
        }                                                              \
    }                                                                  \
    *sp++ = JS_DupValue(ctx, receiver);                                 \
} while (0)
```

```c
        CASE(OP_v6_get_loc0): V6_PREPARED_BORROW(var_buf[0]); BREAK;
        CASE(OP_v6_get_arg0): V6_PREPARED_BORROW(arg_buf[0]); BREAK;
```

## NO_FUSE：相对冻结 SPARSE 的全部正式改动

```diff
--- a/read_ic_prepare.inc
+++ b/read_ic_prepare.inc
@@ -38,10 +38,7 @@
         op = *pc;
         /* The following instruction is still ordinary, not rewritten yet.
            Both replacements preserve instruction lengths and branch entries. */
-        if ((op == OP_get_loc0 || op == OP_get_arg0) &&
-            pos + 1 < b->byte_code_len && pc[1] == OP_get_field) {
-            *pc = (op == OP_get_loc0) ? OP_v6_get_loc0 : OP_v6_get_arg0;
-        }
+        /* NO_FUSE: retain ordinary argument/local loads; read IC unchanged. */
         if (op == OP_get_field || op == OP_get_field2) {
             b->read_ic_sites[index].atom = get_u32(pc + 1);
             *pc = (op == OP_get_field) ? OP_get_field_rdi : OP_get_field2_rdi;
```

## SPARSE / NO_FUSE 共用的读 IC handler（完整文件）

```c
/* The miss body below retains upstream GET_FIELD_INLINE's normal search. */
#define GET_READ_IC(name, keep)                                          \
    {                                                                   \
        uint32_t delta = get_u32(pc), offset;                            \
        ReadICSite *site = (ReadICSite *)(pc + delta);                   \
        JSValue obj = sp[-1], val;                                      \
        JSAtom atom;                                                    \
        JSObject *p, *origin;                                           \
        JSProperty *pr;                                                 \
        JSShapeProperty *prs;                                           \
        RDI_DLOCAL((uint32_t)(site - b->read_ic_sites));                  \
        pc += 4;                                                        \
        RDI_QUERY();                                                    \
        if (likely(JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT)) {            \
            p = JS_VALUE_GET_OBJ(obj);                                  \
            if (p->class_id == JS_CLASS_OBJECT && !p->is_exotic) {        \
                if (keep && site->holder_shape) {                       \
                    JSObject *holder = p->shape->proto;                 \
                    if (site->shape == p->shape && holder &&            \
                        holder->class_id == JS_CLASS_OBJECT && !holder->is_exotic && \
                        site->holder_shape == holder->shape) {          \
                        val = JS_DupValue(ctx, holder->prop[site->prop_offset].u.value); \
                        goto name ## _done;                            \
                    }                                                  \
                    offset = UINT32_MAX;                               \
                } else {                                               \
                    offset = rdi_probe(site, p->shape RDI_DARG(d));      \
                }                                                      \
                if (offset != UINT32_MAX) {                             \
                    RDI_COUNT(hits);                                   \
                    val = JS_DupValue(ctx, p->prop[offset].u.value);     \
                    goto name ## _done;                                \
                }                                                       \
                RDI_COUNT(shape_misses);                               \
            }                                                           \
        }                                                               \
        RDI_COUNT(fallback);                                            \
        atom = site->atom;                                              \
        if (likely(JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT)) {            \
            p = origin = JS_VALUE_GET_OBJ(obj);                         \
            for (;;) {                                                  \
                prs = find_own_property(&pr, p, atom);                   \
                if (prs) {                                              \
                    if (unlikely(prs->flags & JS_PROP_TMASK)) {          \
                        RDI_REASON(descriptor);                        \
                        goto name ## _slow;                            \
                    }                                                   \
                    val = JS_DupValue(ctx, pr->u.value);                \
                    if (p != origin) {                                 \
                        RDI_REASON(inherited);                         \
                        if (keep && p == origin->shape->proto &&       \
                            origin->class_id == JS_CLASS_OBJECT && !origin->is_exotic && \
                            p->class_id == JS_CLASS_OBJECT && !p->is_exotic && \
                            origin->shape->is_hashed && p->shape->is_hashed) \
                            v6_proto_update(ctx, site, origin->shape, p->shape, pr - p->prop); \
                    }                                                  \
                    else if (p->class_id != JS_CLASS_OBJECT || p->is_exotic) { RDI_REASON(special); } \
                    else if (!p->shape->is_hashed) { RDI_REASON(unhashed); } \
                    else {                                              \
                        RDI_REASON(own_miss);                           \
                        rdi_update(ctx, site, p->shape, pr - p->prop RDI_DARG(d)); \
                    }                                                   \
                    break;                                              \
                }                                                       \
                if (unlikely(p->is_exotic)) {                           \
                    RDI_REASON(special);                               \
                    obj = JS_MKPTR(JS_TAG_OBJECT, p);                   \
                    goto name ## _slow;                                \
                }                                                       \
                p = p->shape->proto;                                    \
                if (!p) { RDI_REASON(missing); val = JS_UNDEFINED; break; } \
            }                                                           \
        } else {                                                        \
            RDI_REASON(primitive);                                     \
        name ## _slow:                                                  \
            sf->cur_pc = pc;                                            \
            val = JS_GetPropertyInternal(ctx, obj, atom, sp[-1], 0);     \
            if (unlikely(JS_IsException(val))) goto exception;          \
        }                                                               \
    name ## _done:                                                      \
        if (keep) { *sp++ = val; }                                      \
        else { JS_FreeValue(ctx, sp[-1]); sp[-1] = val; }                \
    }
        CASE(OP_get_field_rdi):
            GET_READ_IC(get_field_rdi, 0);
            BREAK;
        CASE(OP_get_field2_rdi):
            GET_READ_IC(get_field2_rdi, 1);
            BREAK;
#undef GET_READ_IC
```

branchRead 的偏移 4 会跳到偏移 7，绕过偏移 6 的加载/融合前缀。因此直接进入读指令的那一半读取，不计为组合或融合尝试。验证程序对此有精确断言。

localRead 额外保留一个值为 0 的局部量，是为了避免编译器把紧邻的 put_loc0/get_loc0 合并为 set_loc0；展示和统计的始终是实际最终字节码。

快照里的 IC 已填充只证明最终状态；是否命中由独立动态计数证明。保存/加载与字节码格式没有改动。
