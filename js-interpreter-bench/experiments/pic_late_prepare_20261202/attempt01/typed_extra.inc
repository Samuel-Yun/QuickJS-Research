/* Type polymorphism stays in the shared indexed handler. */
#define TYPED_CASES(T)                                                        \
    T(INT8, int8_ptr, JS_NewInt32) T(UINT8, uint8_ptr, JS_NewInt32)             \
    T(INT16, int16_ptr, JS_NewInt32) T(UINT16, uint16_ptr, JS_NewInt32)         \
    T(INT32, int32_ptr, JS_NewInt32) T(UINT32, uint32_ptr, JS_NewUint32)        \
    T(FLOAT32, float_ptr, __JS_NewFloat64) T(FLOAT64, double_ptr, __JS_NewFloat64)

static BOOL typed_supported(unsigned kind)
{
    switch (kind) {
#define T(kind, member, box) case JS_CLASS_##kind##_ARRAY:
    TYPED_CASES(T)
#undef T
        return TRUE;
    default:
        return FALSE;
    }
}

/* A mismatch at a Uint8 site can upgrade to the shared handler on a
 * supported receiver. Mixed ordinary arrays still use the old deopt. */
static no_inline void typed_miss(JSFunctionBytecode *b, const uint8_t *pc,
                                JSValueConst obj, unsigned generic, unsigned fallback)
{
    if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT && typed_supported(JS_VALUE_GET_OBJ(obj)->class_id)) {
        b->byte_code_buf[pc - b->byte_code_buf - 1] = generic;
        return;
    }
    typed_deopt(b, pc, fallback);
}

static no_inline int typed_get_extra(JSContext *ctx, JSValueConst obj, JSValueConst key, JSValue *out)
{
    if (JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT)
        return -1;
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    if (JS_VALUE_GET_TAG(key) != JS_TAG_INT)
        return 0;
    uint32_t i = JS_VALUE_GET_INT(key);
    if (!typed_supported(p->class_id))
        return -1;
    if (i >= (uint32_t)p->u.array.count)
        return 0;
    switch (p->class_id) {
#define T(kind, member, box) case JS_CLASS_##kind##_ARRAY: *out = box(ctx, p->u.array.u.member[i]); break;
    TYPED_CASES(T)
#undef T
    default:
        return -1;
    }
    if (p->class_id != JS_CLASS_UINT8_ARRAY && p->class_id != JS_CLASS_INT32_ARRAY &&
        p->class_id != JS_CLASS_FLOAT64_ARRAY)
        PIC_COUNT(W_PIC_TYPED_GET);
    return 1;
}

static no_inline int typed_put_extra(JSValueConst obj, JSValueConst key, JSValueConst val)
{
    if (JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT)
        return -1;
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    unsigned kind = p->class_id;
    if (!typed_supported(kind))
        return -1;
    if (JS_VALUE_GET_TAG(key) != JS_TAG_INT)
        return 0;
    uint32_t i = JS_VALUE_GET_INT(key);
    if (i >= (uint32_t)p->u.array.count)
        return 0;
    if (kind == JS_CLASS_FLOAT32_ARRAY || kind == JS_CLASS_FLOAT64_ARRAY) {
        double x;
        if (JS_VALUE_GET_TAG(val) == JS_TAG_INT)
            x = JS_VALUE_GET_INT(val);
        else if (JS_VALUE_GET_NORM_TAG(val) == JS_TAG_FLOAT64)
            x = JS_VALUE_GET_FLOAT64(val);
        else
            return 0;
        if (kind == JS_CLASS_FLOAT32_ARRAY)
            p->u.array.u.float_ptr[i] = x;
        else
            p->u.array.u.double_ptr[i] = x;
    } else {
        if (JS_VALUE_GET_TAG(val) != JS_TAG_INT)
            return 0;
        uint32_t x = JS_VALUE_GET_INT(val);
        switch (kind) {
        case JS_CLASS_INT8_ARRAY:
        case JS_CLASS_UINT8_ARRAY: p->u.array.u.uint8_ptr[i] = x; break;
        case JS_CLASS_INT16_ARRAY:
        case JS_CLASS_UINT16_ARRAY: p->u.array.u.uint16_ptr[i] = x; break;
        case JS_CLASS_INT32_ARRAY:
        case JS_CLASS_UINT32_ARRAY: p->u.array.u.uint32_ptr[i] = x; break;
        default: return -1;
        }
    }
    if (kind != JS_CLASS_UINT8_ARRAY && kind != JS_CLASS_INT32_ARRAY &&
        kind != JS_CLASS_FLOAT64_ARRAY)
        PIC_COUNT(W_PIC_TYPED_PUT);
    return 1;
}
#undef TYPED_CASES
