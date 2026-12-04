/* Inspect the real execution records, independently of the timing binaries. */
#include "quickjs.c"

static void run(JSContext *ctx, const char *source)
{
    JSValue result = JS_Eval(ctx, source, strlen(source), "<poly-state>", JS_EVAL_TYPE_GLOBAL);
    if (JS_IsException(result)) {
        JSValue exception = JS_GetException(ctx);
        const char *msg = JS_ToCString(ctx, exception);
        fprintf(stderr, "%s\n", msg ? msg : "exception");
        JS_FreeCString(ctx, msg);
        JS_FreeValue(ctx, exception);
        abort();
    }
    JS_FreeValue(ctx, result);
}

static JSValue global(JSContext *ctx, const char *name)
{
    return JS_GetPropertyStr(ctx, ctx->global_obj, name);
}

static ReadICSite *read_site(JSContext *ctx, const char *name, BOOL keep)
{
    JSValue function = global(ctx, name);
    JSFunctionBytecode *b = JS_GetFunctionBytecode(function);
    int opcode = keep ? OP_get_field2_rdi : OP_get_field_rdi;
    assert(b && b->read_ic_count == 1);
    for (int pc = 0; pc < b->byte_code_len; ) {
        int op = b->byte_code_buf[pc];
        if (op == opcode) {
            uint8_t *operand = b->byte_code_buf + pc + 1;
            assert((ReadICSite *)(operand + get_u32(operand)) == b->read_ic_sites);
            JS_FreeValue(ctx, function);
            return b->read_ic_sites;
        }
        assert(short_opcode_info(op).size);
        pc += short_opcode_info(op).size;
    }
    abort();
}

static JSShape *shape(JSContext *ctx, const char *name)
{
    JSValue obj = global(ctx, name);
    assert(JS_IsObject(obj));
    JSShape *s = JS_VALUE_GET_OBJ(obj)->shape;
    JS_FreeValue(ctx, obj);
    return s;
}

static PolyRead *poly_site(ReadICSite *site)
{
    assert((site->target & RDI_TAG_MASK) == RDI_POLY_TAG);
    return (PolyRead *)(site->target & ~RDI_TAG_MASK);
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    JSContext *ctx = JS_NewContext(rt);
    run(ctx,
        "function eq(a,b) { if (a !== b) throw Error(a + ' != ' + b); }"
        "function own(o) { return o.x; }"
        "function invoke(o) { return o.m(); }"
        "function inherited(o) { return o.m(); }"
        "function uniform(o) { return o.m(); }"
        "function many(o) { return o.x; }"
        "function put(o) { return o.x = o.x + 1; }"
        "function dominant(o) { return o.x; }"
        "var a = {x:3}, b = {pad:99,x:5};"
        "var proto = {m:function(){return this.v;}};"
        "function child(k,v){var o=Object.create(proto);o.v=v;o[k]=0;return o;}"
        "var p=child('a',1),q=child('b',2),r=child('c',3),s=child('d',4);"
        "var local = {v:6,m:function(){return this.v;}};"
        "eq(own(a),3); eq(uniform(p),1);");
    ReadICSite *own = read_site(ctx, "own", FALSE);
    ReadICSite *uniform = read_site(ctx, "uniform", TRUE);
    assert(own->target == (uintptr_t)shape(ctx, "a"));
    assert((uniform->target & RDI_TAG_MASK) == RDI_PROTO_TAG);
    run(ctx, "for(var i=0;i<1500;i++){eq(own(b),5);eq(own(a),3);}");
    PolyRead *ab = poly_site(own);
    assert(ab->count == 2 && !ab->has_proto && ab->dom_streak == 0);
    assert(ab->shapes[0] == shape(ctx, "b") && ab->offsets[0] == 1);
    assert(ab->shapes[1] == shape(ctx, "a") && ab->offsets[1] == 0);
    run(ctx,
        "for(var i=0;i<1500;i++){"
        "eq(invoke(p),1);eq(invoke(q),2);eq(invoke(r),3);eq(invoke(s),4);"
        "eq(inherited(p),1);eq(inherited(local),6);}");
    PolyRead *four = poly_site(read_site(ctx, "invoke", TRUE));
    assert(four->count == 4 && four->has_proto && four->next_evict == 0);
    assert(four->holders[0] == four->holders[1] && four->holders[1] == four->holders[3]);
    PolyRead *mix = poly_site(read_site(ctx, "inherited", TRUE));
    assert(mix->count == 2 && mix->has_proto && !mix->holders[0] && mix->holders[1]);
    run(ctx,
        "proto.m = function(){return this.v+10;}; eq(invoke(p),11);"
        "p.m = function(){return 81;}; eq(invoke(p),81);"
        "delete p.m; eq(invoke(p),11);"
        "Object.setPrototypeOf(q,{m:function(){return 82;}}); eq(invoke(q),82);"
        "var getterCount=0;"
        "Object.defineProperty(proto,'m',{configurable:true,get:function(){"
        "getterCount++; return function(){return this.v+20;};}});"
        "eq(invoke(p),21);eq(invoke(r),23);eq(getterCount,2);"
        "var z=[{x:0,z0:0},{x:1,z1:0},{x:2,z2:0},{x:3,z3:0},"
        "       {x:4,z4:0},{x:5,z5:0},{x:6,z6:0},{x:7,z7:0}];"
        "for(var i=0;i<101;i++){var j=i%8;eq(many(z[j]),j);}"
        "eq(dominant(a),3);eq(dominant(b),5);");
    PolyRead *rotating = poly_site(read_site(ctx, "many", FALSE));
    assert(rotating->count == 4 && rotating->next_evict == 1);
    ReadICSite *dominant = read_site(ctx, "dominant", FALSE);
    assert(poly_site(dominant)->dom_streak == 0);
    run(ctx, "for(var i=0;i<1023;i++)eq(dominant(b),5);");
    assert(poly_site(dominant)->dom_streak == 1023);
    run(ctx, "eq(dominant(b),5);");
    assert(dominant->target == (uintptr_t)shape(ctx, "b"));
    assert(dominant->prop_offset == 1);
    run(ctx,
        "for (var i=0;i<10;i++){eq(put(a),4+i);eq(put(b),6+i);}"
        "eq(a.x,13);eq(b.x,15);"
        "for (var k=0;k<100;k++) (function(){"
        "function loop(o){return o.m();}"
        "var proto={m:function(){return loop ? this.x : 0;}};"
        "var o=Object.create(proto),w=Object.create(proto);o.x=1;o.a=0;w.x=2;w.b=0;"
        "eq(loop(o),1);eq(loop(w),2);"
        "})();");
    JS_RunGC(rt);
    JS_FreeContext(ctx);
    JS_FreeRuntime(rt);
    printf("POLY_STATE_PASS mono own/proto, AB offsets, four proto, mixed, round robin, demotion, mutation, shared write, GC\n");
    printf("record sizes: ReadICSite=%zu PolyRead=%zu\n", sizeof(ReadICSite), sizeof(PolyRead));
    return 0;
}
