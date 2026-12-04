/* Allocated only for polymorphic get_field2_rdi sites. */
enum { RDI_PIC_CAPACITY = 4 };

typedef struct ProtoPICSlot {
    JSShape *shape;
    JSObject *holder; /* NULL means an own property. */
    uint32_t offset;
    uint32_t epoch;
} ProtoPICSlot;

typedef struct ProtoPIC {
    ProtoPICSlot slots[RDI_PIC_CAPACITY];
    uint8_t count;
    uint8_t next;
} ProtoPIC;

_Static_assert(_Alignof(JSShape) >= 4 && _Alignof(ProtoRead) >= 4 &&
               _Alignof(ProtoPIC) >= 4, "two read IC tag bits");
_Static_assert(sizeof(ProtoPIC) == 104, "four get_field2 entries");

static no_inline const JSValue *rdi_poly_probe(JSRuntime *rt, const ProtoPIC *pic,
                                               JSObject *receiver, JSAtom atom)
{
    for (unsigned i = 0; i < pic->count; i++) {
        const ProtoPICSlot *entry = &pic->slots[i];
        if (entry->shape != receiver->shape)
            continue;
        JSObject *holder = entry->holder;
        if (holder && entry->epoch != rt->proto_epoch[atom & 63])
            return NULL;
        return &(holder ? holder : receiver)->prop[entry->offset].u.value;
    }
    return NULL;
}

static void rdi_release_pic_slot(JSRuntime *rt, ProtoPICSlot entry)
{
    js_free_shape_null(rt, entry.shape);
    if (entry.holder)
        JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, entry.holder));
}

static void rdi_poly_free(JSRuntime *rt, ProtoPIC *pic)
{
    ProtoPIC old = *pic;
    js_free_rt(rt, pic);
    for (unsigned i = 0; i < old.count; i++)
        rdi_release_pic_slot(rt, old.slots[i]);
}

static void rdi_poly_mark(JSRuntime *rt, ProtoPIC *pic, JS_MarkFunc *mark_func)
{
    for (unsigned i = 0; i < pic->count; i++) {
        ProtoPICSlot *entry = &pic->slots[i];
        mark_func(rt, &entry->shape->header);
        if (entry->holder)
            mark_func(rt, &entry->holder->header);
    }
}

static ProtoPICSlot rdi_copy_pic_slot(JSContext *ctx, JSShape *shape,
                                     JSObject *holder, uint32_t offset, uint32_t epoch)
{
    if (holder)
        JS_DupValue(ctx, JS_MKPTR(JS_TAG_OBJECT, holder));
    return (ProtoPICSlot){js_dup_shape(shape), holder, offset, epoch};
}

/* Used only after the baseline lookup has found a cacheable data property. */
static no_inline void rdi_update_method(JSContext *ctx, ReadICSite *site,
                                         JSShape *shape, JSObject *holder,
                                         uint32_t offset, uint32_t epoch)
{
    JSRuntime *rt = ctx->rt;
    uintptr_t target = site->target;
    if (target & RDI_POLY_TAG) {
        ProtoPIC *pic = (ProtoPIC *)(target & ~RDI_TAG_MASK);
        unsigned i;
        for (i = 0; i < pic->count && pic->slots[i].shape != shape; i++) {
        }
        if (i == RDI_PIC_CAPACITY) {
            i = pic->next;
            pic->next = (i + 1) % RDI_PIC_CAPACITY;
        } else if (i == pic->count) {
            pic->count++;
        }
        ProtoPICSlot old = pic->slots[i];
        pic->slots[i] = rdi_copy_pic_slot(ctx, shape, holder, offset, epoch);
        rdi_release_pic_slot(rt, old);
        return;
    }

    ProtoRead *old_proto = (target & RDI_PROTO_TAG)
        ? (ProtoRead *)(target & ~RDI_TAG_MASK) : NULL;
    ProtoPICSlot old = {
        old_proto ? old_proto->shape : (JSShape *)target,
        old_proto ? old_proto->holder : NULL,
        site->prop_offset,
        old_proto ? old_proto->epoch : 0,
    };
    if (old.shape && old.shape != shape) {
        ProtoPIC *pic = js_mallocz_rt(rt, sizeof(*pic));
        if (!pic)
            return;
        pic->slots[0] = rdi_copy_pic_slot(ctx, shape, holder, offset, epoch);
        pic->slots[1] = old; /* Existing references are transferred. */
        pic->count = 2;
        site->target = (uintptr_t)pic | RDI_POLY_TAG;
        js_free_rt(rt, old_proto);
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
    rdi_release_pic_slot(rt, old);
}
