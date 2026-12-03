/* Inspect the private records without adding a test API to the engine. */
#include "quickjs.c"

static JSValue eval_global(JSContext *ctx, const char *source)
{
    JSValue value = JS_Eval(ctx, source, strlen(source), "stubcache-test.js",
                            JS_EVAL_TYPE_GLOBAL);
    assert(!JS_IsException(value));
    return value;
}

static void expect_number(JSContext *ctx, JSValue value, int expected)
{
    int32_t actual;
    assert(!JS_IsException(value));
    assert(JS_ToInt32(ctx, &actual, value) == 0 && actual == expected);
    JS_FreeValue(ctx, value);
}

static void expect_call(JSContext *ctx, JSValue fn, JSValueConst arg, int expected)
{
    expect_number(ctx, JS_Call(ctx, fn, JS_UNDEFINED, 1, &arg), expected);
}

static void prepare_scope(JSContext *ctx)
{
    JSValue obj = eval_global(ctx, "({x:7})");
    JSValue ordinary = eval_global(ctx, "(function direct(o) { return o.x; })");
    JSValue from_eval = eval_global(ctx, "eval('(function dynamic(o){return o.x;})')");
    JSFunctionBytecode *a = JS_GetFunctionBytecode(ordinary);
    JSFunctionBytecode *b = JS_GetFunctionBytecode(from_eval);
    assert(a->read_ic_ready && a->read_ic_count == 1);
    assert(!b->read_ic_ready && b->cold_visits == 0);
    expect_call(ctx, from_eval, obj, 7);
    assert(!b->read_ic_ready && b->cold_visits == 1);
    expect_call(ctx, from_eval, obj, 7);
    assert(b->read_ic_ready && b->cold_visits == 2 && b->read_ic_count == 1);
    expect_call(ctx, ordinary, obj, 7);
    JS_FreeValue(ctx, ordinary);
    JS_FreeValue(ctx, from_eval);
    JS_FreeValue(ctx, obj);
    puts("STATIC_EAGER_EVAL_SECOND_ENTRY_PASS");
}

#ifdef TEST_STUBCACHE
static void define_int(JSContext *ctx, JSValueConst o, JSAtom atom, int value)
{
    assert(JS_SetProperty(ctx, o, atom, JS_NewInt32(ctx, value)) > 0);
}

static void check_read(JSContext *ctx, JSObject *p, JSAtom atom, int expected)
{
    ctx->rt->stub_cache->probe_tick = 0;
    expect_number(ctx, stub_cache_probe(ctx, p, atom), expected);
}

static void check_miss(JSContext *ctx, JSObject *p, JSAtom atom)
{
    if (ctx->rt->stub_cache)
        ctx->rt->stub_cache->probe_tick = 0;
    assert(JS_IsUninitialized(stub_cache_probe(ctx, p, atom)));
}

static void expect_absent(JSContext *ctx, JSObject *p, JSAtom atom)
{
    ctx->rt->stub_cache->probe_tick = 0;
    assert(JS_IsUndefined(stub_cache_probe(ctx, p, atom)));
}

static StubCacheEntry *entry_for(JSContext *ctx, JSShape *shape, JSAtom atom)
{
    return &ctx->rt->stub_cache->entries[stub_cache_index(shape, atom) - 1];
}

static void learn_own(JSContext *ctx, JSObject *p, JSAtom atom)
{
    JSProperty *pr;
    assert(find_own_property(&pr, p, atom));
    stub_cache_insert(ctx, p, atom, p, pr - p->prop);
}

static JSValue fresh_layout(JSContext *ctx, JSAtom x, JSAtom y)
{
    JSValue proto = JS_NewObjectProto(ctx, JS_NULL);
    JSValue obj = JS_NewObjectProto(ctx, proto);
    JS_FreeValue(ctx, proto);
    define_int(ctx, obj, x, 3);
    define_int(ctx, obj, y, 5);
    return obj;
}

