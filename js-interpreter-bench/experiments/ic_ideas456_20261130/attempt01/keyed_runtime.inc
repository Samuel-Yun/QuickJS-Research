enum { KEY_DENSE = 1, KEY_TYPED };

static force_inline int keyed_kind(JSObject *p)
{
    if (p->class_id == JS_CLASS_ARRAY)
        return p->fast_array ? KEY_DENSE : 0;
    switch (p->class_id) {
    case JS_CLASS_UINT8_ARRAY:
    case JS_CLASS_INT32_ARRAY:
    case JS_CLASS_FLOAT64_ARRAY:
        return KEY_TYPED;
    default:
        return 0;
    }
}

static force_inline int keyed_train(JSFunctionBytecode *b, const uint8_t *pc,
                                    JSValueConst obj, JSValueConst key, int dense, int typed)
{
    if (b->read_only_bytecode || JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT ||
        JS_VALUE_GET_TAG(key) != JS_TAG_INT)
        return 0;
    int kind = keyed_kind(JS_VALUE_GET_OBJ(obj));
    if (kind) {
        b->byte_code_buf[pc - b->byte_code_buf - 1] = kind == KEY_DENSE ? dense : typed;
        XIC_COUNT(W_IC_FILL);
    }
    return kind;
}

static force_inline JSValue keyed_load(JSContext *ctx, JSObject *p, uint32_t i, int kind)
{
    if (kind == KEY_DENSE)
        return JS_DupValue(ctx, p->u.array.u.values[i]);
    switch (p->class_id) {
    case JS_CLASS_UINT8_ARRAY:
        return JS_NewInt32(ctx, p->u.array.u.uint8_ptr[i]);
    case JS_CLASS_INT32_ARRAY:
        return JS_NewInt32(ctx, p->u.array.u.int32_ptr[i]);
    default:
        return __JS_NewFloat64(ctx, p->u.array.u.double_ptr[i]);
    }
}

static force_inline BOOL keyed_store(JSContext *ctx, JSObject *p, uint32_t i, JSValue val, int kind)
{
    if (kind == KEY_DENSE) {
        set_value(ctx, &p->u.array.u.values[i], val);
        return TRUE;
    }
    int tag = JS_VALUE_GET_NORM_TAG(val);
    if (p->class_id == JS_CLASS_FLOAT64_ARRAY) {
        if (tag == JS_TAG_INT)
            p->u.array.u.double_ptr[i] = JS_VALUE_GET_INT(val);
        else if (tag == JS_TAG_FLOAT64)
            p->u.array.u.double_ptr[i] = JS_VALUE_GET_FLOAT64(val);
        else
            return FALSE;
        return TRUE;
    }
    if (tag != JS_TAG_INT)
        return FALSE;
    if (p->class_id == JS_CLASS_UINT8_ARRAY)
        p->u.array.u.uint8_ptr[i] = (uint8_t)JS_VALUE_GET_INT(val);
    else
        p->u.array.u.int32_ptr[i] = JS_VALUE_GET_INT(val);
    return TRUE;
}

static force_inline void keyed_disable(JSFunctionBytecode *b, const uint8_t *pc, uint8_t generic)
{
    b->byte_code_buf[pc - b->byte_code_buf - 1] = generic;
    XIC_COUNT(W_IC_INVALIDATE);
}
