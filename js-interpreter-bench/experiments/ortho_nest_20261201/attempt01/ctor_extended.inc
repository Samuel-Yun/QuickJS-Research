/* Shared runtime for the numeric and nested wrapper recipes. */
typedef struct CtorSlot {
    JSObject *holder;
    uint32_t offset;
} CtorSlot;

typedef struct CtorTicket {
    CtorSlot init, apply;
    uint32_t epoch;
} CtorTicket;

typedef union CtorRecipe {
    NumericRecipe numeric;
    NestedRecipe nested;
} CtorRecipe;

typedef struct ExtendedPlan {
    JSValue wrapper, initializer, apply;
    JSShape *final;
    CtorRecipe recipe;
    JSAtom init_atom, apply_atom;
    CtorTicket ticket;
} ExtendedPlan;

typedef struct ExtendedSeed {
    unsigned kind;
    JSValue initializer, apply, proto;
    CtorRecipe recipe;
    JSAtom init_atom, apply_atom;
} ExtendedSeed;

static inline BOOL ctor_matches(JSValueConst val, JSValueConst expected)
{
    return JS_VALUE_GET_TAG(val) == JS_TAG_OBJECT &&
           JS_VALUE_GET_OBJ(val) == JS_VALUE_GET_OBJ(expected);
}

static BOOL ctor_data_slot(JSObject *o, JSAtom atom, CtorSlot *slot, JSValue *out)
{
    for (unsigned depth = 0; o && depth < 32; depth++, o = o->shape->proto) {
        JSProperty *pr;
        if (o->is_exotic)
            return FALSE;
        o->is_prototype = 1; /* Includes the initializer's own descriptors. */
        JSShapeProperty *desc = find_own_property(&pr, o, atom);
        if (desc) {
            if (desc->flags & JS_PROP_TMASK)
                return FALSE;
            *slot = (CtorSlot){o, pr - o->prop};
            *out = pr->u.value;
            return TRUE;
        }
    }
    return FALSE;
}

static BOOL ctor_resolve(JSObject *proto, JSAtom init, JSAtom apply,
                         CtorTicket *ticket, JSValue *i, JSValue *a)
{
    if (!ctor_data_slot(proto, init, &ticket->init, i) ||
        JS_VALUE_GET_TAG(*i) != JS_TAG_OBJECT)
        return FALSE;
    JSObject *f = JS_VALUE_GET_OBJ(*i);
    if ((f->class_id != JS_CLASS_BYTECODE_FUNCTION &&
         f->class_id != JS_CLASS_COLD_BYTECODE_FUNCTION) ||
        !ctor_data_slot(f, apply, &ticket->apply, a) ||
        JS_VALUE_GET_TAG(*a) != JS_TAG_OBJECT)
        return FALSE;
    JSObject *p = JS_VALUE_GET_OBJ(*a);
    return p->class_id == JS_CLASS_C_FUNCTION &&
           p->u.cfunc.cproto == JS_CFUNC_generic_magic && !p->u.cfunc.magic &&
           p->u.cfunc.c_function.generic_magic == js_function_apply;
}

static const FourRecipe *ctor_fields(const CtorRecipe *recipe, unsigned kind)
{
    return kind == FOUR_NUMERIC ? &recipe->numeric.fields : &recipe->nested.fields;
}

static no_inline BOOL ctor_refresh_ticket(JSContext *ctx, ExtendedPlan *p,
                                          const FourRecipe *fields)
{
    CtorTicket ticket;
    JSValue i, a;
    NEST_COUNT(W_NEST_TICKET_REFRESH);
    if (!ctor_resolve(p->final->proto, p->init_atom, p->apply_atom, &ticket, &i, &a) ||
        !ctor_matches(i, p->initializer) || !ctor_matches(a, p->apply) ||
        !plan_chain(p->final->proto, fields))
        return FALSE;
    ticket.epoch = ctx->rt->proto_epoch_all;
    p->ticket = ticket;
    return TRUE;
}

/* Each cached holder is reachable from final->proto or the pinned initializer
 * while the epoch matches. An invalid ticket is never dereferenced. Check the
 * live slot values, since ordinary writes do not invalidate descriptors. */