static void shapes(JSContext *ctx, JSAtom x, JSAtom y)
{
    for (int action = 0; action < 5; ++action) {
        JSValue obj = fresh_layout(ctx, x, y);
        JSObject *p = JS_VALUE_GET_OBJ(obj);
        if (action == 4)
            assert(JS_SetPropertyStr(ctx, obj, "cycle", JS_DupValue(ctx, obj)) > 0);
        JSShape *shape = p->shape;
        assert(shape->is_hashed && js_rc(shape)->ref_count == 1);
        learn_own(ctx, p, x);
        learn_own(ctx, p, y);
        StubCacheEntry *ex = entry_for(ctx, shape, x);
        StubCacheEntry *ey = entry_for(ctx, shape, y);
        assert(ex != ey && ex->shape == shape && ey->shape == shape);
        assert(ey->next == stub_cache_index(shape, x) && js_rc(shape)->ref_count == 1);
        define_int(ctx, obj, x, 9);
        check_read(ctx, p, x, 9);
        check_read(ctx, p, y, 5);
        if (action == 0) {
            js_dup_shape(shape);
            assert(JS_DeleteProperty(ctx, obj, x, 0) > 0 && p->shape != shape);
            assert(!p->shape->stub_cache_head && ex->shape == shape && ey->shape == shape);
            js_free_shape(ctx->rt, shape);
        } else if (action == 1) {
            assert(JS_DeleteProperty(ctx, obj, x, 0) > 0);
        } else if (action == 2) {
            for (unsigned i = 0; i < 18; ++i) {
                char key[32];
                snprintf(key, sizeof(key), "append_%u", i);
                assert(JS_SetPropertyStr(ctx, obj, key, JS_NewInt32(ctx, i)) > 0);
            }
        }
        JS_FreeValue(ctx, obj);
        JS_RunGC(ctx->rt);
        assert(!ex->shape && !ey->shape);
    }
    puts("WEAK_SHAPE_APPEND_COW_DELETE_FREE_GC_PASS");
}

static void proto_and_names(JSContext *ctx, JSAtom x)
{
    JSValue holder = JS_NewObjectProto(ctx, JS_NULL);
    JSValue mid = JS_NewObjectProto(ctx, holder);
    JSValue obj = JS_NewObjectProto(ctx, mid);
    JSObject *p = JS_VALUE_GET_OBJ(obj), *h = JS_VALUE_GET_OBJ(holder);
    define_int(ctx, holder, x, 17);
    int refs = js_rc(h)->ref_count;
    stub_cache_insert(ctx, p, x, h, 0);
    assert(js_rc(h)->ref_count == refs);
    check_read(ctx, p, x, 17);
    define_int(ctx, holder, x, 21);
    check_read(ctx, p, x, 21);
    define_int(ctx, mid, x, 25);
    check_miss(ctx, p, x);
    assert(JS_DeleteProperty(ctx, mid, x, 0) > 0);
    stub_cache_insert(ctx, p, x, h, 0);
    assert(JS_SetPrototype(ctx, mid, JS_NULL) > 0);
    check_miss(ctx, p, x);
    stub_cache_insert(ctx, p, x, NULL, 0);
    expect_absent(ctx, p, x);
    define_int(ctx, mid, x, 23);
    check_miss(ctx, p, x);

    JSAtom first = JS_NewAtom(ctx, "stub_ephemeral_first");
    stub_cache_insert(ctx, p, first, NULL, 0);
    expect_absent(ctx, p, first);
    JS_FreeAtom(ctx, first);
    JSAtom reuse = JS_NewAtom(ctx, "stub_ephemeral_second");
    assert(first == reuse);
    check_miss(ctx, p, reuse);
    JS_FreeAtom(ctx, reuse);
    JS_SetPrototype(ctx, mid, holder);
    JS_FreeValue(ctx, obj);
    JS_FreeValue(ctx, mid);
    JS_FreeValue(ctx, holder);
    puts("WEAK_HOLDER_PROPERTY_LINK_AND_ATOM_REUSE_PASS");
}

static void collisions(JSContext *ctx)
{
    JSValue obj = JS_NewObjectProto(ctx, JS_NULL);
    JSObject *p = JS_VALUE_GET_OBJ(obj);
    JSAtom atoms[STUB_CACHE_SIZE + 1], known[STUB_CACHE_SIZE] = {0};
    for (unsigned i = 0; i <= STUB_CACHE_SIZE; ++i) {
        char key[32];
        snprintf(key, sizeof(key), "stub_collision_%u", i);
        JSAtom atom = atoms[i] = JS_NewAtom(ctx, key);
        unsigned idx = stub_cache_index(p->shape, atom) - 1;
        if (known[idx]) {
            stub_cache_insert(ctx, p, known[idx], NULL, 0);
            expect_absent(ctx, p, known[idx]);
            check_miss(ctx, p, atom);
            stub_cache_insert(ctx, p, atom, NULL, 0);
            expect_absent(ctx, p, atom);
            check_miss(ctx, p, known[idx]);
            assert(p->shape->stub_cache_head == idx + 1 &&
                   ctx->rt->stub_cache->entries[idx].next == 0);
            for (unsigned j = 0; j <= i; ++j)
                JS_FreeAtom(ctx, atoms[j]);
            JS_FreeValue(ctx, obj);
            puts("FULL_KEY_AND_COLLISION_PASS");
            return;
        }
        known[idx] = atom;
    }
    abort();
}

