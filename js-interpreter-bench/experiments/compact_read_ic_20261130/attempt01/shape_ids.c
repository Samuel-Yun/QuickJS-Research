/* Internal lifecycle checks. Compile against the generated candidate source. */
#include "quickjs.c"

static void read_number(JSContext *ctx, JSValue reader, JSValue object, int expected)
{
    JSValue result = JS_Call(ctx, reader, JS_UNDEFINED, 1, &object);
    assert(JS_VALUE_GET_TAG(result) == JS_TAG_INT);
    assert(JS_VALUE_GET_INT(result) == expected);
    JS_FreeValue(ctx, result);
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    assert(rt);
    JSContext *ctx = JS_NewContext(rt);
    assert(ctx);
    const char source[] = "(function(o){return o.x;})";
    JSValue reader = JS_Eval(ctx, source, sizeof(source) - 1, "reader.js", JS_EVAL_TYPE_GLOBAL);
    JSValue proto = JS_NewObject(ctx);
    JSValue object = JS_NewObjectProto(ctx, proto);
    assert(JS_SetPropertyStr(ctx, object, "x", JS_NewInt32(ctx, 13)) == 1);
    JSObject *p = JS_VALUE_GET_OBJ(object);
    JSShape *shape = p->shape;
    uint32_t first_id = shape->shape_id;
    assert(first_id != SHAPE_ID_UNCACHEABLE);
    assert(js_rc(shape)->ref_count == 1);
    read_number(ctx, reader, object, 13);
    read_number(ctx, reader, object, 13);
    ReadICSite *site = JS_VALUE_GET_OBJ(reader)->u.func.function_bytecode->read_ic_sites;
    assert(site && site->shape_id[0] == first_id && site->offset[0] == 0);
    assert(js_rc(shape)->ref_count == 1);

    // Appending within capacity mutates this hashed layout in place.
    assert(JS_SetPropertyStr(ctx, object, "y", JS_NewInt32(ctx, 19)) == 1);
    assert(p->shape == shape && shape->shape_id > first_id);
    read_number(ctx, reader, object, 13);
    uint32_t before_resize = p->shape->shape_id;
    assert(JS_SetPropertyStr(ctx, object, "z", JS_NewInt32(ctx, 23)) == 1);
    assert(p->shape->shape_id > before_resize);
    read_number(ctx, reader, object, 13);

    // Descriptor mutation dehashes the layout and retires its old ID.
    JSAtom x = JS_NewAtom(ctx, "x");
    assert(JS_DeleteProperty(ctx, object, x, JS_PROP_THROW) == 1);
    JS_FreeAtom(ctx, x);
    assert(p->shape->shape_id == SHAPE_ID_UNCACHEABLE);
    JSValue result = JS_Call(ctx, reader, JS_UNDEFINED, 1, &object);
    assert(JS_IsUndefined(result));
    JS_FreeValue(ctx, result);
    JS_FreeValue(ctx, object);
    JS_FreeValue(ctx, proto);
    JS_RunGC(rt);

    // Force the last usable ID, then exhaust the counter without wrapping.
    rt->next_shape_id = UINT32_MAX - 2;
    JSShape *last = js_new_shape(ctx, NULL);
    assert(last && last->shape_id == UINT32_MAX - 1);
    JSShape *exhausted = js_new_shape(ctx, NULL);
    assert(exhausted && exhausted->shape_id == SHAPE_ID_UNCACHEABLE);
    js_free_shape(ctx->rt, last);
    js_free_shape(ctx->rt, exhausted);
    proto = JS_NewObject(ctx);
    object = JS_NewObjectProto(ctx, proto);
    assert(JS_SetPropertyStr(ctx, object, "x", JS_NewInt32(ctx, 37)) == 1);
    assert(JS_VALUE_GET_OBJ(object)->shape->shape_id == SHAPE_ID_UNCACHEABLE);
    uint32_t cached = site->shape_id[0];
    read_number(ctx, reader, object, 37);
    read_number(ctx, reader, object, 37);
    assert(site->shape_id[0] == cached && rt->next_shape_id == UINT32_MAX - 1);
    JS_FreeValue(ctx, object);
    JS_FreeValue(ctx, proto);
    JS_FreeValue(ctx, reader);
    JS_FreeContext(ctx);
    JS_FreeRuntime(rt);
    printf("SHAPE_IDS_PASS record=%zu shape=%zu runtime=%zu\n",
           sizeof(ReadICSite), sizeof(JSShape), sizeof(JSRuntime));
    return 0;
}