static force_inline BOOL ctor_ticket_ok(JSContext *ctx, ExtendedPlan *p,
                                        const FourRecipe *fields)
{
    uint32_t epoch = ctx->rt->proto_epoch_all;
    if (likely(epoch == p->ticket.epoch && epoch != UINT32_MAX)) {
        const CtorSlot *i = &p->ticket.init, *a = &p->ticket.apply;
        NEST_COUNT(W_NEST_TICKET_HIT);
        return ctor_matches(i->holder->prop[i->offset].u.value, p->initializer) &&
               ctor_matches(a->holder->prop[a->offset].u.value, p->apply);
    }
    return ctor_refresh_ticket(ctx, p, fields);
}

static BOOL numeric_args_ok(const NumericRecipe *r, const JSValue *args)
{
    for (unsigned i = 0; i < 3; i++)
        if (!JS_IsNumber(args[r->fields.arg[i]]))
            return FALSE;
    return TRUE;
}

static JSValue numeric_value(JSValue v, JSValue zero)
{
    double n = JS_VALUE_GET_TAG(v) == JS_TAG_INT ? JS_VALUE_GET_INT(v) : JS_VALUE_GET_FLOAT64(v);
    return n != 0 && !isnan(n) ? v : zero;
}

static ExtendedPlan *nested_child_plan(JSContext *ctx, const NestedRecipe *r,
                                      JSObject *initializer)
{
    JSValue child;
    if (!nest_binding(initializer, r, &child) || r->child->kind != FOUR_NUMERIC)
        return NULL;
    ExtendedPlan *p = r->child->plan;
    if (!ctor_matches(child, p->wrapper))
        return NULL;
    JSObject *f = JS_VALUE_GET_OBJ(child);
    if (!f->is_constructor || f->class_id != JS_CLASS_BYTECODE_FUNCTION || f->is_exotic ||
        plan_proto(f) != p->final->proto || !numeric_args_ok(&p->recipe.numeric, r->constants) ||
        !ctor_ticket_ok(ctx, p, &p->recipe.numeric.fields))
        return NULL;
    return p;
}

static JSValue numeric_create(JSContext *ctx, ExtendedPlan *p, const JSValue *args)
{
    JSValue val = JS_NewObjectFromShape(ctx, js_dup_shape(p->final), JS_CLASS_OBJECT, NULL);
    if (likely(!JS_IsException(val))) {
        JSObject *o = JS_VALUE_GET_OBJ(val);
        for (unsigned i = 0; i < 3; i++)
            o->prop[i].u.value = numeric_value(args[p->recipe.numeric.fields.arg[i]], p->recipe.numeric.zero[i]);
    }
    return val;
}

static no_inline int ctor_ext_try(JSContext *ctx, FourSite *site, JSValueConst c,
                                  JSValueConst target, JSValue *args, JSValue *out)
{
    ExtendedPlan *p = site->plan;
    JSObject *f;
    if (!ctor_matches(c, p->wrapper) || !plan_base(ctx, c, target, site->argc, &f) ||
        plan_proto(f) != p->final->proto)
        return 0;
    if (site->kind == FOUR_NUMERIC) {
        if (!numeric_args_ok(&p->recipe.numeric, args) ||
            !ctor_ticket_ok(ctx, p, &p->recipe.numeric.fields) ||
            js_check_stack_overflow(ctx->rt, 4096 + sizeof(JSValue) * (size_t)site->argc * 2))
            return 0;
        for (unsigned i = 0; i < 4; i++)
            if (js_poll_interrupts(ctx))
                return 0;
        *out = numeric_create(ctx, p, args);
        NEST_COUNT(W_NEST_NUMERIC);
        return 1;
    }

    const NestedRecipe *r = &p->recipe.nested;
    if (!ctor_ticket_ok(ctx, p, &r->fields))
        return 0;
    /* Both allocations fit under the GC threshold and the old stack budget.
     * No callback may run between validation and the final store. */
    size_t budget = 16 * JS_MALLOC_ARENA_SIZE;
    size_t used = ctx->rt->malloc_ctx.malloc_state.malloc_size;
    if (used > SIZE_MAX - budget || used + budget > ctx->rt->malloc_gc_threshold ||
        js_check_stack_overflow(ctx->rt, 8192 + sizeof(JSValue) * (size_t)site->argc * 2))
        return 0;
    ExtendedPlan *child = NULL;
    if (r->kind == 1) {
        child = nested_child_plan(ctx, r, JS_VALUE_GET_OBJ(p->initializer));
        if (!child)
            return 0;
    }
    for (unsigned i = 0; i < 4; i++)
        if (js_poll_interrupts(ctx))
            return 0;
    *out = JS_NewObjectFromShape(ctx, js_dup_shape(p->final), JS_CLASS_OBJECT, NULL);
    if (JS_IsException(*out))
        return 1;
    JSObject *o = JS_VALUE_GET_OBJ(*out);
    if (child) {
        o->prop[0].u.value = JS_UNDEFINED;
        /* Interrupt hooks are excluded by plan_base. Preserve the child
         * polls at the same point, with no second child validation. */
        for (unsigned i = 0; i < 4; i++)
            js_poll_interrupts(ctx);
        JSValue val = numeric_create(ctx, child, r->constants);
        if (JS_IsException(val)) {
            JS_FreeValue(ctx, *out);
            *out = val;
            return 1;
        }
        o->prop[0].u.value = val;
        NEST_COUNT(W_NEST_CHILD);
    } else {
        for (unsigned i = 0; i < 2; i++)
            o->prop[i].u.value = JS_DupValue(ctx, args[r->fields.arg[i]]);
    }
    NEST_COUNT(W_NEST_PARENT);
    return 1;
}