static void site_learns_before_sharing(JSContext *ctx)
{
    JSValue first_obj = eval_global(ctx, "({stub_cross_site_slot:7})");
    JSValue second_obj = eval_global(ctx, "({pad:0, stub_cross_site_slot:11})");
    JSValue third_obj = eval_global(ctx, "({stub_cross_site_slot:13, tail:0})");
    JSValue seed = eval_global(ctx, "(function seed(o){return o.stub_cross_site_slot;})");
    JSValue test = eval_global(ctx, "(function test(o){return o.stub_cross_site_slot;})");
    ReadICSite *site = JS_GetFunctionBytecode(test)->read_ic_sites;
    JSShape *first = JS_VALUE_GET_OBJ(first_obj)->shape;
    JSShape *second = JS_VALUE_GET_OBJ(second_obj)->shape;

    expect_call(ctx, seed, first_obj, 7);
    assert(!site->shape);
    expect_call(ctx, test, first_obj, 7);
    assert(site->shape == first && !site->alt.secondary_shape);
    expect_call(ctx, seed, second_obj, 11);
    expect_call(ctx, test, second_obj, 11);
    assert(site->shape == second && site->alt.secondary_shape == first);

    JSAtom atom = site->atom;
    learn_own(ctx, JS_VALUE_GET_OBJ(third_obj), atom);
    check_read(ctx, JS_VALUE_GET_OBJ(third_obj), atom, 13);
    StubCache *cache = ctx->rt->stub_cache;
    cache->probe_tick = 0;
    for (int i = 0; i < 31; i++) {
        expect_call(ctx, test, third_obj, 13);
        assert(site->shape == second && site->alt.secondary_shape == first);
    }
    assert(cache->probe_tick == 31);
    expect_call(ctx, test, third_obj, 13);
    JSShape *third = JS_VALUE_GET_OBJ(third_obj)->shape;
    assert(site->shape == third && cache->probe_tick == 32);
    for (int i = 0; i < 64; i++)
        expect_call(ctx, test, third_obj, 13);
    assert(cache->probe_tick == 32);
    puts("SAMPLED_MISS_RELEARNS_AND_RETURNS_TO_L1_PASS");
    JS_FreeValue(ctx, test);
    JS_FreeValue(ctx, seed);
    JS_FreeValue(ctx, first_obj);
    JS_FreeValue(ctx, second_obj);
    JS_FreeValue(ctx, third_obj);
    puts("L1_LEARNS_BOTH_SLOTS_BEFORE_SHARING_PASS");
}
#endif

int main(void)
{
    JSRuntime *rt = JS_NewRuntime();
    assert(rt);
    JSContext *ctx = JS_NewContext(rt);
    assert(ctx);
    prepare_scope(ctx);
#ifdef TEST_STUBCACHE
    JSAtom x = JS_NewAtom(ctx, "x"), y = JS_NewAtom(ctx, "y");
    shapes(ctx, x, y);
    proto_and_names(ctx, x);
    collisions(ctx);
    site_learns_before_sharing(ctx);
    JSValue live = fresh_layout(ctx, x, y);
    JSObject *p = JS_VALUE_GET_OBJ(live);
    learn_own(ctx, p, x);
    assert(p->shape->stub_cache_head);
    stub_cache_free(rt);
    assert(!p->shape->stub_cache_head && !rt->stub_cache);
    check_miss(ctx, p, x);
    JS_FreeValue(ctx, live);
    JS_FreeAtom(ctx, x);
    JS_FreeAtom(ctx, y);
    printf("LAYOUT: %zu-byte entry, %zu-byte allocation, %zu-byte site, %zu-byte shape\n",
           sizeof(StubCacheEntry), sizeof(StubCache), sizeof(ReadICSite), sizeof(JSShape));
#endif
    JS_FreeContext(ctx);
    JS_RunGC(rt);
    JS_FreeRuntime(rt);
    puts("STUB_LIFECYCLE_PASS");
    return 0;
}
