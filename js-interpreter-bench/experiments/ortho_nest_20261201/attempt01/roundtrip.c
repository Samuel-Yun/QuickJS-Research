#include "quickjs.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>

static void check(JSContext *ctx, JSValue ret)
{
    int32_t value;
    assert(!JS_IsException(ret) && !JS_ToInt32(ctx, &value, ret) && value == 42);
    JS_FreeValue(ctx, ret);
}

int main(void)
{
    const char *script =
        "function wrap(){return function(){this.initialize.apply(this,arguments);};}"
        "var ns={C:wrap()};ns.C.prototype.initialize=function(a,b,c){"
        "this.a=a?a:0;this.b=b?b:0;this.c=c?c:0;};"
        "var O=wrap();O.prototype.initialize=function(){this.x=new ns.C(0,0,0);};"
        "function build(){return new O();}var result=0;"
        "for(var i=0;i<42;i++)result+=build().x.a+1;"
        "var init=ns.C.prototype.initialize;"
        "ns.C.prototype.initialize=function(a,b,c){this.a=19;};"
        "if(build().x.a!==19)throw Error('stale child initializer');"
        "ns.C.prototype.initialize=init;"
        "if(build().x.a!==0)throw Error('child initializer did not recover');"
        "var apply=Function.prototype.apply;"
        "init.apply=function(t,a){t.a=23;};"
        "if(build().x.a!==23)throw Error('stale own apply');"
        "delete init.apply;"
        "if(build().x.a!==0||Function.prototype.apply!==apply)throw Error('apply did not recover');"
        "result;";
    JSRuntime *rt=JS_NewRuntime();
    JSContext *ctx=JS_NewContext(rt);
    assert(ctx);
    JS_SetGCThreshold(rt, 16 * 1024 * 1024);
    JSValue fn=JS_Eval(ctx, script, strlen(script), "ortho-nest.js",
                       JS_EVAL_TYPE_GLOBAL|JS_EVAL_FLAG_COMPILE_ONLY);
    assert(!JS_IsException(fn));
    check(ctx, JS_EvalFunction(ctx, JS_DupValue(ctx, fn)));
    size_t len;
    uint8_t *buf=JS_WriteObject(ctx, &len, fn, JS_WRITE_OBJ_BYTECODE);
    assert(buf);
    for (int rom=0; rom<2; ++rom) {
        JSContext *fresh=JS_NewContext(rt);
        JSValue bc=JS_ReadObject(fresh, buf, len, JS_READ_OBJ_BYTECODE|(rom?JS_READ_OBJ_ROM_DATA:0));
        assert(!JS_IsException(bc));
        check(fresh, JS_EvalFunction(fresh, bc));
        JS_FreeContext(fresh);
    }
    js_free(ctx, buf);
    JS_FreeValue(ctx, fn);
    JS_FreeContext(ctx);
    JS_RunGC(rt);
    JS_FreeRuntime(rt);
    puts("ORTHO_NEST_ROUNDTRIP_PASS");
}