static void ctor_release_plan(JSRuntime *rt, unsigned kind, void *plan)
{
    if (kind == FOUR_NONE)
        return;
    if (kind == FOUR_FULL) {
        FullPlan *p = plan;
        JS_FreeValueRT(rt, p->callee);
        js_free_shape_null(rt, p->final);
    } else {
        ExtendedPlan *p = plan;
        JS_FreeValueRT(rt, p->wrapper);
        JS_FreeValueRT(rt, p->initializer);
        JS_FreeValueRT(rt, p->apply);
        js_free_shape_null(rt, p->final);
    }
    js_free_rt(rt, plan);
}

static void ctor_mark_site(JSRuntime *rt, FourSite *site, JS_MarkFunc *mark)
{
    JS_MarkValue(rt, site->negative, mark);
    if (site->kind == FOUR_FULL) {
        FullPlan *p = site->plan;
        JS_MarkValue(rt, p->callee, mark);
        mark(rt, &p->final->header);
    } else if (site->kind != FOUR_NONE) {
        ExtendedPlan *p = site->plan;
        JS_MarkValue(rt, p->wrapper, mark);
        JS_MarkValue(rt, p->initializer, mark);
        JS_MarkValue(rt, p->apply, mark);
        mark(rt, &p->final->header);
    }
}

static void ctor_publish(JSContext *ctx, FourSite *site, unsigned kind, void *plan)
{
    void *old_plan = site->plan;
    unsigned old_kind = site->kind;
    JSValue negative = site->negative;
    site->kind = kind;
    site->plan = plan;
    site->negative = JS_UNDEFINED;
    ctor_release_plan(ctx->rt, old_kind, old_plan);
    JS_FreeValue(ctx, negative);
}

static unsigned ctor_seed(JSContext *ctx, FourSite *site, JSValueConst c,
                          JSValueConst target, JSValue *args, ExtendedSeed *seed)
{
    unsigned argc = site->argc;
    if (argc != 0 && argc != 2 && argc != 3)
        return FOUR_NONE;
    JSObject *f, *proto;
    JSAtom init, apply;
    JSValue i, a;
    CtorTicket ticket;
    NEST_COUNT(W_NEST_SEED);
    if (!plan_base(ctx, c, target, argc, &f) ||
        !np_wrapper(f->u.func.function_bytecode, &init, &apply) ||
        !(proto = plan_proto(f)) || !ctor_resolve(proto, init, apply, &ticket, &i, &a))
        return FOUR_NONE;
    JSObject *initializer = JS_VALUE_GET_OBJ(i);
    JSFunctionBytecode *b = initializer->u.func.function_bytecode;
    unsigned kind = FOUR_NUMERIC;
    if (argc == 3) {
        if (!np_recipe(b, &seed->recipe.numeric) || !numeric_args_ok(&seed->recipe.numeric, args) ||
            js_check_stack_overflow(ctx->rt, 4096 + sizeof(JSValue) * (size_t)argc * 2))
            return FOUR_NONE;
    } else {
        NestedRecipe *r = &seed->recipe.nested;
        kind = FOUR_NESTED;
        if (initializer->class_id != JS_CLASS_BYTECODE_FUNCTION ||
            !nest_recipe(b, r) || r->kind != (argc ? 2 : 1) ||
            (r->kind == 1 && !nested_child_plan(ctx, r, initializer)))
            return FOUR_NONE;
    }
    if (!plan_chain(proto, ctor_fields(&seed->recipe, kind)))
        return FOUR_NONE;
    seed->initializer = JS_DupValue(ctx, i);
    seed->apply = JS_DupValue(ctx, a);
    seed->proto = JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, proto));
    seed->init_atom = init;
    seed->apply_atom = apply;
    return kind;
}

