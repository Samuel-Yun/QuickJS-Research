/* Force the ordinary-data descriptor used by the global slow-path IC.
   Normal JS-created globals in this QuickJS build usually use a live VarRef. */
#include "quickjs.c"

static int read_value(JSContext *ctx, JSValue fn)
{
    JSValue val = JS_Call(ctx, fn, JS_UNDEFINED, 0, NULL);
    assert(JS_VALUE_GET_TAG(val) == JS_TAG_INT);
    return JS_VALUE_GET_INT(val);
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    JSContext *ctx = JS_NewContext(rt);
    assert(ctx);
    const char text[] = "[(function(){return plantedGlobal;}),"
                        "(function(value){'use strict';plantedGlobal=value;})]";
    JSValue funs = JS_Eval(ctx, text, sizeof(text)-1, "global.js", JS_EVAL_TYPE_GLOBAL);
    assert(!JS_IsException(funs));
    JSValue read = JS_GetPropertyUint32(ctx, funs, 0);
    JSValue write = JS_GetPropertyUint32(ctx, funs, 1);
    JSObject *g = JS_VALUE_GET_OBJ(ctx->global_obj);
    JSAtom atom = JS_NewAtom(ctx, "plantedGlobal");
    JSProperty *pr = add_property(ctx, g, atom, JS_PROP_C_W_E);
    assert(pr);
    pr->u.value = JS_NewInt32(ctx, 13);
    JSFunctionBytecode *rb = JS_VALUE_GET_OBJ(read)->u.func.function_bytecode;
    JSFunctionBytecode *wb = JS_VALUE_GET_OBJ(write)->u.func.function_bytecode;
    for (int i = 0; i < 16; ++i) {
        assert(read_value(ctx, read) == 13+i);
        JSValue value = JS_NewInt32(ctx, 14+i);
        JSValue ret = JS_Call(ctx, write, JS_UNDEFINED, 1, &value);
        assert(!JS_IsException(ret));
        JS_FreeValue(ctx, ret);
        assert(rb->global_slots && wb->global_slots);
        assert(rb->global_slots[0].layout_id == g->u.global_object.layout_id);
        assert(wb->global_slots[0].flags & G_SLOT_WRITE);
    }
    assert(JS_DeleteProperty(ctx, ctx->global_obj, atom, JS_PROP_THROW) == 1);
    assert(rb->global_slots[0].layout_id != g->u.global_object.layout_id);
    JSValue ret = JS_Call(ctx, read, JS_UNDEFINED, 0, NULL);
    assert(JS_IsException(ret));
    JS_FreeValue(ctx, JS_GetException(ctx));
    JS_FreeAtom(ctx, atom);
    JS_FreeValue(ctx, read);
    JS_FreeValue(ctx, write);
    JS_FreeValue(ctx, funs);
    JS_FreeContext(ctx);
    JS_FreeRuntime(rt);
    printf("GLOBAL_FORCED_SLOT_PASS slot=%zu\n", sizeof(GlobalSlot));
    return 0;
}
