/* Exercise live reads under pool-allocation failure and a prepared bytecode round trip. */
#include "quickjs.c"

static void expect_read(JSContext *ctx, JSValue fn, JSValue o, int32_t expected)
{
    JSValue val = JS_Call(ctx, fn, JS_UNDEFINED, 1, &o);
    assert(JS_VALUE_GET_TAG(val) == JS_TAG_INT && JS_VALUE_GET_INT(val) == expected);
    JS_FreeValue(ctx, val);
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    assert(rt);
    JSContext *ctx = JS_NewContext(rt);
    assert(ctx);
    const char source[] = "(function(o) { return o.x; })";
    JSValue fn = JS_Eval(ctx, source, sizeof(source) - 1, "pool.js", JS_EVAL_TYPE_GLOBAL);
    assert(!JS_IsException(fn));
    JSFunctionBytecode *b = JS_VALUE_GET_OBJ(fn)->u.func.function_bytecode;
    JSValue a = JS_NewObject(ctx), other = JS_NewObject(ctx);
    assert(JS_SetPropertyStr(ctx, a, "x", JS_NewInt32(ctx, 3)) == 1);
    assert(JS_SetPropertyStr(ctx, other, "padding", JS_NewInt32(ctx, 99)) == 1);
    assert(JS_SetPropertyStr(ctx, other, "x", JS_NewInt32(ctx, 5)) == 1);
    expect_read(ctx, fn, a, 3);
    expect_read(ctx, fn, other, 5);
    assert((b->read_ic_sites[0].prop_offset & RDI_STATE_MASK) == RDI_STRIKE);
    /* The memory limit blocks new arenas, but can still serve existing free
       blocks. Hold every remaining block in the first pool's size class. */
    JS_SetMemoryLimit(rt, 0);
    void *held = NULL;
    void *block;
    while ((block = js_malloc_rt(rt, sizeof(ReadPolyPool) + sizeof(ReadPolyEntry)))) {
        *(void **)block = held;
        held = block;
    }
    expect_read(ctx, fn, other, 5);
    assert(!b->read_ic_pool);
    assert((b->read_ic_sites[0].prop_offset & RDI_STATE_MASK) == 0);
    expect_read(ctx, fn, a, 3);
    JS_SetMemoryLimit(rt, SIZE_MAX);
    while (held) {
        void *next = *(void **)held;
        js_free_rt(rt, held);
        held = next;
    }
    expect_read(ctx, fn, other, 5);
    expect_read(ctx, fn, other, 5);
    assert(b->read_ic_pool && b->read_ic_pool->count == 1);
    expect_read(ctx, fn, a, 3);
    expect_read(ctx, fn, other, 5);
    JS_FreeValue(ctx, fn);
    JS_FreeValue(ctx, a);
    JS_FreeValue(ctx, other);

    const char program[] =
        "(function () { function r(o) { return o.x; }"
        "var a={x:3,a:0}, b={b:99,x:5};"
        "return r(a)+r(b)+r(b)+r(a)+r(b); })()";
    JSValue initial = JS_Eval(ctx, program, sizeof(program) - 1, "serialize.js",
                            JS_EVAL_TYPE_GLOBAL | JS_EVAL_FLAG_COMPILE_ONLY);
    assert(!JS_IsException(initial));
    JSValue val = JS_EvalFunction(ctx, JS_DupValue(ctx, initial));
    assert(JS_VALUE_GET_TAG(val) == JS_TAG_INT && JS_VALUE_GET_INT(val) == 21);
    JS_FreeValue(ctx, val);
    size_t size = 0;
    uint8_t *bytes = JS_WriteObject(ctx, &size, initial, JS_WRITE_OBJ_BYTECODE);
    assert(bytes && size);
    for (int rom = 0; rom != 2; rom++) {
        JSValue loaded = JS_ReadObject(ctx, bytes, size, JS_READ_OBJ_BYTECODE |
                                       (rom ? JS_READ_OBJ_ROM_DATA : 0));
        assert(!JS_IsException(loaded));
        val = JS_EvalFunction(ctx, loaded);
        assert(JS_VALUE_GET_TAG(val) == JS_TAG_INT && JS_VALUE_GET_INT(val) == 21);
        JS_FreeValue(ctx, val);
    }
    js_free(ctx, bytes);
    JS_FreeValue(ctx, initial);
    JS_FreeContext(ctx);
    JS_FreeRuntime(rt);
    printf("LAZY_ALLOCATOR_PASS site=%zu poly_entry=%zu pool_header=%zu bytecode=%zu\n",
           sizeof(ReadICSite), sizeof(ReadPolyEntry), sizeof(ReadPolyPool), sizeof(JSFunctionBytecode));
    return 0;
}
