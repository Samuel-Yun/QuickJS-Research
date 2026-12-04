/* Only polymorphic sites allocate this record. Null holders denote own slots. */
#ifndef RDI_POLY_DEMOTE_STREAK
#define RDI_POLY_DEMOTE_STREAK 1024
#endif

enum { RDI_POLY_CAPACITY = 4 };

typedef struct PolyRead {
    JSShape *shapes[RDI_POLY_CAPACITY];
    uint32_t offsets[RDI_POLY_CAPACITY];
    uint8_t count, next_evict, has_proto;
    uint16_t dom_streak;
    uint32_t epochs[RDI_POLY_CAPACITY];
    JSObject *holders[RDI_POLY_CAPACITY];
} PolyRead;

_Static_assert(_Alignof(JSShape) >= 4 && _Alignof(ProtoRead) >= 4 &&
               _Alignof(PolyRead) >= 4, "read IC needs two pointer tag bits");
_Static_assert(sizeof(PolyRead) == 104, "four-entry record on the experimental host");
_Static_assert(RDI_POLY_DEMOTE_STREAK <= UINT16_MAX, "dominance counter width");

static void rdi_release_entry(JSRuntime *rt, JSShape *shape, JSObject *holder)
{
    js_free_shape_null(rt, shape);
    if (holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, holder));
}

static void rdi_poly_free(JSRuntime *rt, PolyRead *poly)
{
    PolyRead saved = *poly;
    js_free_rt(rt, poly);
    for (uint8_t i = 0; i < saved.count; i++)
        rdi_release_entry(rt, saved.shapes[i], saved.holders[i]);
}

static void rdi_poly_mark(JSRuntime *rt, PolyRead *poly, JS_MarkFunc *mark_func)
{
    for (uint8_t i = 0; i < poly->count; i++) {
        mark_func(rt, &poly->shapes[i]->header);
        if (poly->holders[i])
            mark_func(rt, &poly->holders[i]->header);
    }
}

#if RDI_POLY_DEMOTE_STREAK
static void rdi_poly_demote(JSRuntime *rt, ReadICSite *site, PolyRead *poly)
{
    uintptr_t target = (uintptr_t)poly->shapes[0];
    if (poly->has_proto && poly->holders[0]) {
        ProtoRead *entry = js_malloc_rt(rt, sizeof(*entry));
        if (!entry)
            return;
        *entry = (ProtoRead){poly->shapes[0], poly->holders[0], poly->epochs[0]};
        target = (uintptr_t)entry | RDI_PROTO_TAG;
    }
    /* Transfer slot 0's references to the new monomorphic record. */
    site->prop_offset = poly->offsets[0];
    site->target = target;
    poly->shapes[0] = NULL;
    poly->holders[0] = NULL;
    rdi_poly_free(rt, poly);
}
#endif

static no_inline JSValue rdi_poly_probe(JSContext *ctx, ReadICSite *site,
                                        JSValueConst obj)
{
    PolyRead *poly = (PolyRead *)(site->target & ~RDI_TAG_MASK);

    if (JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT) {
        JSObject *receiver = JS_VALUE_GET_OBJ(obj);
        if (receiver->class_id == JS_CLASS_OBJECT && !receiver->is_exotic) {
            for (uint8_t i = 0; i < poly->count; i++) {
                if (poly->shapes[i] != receiver->shape)
                    continue;
                JSObject *storage = receiver;
                if (poly->has_proto && poly->holders[i]) {
                    if (poly->epochs[i] != ctx->rt->proto_epoch[site->atom & 63])
                        break;
                    storage = poly->holders[i];
                }
                /* Releasing the other entries may run finalizers. Own the
                   result before demotion and never use its slot address after. */
                JSValue val = JS_DupValue(ctx, storage->prop[poly->offsets[i]].u.value);
#if RDI_POLY_DEMOTE_STREAK
                if (i != 0) {
                    poly->dom_streak = 0;
                } else if (++poly->dom_streak == RDI_POLY_DEMOTE_STREAK) {
                    poly->dom_streak = 0;
                    rdi_poly_demote(ctx->rt, site, poly);
                }
#endif
                return val;
            }
        }
    }
    poly->dom_streak = 0;
    return JS_UNINITIALIZED;
}

static void rdi_poly_store(PolyRead *poly, unsigned i, JSShape *shape,
                           JSObject *holder, uint32_t offset, uint32_t epoch)
{
    poly->shapes[i] = shape;
    poly->offsets[i] = offset;
    poly->holders[i] = holder;
    poly->epochs[i] = epoch;
}

static no_inline void rdi_learn(JSContext *ctx, ReadICSite *site,
                                 JSShape *shape, JSObject *holder,
                                 uint32_t offset, uint32_t epoch)
{
    JSRuntime *rt = ctx->rt;
    uintptr_t target = site->target;
    if (target & RDI_POLY_TAG) {
        PolyRead *poly = (PolyRead *)(target & ~RDI_TAG_MASK);
        unsigned i;
        for (i = 0; i < poly->count && poly->shapes[i] != shape; i++) {
        }
        if (i == RDI_POLY_CAPACITY) {
            i = poly->next_evict;
            poly->next_evict = (i + 1) % RDI_POLY_CAPACITY;
        } else if (i == poly->count) {
            poly->count++;
        }
        JSShape *old_shape = poly->shapes[i];
        JSObject *old_holder = poly->holders[i];
        if (holder)
            JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
        rdi_poly_store(poly, i, js_dup_shape(shape), holder, offset, epoch);
        poly->has_proto = 0;
        for (unsigned j = 0; j < poly->count; j++)
            poly->has_proto |= poly->holders[j] != NULL;
        poly->dom_streak = 0;
        rdi_release_entry(rt, old_shape, old_holder);
        return;
    }

    ProtoRead *old_proto = (target & RDI_PROTO_TAG)
        ? (ProtoRead *)(target & ~RDI_TAG_MASK) : NULL;
    JSShape *old_shape = old_proto ? old_proto->shape : (JSShape *)target;
    JSObject *old_holder = old_proto ? old_proto->holder : NULL;
    if (old_shape && old_shape != shape) {
        PolyRead *poly = js_mallocz_rt(rt, sizeof(*poly));
        if (poly) {
            if (holder)
                JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
            rdi_poly_store(poly, 0, js_dup_shape(shape), holder, offset, epoch);
            rdi_poly_store(poly, 1, old_shape, old_holder, site->prop_offset,
                           old_proto ? old_proto->epoch : 0);
            poly->count = 2;
            poly->has_proto = holder || old_holder;
            site->target = (uintptr_t)poly | RDI_POLY_TAG;
            /* The old monomorphic references now belong to slot 1. */
            js_free_rt(rt, old_proto);
            return;
        }
        return;
    }
    if (holder) {
        ProtoRead *entry = old_proto;
        if (!entry) {
            entry = js_malloc_rt(rt, sizeof(*entry));
            if (!entry)
                return;
        }
        JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
        *entry = (ProtoRead){js_dup_shape(shape), holder, epoch};
        target = (uintptr_t)entry | RDI_PROTO_TAG;
    } else {
        target = (uintptr_t)js_dup_shape(shape);
    }
    site->prop_offset = offset;
    site->target = target;
    if (!holder)
        js_free_rt(rt, old_proto);
    rdi_release_entry(rt, old_shape, old_holder);
}
