#include "quickjs.h"
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

static void check_42(JSContext *ctx, JSValue value)
{
    int32_t n = 0;
    assert(!JS_IsException(value));
    assert(JS_ToInt32(ctx, &n, value) == 0 && n == 42);
    JS_FreeValue(ctx, value);
}

int main(int argc, char **argv)
{
    const char *text;
    assert(argc == 2);
    if (!strcmp(argv[1], "KEYED_QUICKEN")) {
        text = "(function(){function a(o,i){return o[i];}function p(o,i,v){o[i]=v;}"
               "var t=new Int32Array(1);p(t,0,41);a(t,0);a([1],0);p([0],0,5);"
               "function b(o, i){return o[i];}return b(t,0)+a([1],0);})()";
    } else if (!strcmp(argv[1], "STORE_EPOCH")) {
        text = "(function(){function f(o,v){o.x=v;}var base=Object.create(null);"
               "function o(){var a=Object.create(base);a.pad=6;return a;}"
               "var keep=o(), k=o(), z=o();f(k,18);f(z,29);var y=o();f(y,42);return y.x;})()";
    } else {
        text = "(function(){function r(){return xicSerializedGlobal;}"
               "function w(v){xicSerializedGlobal=v;}globalThis.xicSerializedGlobal=1;"
               "w(42);return r();})()";
    }
    JSRuntime *rt = JS_NewRuntime();
    JSContext *ctx = JS_NewContext(rt);
    assert(ctx);
    JSValue fn = JS_Eval(ctx, text, strlen(text), "serialize.js",
                        JS_EVAL_TYPE_GLOBAL | JS_EVAL_FLAG_COMPILE_ONLY);
    assert(!JS_IsException(fn));
    check_42(ctx, JS_EvalFunction(ctx, JS_DupValue(ctx, fn)));
    size_t size = 0;
    uint8_t *data = JS_WriteObject(ctx, &size, fn, JS_WRITE_OBJ_BYTECODE);
    assert(data && size);
    for (int rom = 0; rom < 2; rom++) {
        JSContext *fresh = JS_NewContext(rt);
        assert(fresh);
        JSValue loaded = JS_ReadObject(fresh, data, size, JS_READ_OBJ_BYTECODE |
                                        (rom ? JS_READ_OBJ_ROM_DATA : 0));
        assert(!JS_IsException(loaded));
        check_42(fresh, JS_EvalFunction(fresh, loaded));
        JS_FreeContext(fresh);
    }
    js_free(ctx, data);
    JS_FreeValue(ctx, fn);
    JS_FreeContext(ctx);
    JS_RunGC(rt);
    JS_FreeRuntime(rt);
    puts("IC_ROUNDTRIP_PASS");
    return 0;
}