static void ctor_learn(JSContext *ctx, FourSite *site, JSValueConst c,
                       JSValueConst result, const ExtendedSeed *seed)
{
    if (JS_VALUE_GET_TAG(result) != JS_TAG_OBJECT)
        return;
    JSObject *proto = plan_proto(JS_VALUE_GET_OBJ(c));
    JSObject *o = JS_VALUE_GET_OBJ(result);
    const FourRecipe *fields = ctor_fields(&seed->recipe, seed->kind);
    CtorTicket ticket;
    JSValue i, a;
    if (proto != JS_VALUE_GET_OBJ(seed->proto) ||
        !ctor_resolve(proto, seed->init_atom, seed->apply_atom, &ticket, &i, &a) ||
        !ctor_matches(i, seed->initializer) || !ctor_matches(a, seed->apply) ||
        !plan_chain(proto, fields) ||
        o->class_id != JS_CLASS_OBJECT || o->is_exotic || !o->shape->is_hashed ||
        o->shape->proto != proto || o->shape->prop_count != fields->n ||
        o->shape->deleted_prop_count)
        return;
    const JSShapeProperty *desc = get_shape_prop(o->shape);
    for (unsigned j = 0; j < fields->n; j++)
        if (desc[j].atom != fields->atom[j] || desc[j].flags != JS_PROP_C_W_E)
            return;
    if (seed->kind == FOUR_NESTED && seed->recipe.nested.kind == 1 &&
        !nested_child_plan(ctx, &seed->recipe.nested, JS_VALUE_GET_OBJ(i)))
        return;
    ExtendedPlan *p = js_malloc_rt(ctx->rt, sizeof(*p));
    if (!p)
        return;
    p->wrapper = JS_DupValue(ctx, c);
    p->initializer = JS_DupValue(ctx, i);
    p->apply = JS_DupValue(ctx, a);
    p->final = js_dup_shape(o->shape);
    p->recipe = seed->recipe;
    p->init_atom = seed->init_atom;
    p->apply_atom = seed->apply_atom;
    ticket.epoch = ctx->rt->proto_epoch_all;
    p->ticket = ticket;
    NEST_COUNT(W_NEST_PUBLISH);
    ctor_publish(ctx, site, seed->kind, p);
}

static force_inline BOOL ctor_negative(FourSite *site, JSValueConst callee)
{
    return JS_VALUE_GET_TAG(site->negative) == JS_TAG_OBJECT &&
           ctor_matches(callee, site->negative);
}

static void ctor_remember_negative(JSContext *ctx, FourSite *site, JSValueConst callee)
{
    if (JS_VALUE_GET_TAG(callee) != JS_TAG_OBJECT)
        return;
    JSObject *f = JS_VALUE_GET_OBJ(callee);
    if (f->class_id == JS_CLASS_COLD_BYTECODE_FUNCTION)
        return;
    if (f->class_id == JS_CLASS_BYTECODE_FUNCTION) {
        JSFunctionBytecode *b = f->u.func.function_bytecode;
        FourRecipe r;
        JSAtom init, apply;
        if (!b->read_ic_ready || plan_recipe(b, &r) || np_wrapper(b, &init, &apply))
            return;
    }
    JSValue old = site->negative;
    site->negative = JS_DupValue(ctx, callee);
    JS_FreeValue(ctx, old);
}

static no_inline JSValue four_ctor_slow_and_learn(JSContext *ctx, FourSite *site,
                                                  JSValueConst callee, JSValueConst target,
                                                  JSValue *args)
{
    ExtendedSeed seed = {0};
    seed.kind = ctor_seed(ctx, site, callee, target, args, &seed);
    BOOL full = !seed.kind && plan_slow_eligible(ctx, callee, target, site->argc);
    JSValue result = JS_CallConstructorInternal(ctx, callee, target, site->argc, args, 0);
    if (!JS_IsException(result)) {
        if (seed.kind)
            ctor_learn(ctx, site, callee, result, &seed);
        else if (full)
            plan_learn(ctx, site, callee, result);
        else
            ctor_remember_negative(ctx, site, callee);
    }
    if (seed.kind) {
        JS_FreeValue(ctx, seed.initializer);
        JS_FreeValue(ctx, seed.apply);
        JS_FreeValue(ctx, seed.proto);
    }
    return result;
}
