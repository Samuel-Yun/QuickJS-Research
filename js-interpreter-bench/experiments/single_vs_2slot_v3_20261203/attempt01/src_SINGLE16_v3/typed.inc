/* Only reached by an ordinary indexed handler after its dense path misses. */
static inline uint32_t typed_disabled_mask(const JSFunctionBytecode *b,
                                           const uint8_t *pc)
{
    uint32_t pos = pc - b->byte_code_buf - 1;
    return UINT32_C(1) << ((pos * UINT32_C(2654435761)) >> 27);
}

static no_inline void typed_deopt(JSFunctionBytecode *b, const uint8_t *pc, uint8_t op)
{
    b->typed_disabled |= typed_disabled_mask(b, pc);
    b->byte_code_buf[pc - b->byte_code_buf - 1] = op;
    REF_COUNT(W_REF_DEOPT);
}

/* Only the ordinary indexed handler's non-array path calls these helpers. */
static force_inline BOOL typed_extra_access(JSContext *ctx, JSFunctionBytecode *b,
                                           const uint8_t *pc, JSValueConst obj,
                                           JSValueConst key, JSValueConst val,
                                           JSValue *out, unsigned first,
                                           BOOL write)
{
    if (JS_VALUE_GET_TAG(key) != JS_TAG_INT)
        return FALSE;
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    unsigned kind = p->class_id;
    if (kind < JS_CLASS_INT8_ARRAY || kind > JS_CLASS_FLOAT64_ARRAY)
        return FALSE;
    uint32_t index = JS_VALUE_GET_INT(key);
    if (index >= (uint32_t)p->u.array.count)
        return FALSE;

    switch (kind) {
    case JS_CLASS_UINT8_ARRAY:
    case JS_CLASS_INT32_ARRAY:
    case JS_CLASS_FLOAT64_ARRAY:
        if (!b->read_only_bytecode &&
            !(b->typed_disabled & typed_disabled_mask(b, pc))) {
            unsigned slot = kind == JS_CLASS_UINT8_ARRAY ? 0 :
                            kind == JS_CLASS_INT32_ARRAY ? 1 : 2;
            b->byte_code_buf[pc - b->byte_code_buf - 1] = first + slot;
            REF_COUNT(W_REF_FILL);
        }
        return FALSE;
#define TYPED_INTEGER(kind, load, store, box)                              \
    case JS_CLASS_##kind##_ARRAY:                                         \
        if (write) {                                                      \
            if (JS_VALUE_GET_TAG(val) != JS_TAG_INT)                       \
                return FALSE;                                             \
            p->u.array.u.store[index] = JS_VALUE_GET_INT(val);              \
        } else {                                                          \
            *out = box(ctx, p->u.array.u.load[index]);                      \
        }                                                                 \
        break;
    TYPED_INTEGER(INT8, int8_ptr, uint8_ptr, JS_NewInt32)
    TYPED_INTEGER(INT16, int16_ptr, uint16_ptr, JS_NewInt32)
    TYPED_INTEGER(UINT16, uint16_ptr, uint16_ptr, JS_NewInt32)
    TYPED_INTEGER(UINT32, uint32_ptr, uint32_ptr, JS_NewUint32)
#undef TYPED_INTEGER
    case JS_CLASS_FLOAT32_ARRAY:
        if (write) {
            if (JS_VALUE_GET_TAG(val) == JS_TAG_INT) {
                p->u.array.u.float_ptr[index] = JS_VALUE_GET_INT(val);
            } else if (JS_VALUE_GET_NORM_TAG(val) == JS_TAG_FLOAT64) {
                p->u.array.u.float_ptr[index] = JS_VALUE_GET_FLOAT64(val);
            } else {
                return FALSE;
            }
        } else {
            *out = __JS_NewFloat64(ctx, p->u.array.u.float_ptr[index]);
        }
        break;
    default:
        return FALSE;
    }
    if (write)
        PIC_COUNT(W_PIC_TYPED_PUT);
    else
        PIC_COUNT(W_PIC_TYPED_GET);
    return TRUE;
}

static no_inline JSValue typed_get_extra(JSContext *ctx, JSFunctionBytecode *b,
                                         const uint8_t *pc, JSValueConst obj,
                                         JSValueConst key)
{
    JSValue result;
    if (typed_extra_access(ctx, b, pc, obj, key, JS_UNDEFINED, &result,
                           OP_typed_get_u8, FALSE))
        return result;
    return JS_UNINITIALIZED;
}

static no_inline BOOL typed_put_extra(JSFunctionBytecode *b, const uint8_t *pc,
                                      JSValueConst obj, JSValueConst key,
                                      JSValueConst val)
{
    return typed_extra_access(NULL,b,pc,obj,key,val,NULL,OP_typed_put_u8,TRUE);
}
