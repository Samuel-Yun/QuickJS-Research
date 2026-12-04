/* Inspect real execution records separately from benchmark timings. */
#include "quickjs.c"

static void run(JSContext *ctx, const char *source)
{
    JSValue result = JS_Eval(ctx, source, strlen(source), "<method-pic>", JS_EVAL_TYPE_GLOBAL);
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

static ReadICSite *site(JSContext *ctx, const char *name, int opcode)
{
    JSValue fn = JS_GetPropertyStr(ctx, ctx->global_obj, name);
    JSFunctionBytecode *b = JS_GetFunctionBytecode(fn);
    assert(b && b->read_ic_count == 1);
    JS_FreeValue(ctx, fn);
    for (int pc = 0; pc < b->byte_code_len;) {
        int op = b->byte_code_buf[pc];
        if (op == opcode) {
            uint8_t *operand = b->byte_code_buf + pc + 1;
            assert((ReadICSite *)(operand + get_u32(operand)) == b->read_ic_sites);
            if (opcode == OP_get_field_rdi)
                assert(pc == 1 && operand[-2] == OP_v6_get_arg0);
            return b->read_ic_sites;
        }
        pc += short_opcode_info(op).size;
    }
    abort();
}

static JSObject *object(JSContext *ctx, const char *name)
{
    JSValue val = JS_GetPropertyStr(ctx, ctx->global_obj, name);
    assert(JS_IsObject(val));
    JS_FreeValue(ctx, val); /* Retained by the global binding. */
    return JS_VALUE_GET_OBJ(val);
}

static ProtoPIC *pic_of(ReadICSite *site)
{
    assert((site->target & RDI_TAG_MASK) == RDI_POLY_TAG);
    return (ProtoPIC *)(site->target & ~RDI_TAG_MASK);
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    JSContext *ctx = JS_NewContext(rt);
    run(ctx,
        "function eq(a,b){if(a!==b) throw Error(a+' != '+b);}"
        "function read(o){return o.x;}"
        "function method(o){return o.m();}"
        "function mixed(o){return o.m();}"
        "function ownMethod(o){return o.m();}"
        "var a={x:3,pad:0},b={pad:99,x:5};"
        "var root={m:function(){return this.v;}};"
        "var middle=Object.create(root);"
        "function child(k,v){var o=Object.create(middle);o.v=v;o[k]=0;return o;}"
        "var p=child('a',1),q=child('b',2),r=child('c',3),s=child('d',4),t=child('e',5);"
        "var own={v:6,m:root.m},otherOwn={m:root.m,v:7};"
        "eq(read(a),3);eq(method(p),1);eq(ownMethod(own),6);");
    ReadICSite *read = site(ctx, "read", OP_get_field_rdi);
    assert(read->target == (uintptr_t)object(ctx, "a")->shape);
    ReadICSite *method = site(ctx, "method", OP_get_field2_rdi);
    assert((method->target & RDI_TAG_MASK) == RDI_PROTO_TAG);
    ReadICSite *own = site(ctx, "ownMethod", OP_get_field2_rdi);
    assert(own->target == (uintptr_t)object(ctx, "own")->shape);

    run(ctx,
        "for(var i=0;i<2048;i++) {eq(read(b),5);eq(read(a),3);"
        "eq(method(q),2);eq(method(p),1);eq(method(r),3);eq(method(s),4);"
        "eq(mixed(p),1);eq(mixed(own),6);}"
        "eq(ownMethod(otherOwn),7);eq(ownMethod(own),6);eq(read(b),5);");
    assert(read->target == (uintptr_t)object(ctx, "b")->shape);
    assert(read->prop_offset == 1);
    ProtoPIC *pic = pic_of(method);
    assert(pic->count == 4 && pic->next == 0);
    for (unsigned i = 0; i < pic->count; i++)
        assert(pic->slots[i].holder == object(ctx, "root"));
    assert(pic_of(own)->count == 2);
    ProtoPIC *mix = pic_of(site(ctx, "mixed", OP_get_field2_rdi));
    assert(mix->count == 2 && mix->slots[0].holder == NULL && mix->slots[1].holder);

    run(ctx, "eq(method(t),5);");
    assert(pic->next == 1 && pic->slots[0].shape == object(ctx, "t")->shape);
    const JSValue *slot = rdi_poly_probe(rt, pic, object(ctx, "t"), method->atom);
    assert(slot != NULL);
    run(ctx, "root.m=function(){return this.v+10;};eq(method(t),15);");
    run(ctx, "middle.m=function(){return this.v+20;};");
    assert(!rdi_poly_probe(rt, pic, object(ctx, "t"), method->atom));
    run(ctx, "eq(method(t),25);");
    assert(pic->count == 4 && pic->next == 1);
    assert(pic->slots[0].holder == object(ctx, "middle"));
    run(ctx,
        "delete middle.m;eq(method(t),15);"
        "p.m=function(){return 81;};eq(method(p),81);"
        "delete p.m;eq(method(p),11);"
        "Object.setPrototypeOf(q,{m:function(){return 82;}});eq(method(q),82);"
        "var called=0;Object.defineProperty(root,'m',{get:function(){called++;"
        "return function(){return this.v+30;};}});"
        "eq(method(p),31);eq(method(r),33);eq(called,2);"
        "var proxy=new Proxy({v:101},{get:function(o,k){if(k==='m')"
        "return function(){return this.v;};return o[k];}});"
        "eq(method(proxy),101);"
        "for(var k=0;k<100;k++)(function(){"
        "function f(o){return o.m();}"
        "var p={m:function(){return f ? this.x : 0;}};"
        "var a=Object.create(p),b=Object.create(p);a.x=1;a.a=0;b.x=2;b.b=0;"
        "eq(f(a),1);eq(f(b),2);})();");
    JS_RunGC(rt);
    JS_FreeContext(ctx);
    JS_FreeRuntime(rt);
    printf("METHOD_PIC_PASS: get_field single slot and v6, four shapes, own/proto, epoch refresh, replacement, getters, Proxy, GC\n");
    printf("record sizes: ReadICSite=%zu ProtoPIC=%zu\n", sizeof(ReadICSite), sizeof(ProtoPIC));
    return 0;
}
