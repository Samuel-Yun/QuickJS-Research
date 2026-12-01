/* Only reached by an ordinary indexed handler after its dense path misses. */
static force_inline void typed_train(JSFunctionBytecode *b, const uint8_t *pc,
                                    JSValueConst obj, JSValueConst key, unsigned first)
{
    if (b->read_only_bytecode || JS_VALUE_GET_TAG(obj) != JS_TAG_OBJECT ||
        JS_VALUE_GET_TAG(key) != JS_TAG_INT)
        return;
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    unsigned kind;
    switch (p->class_id) {
    case JS_CLASS_UINT8_ARRAY: kind = 0; break;
    case JS_CLASS_INT32_ARRAY: kind = 1; break;
    case JS_CLASS_FLOAT64_ARRAY: kind = 2; break;
    default: return;
    }
    if ((uint32_t)JS_VALUE_GET_INT(key) >= (uint32_t)p->u.array.count)
        return;
    b->byte_code_buf[pc - b->byte_code_buf - 1] = first + kind;
    REF_COUNT(W_REF_FILL);
}
