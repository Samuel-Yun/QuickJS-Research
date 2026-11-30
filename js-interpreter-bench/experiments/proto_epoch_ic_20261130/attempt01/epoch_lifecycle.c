/* Internal guard and overflow tests. */
#include "quickjs.c"

static JSValue read(JSContext *ctx, JSValue fn, JSValue receiver)
{
    JSValue value = JS_Call(ctx, fn, JS_UNDEFINED, 1, &receiver);
    assert(!JS_IsException(value));
    return value;
}

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    assert(rt);
    JSContext *a = JS_NewContext(rt), *b = JS_NewContext(rt);
    assert(a && b);
    JSValue proto = JS_NewObject(a);
    JSValue same = JS_NewObjectProto(b, proto);
    JSValue leaf = JS_NewObjectProto(a, same);
    JSValue unrelated = JS_NewObject(b);
    JSValue recv = JS_NewObjectProto(b, unrelated);
    JSAtom atom = JS_NewAtom(a, "x");
    JSAtom numeric = JS_NewAtomUInt32(a, (atom + 1) & 63);
    unsigned bucket = atom & 63;
    assert((numeric & 63) != bucket);
    assert(JS_VALUE_GET_OBJ(proto)->is_prototype && JS_VALUE_GET_OBJ(same)->is_prototype);
    const char text[] = "(function(o) { return o.x; })";
    JSValue fn = JS_Eval(a, text, sizeof(text)-1, "epoch.js", JS_EVAL_TYPE_GLOBAL);
    assert(!JS_IsException(fn));
    assert(JS_IsUndefined(read(a, fn, leaf)));
    ReadICSite *site = JS_VALUE_GET_OBJ(fn)->u.func.function_bytecode->read_ic_sites;
    assert(site->recv_id == JS_VALUE_GET_OBJ(leaf)->shape->shape_id && !site->holder);

    uint32_t before = rt->proto_epoch[bucket];
    assert(JS_SetProperty(a, proto, numeric, JS_NewInt32(a, 99)) == 1);
    assert(rt->proto_epoch[bucket] == before);
    assert(JS_SetProperty(a, proto, atom, JS_NewInt32(a, 17)) == 1);
    assert(rt->proto_epoch[bucket] == before + 1);
    assert(JS_VALUE_GET_INT(read(a, fn, leaf)) == 17);
    assert(site->holder == JS_VALUE_GET_OBJ(proto));
    assert(JS_IsUndefined(read(a, fn, recv)));
    assert(JS_VALUE_GET_INT(read(a, fn, leaf)) == 17);

    rt->proto_epoch[bucket] = UINT32_MAX - 1;
    rt->proto_epoch_all = UINT32_MAX - 1;
    assert(JS_VALUE_GET_INT(read(a, fn, leaf)) == 17);
    assert(site->epoch == UINT32_MAX - 1);
    assert(JS_DeleteProperty(a, proto, atom, JS_PROP_THROW) == 1);
    assert(rt->proto_epoch[bucket] == UINT32_MAX && rt->proto_epoch_all == UINT32_MAX);
    assert(JS_IsUndefined(read(a, fn, leaf)));
    assert(site->epoch == UINT32_MAX - 1);
    assert(JS_SetProperty(a, proto, atom, JS_NewInt32(a, 19)) == 1);
    assert(JS_VALUE_GET_INT(read(a, fn, leaf)) == 19);
    assert(rt->proto_epoch[bucket] == UINT32_MAX && rt->proto_epoch_all == UINT32_MAX);
    assert(JS_SetPrototype(b, same, unrelated) == 1);
    assert(JS_IsUndefined(read(a, fn, leaf)));

    JS_FreeAtom(a, atom);
    JS_FreeAtom(a, numeric);
    JS_FreeValue(a, fn);
    JS_FreeValue(a, leaf);
    JS_FreeValue(a, proto);
    JS_FreeValue(b, same);
    JS_FreeValue(b, recv);
    JS_FreeValue(b, unrelated);
    JS_RunGC(rt);
    JS_FreeContext(b);
    JS_FreeContext(a);
    JS_FreeRuntime(rt);
    printf("EPOCH_LIFECYCLE_PASS site=%zu object=%zu shape=%zu ctor_plan=%zu runtime=%zu\n",
           sizeof(ReadICSite), sizeof(JSObject), sizeof(JSShape), sizeof(FullPlan), sizeof(JSRuntime));
    return 0;
}
