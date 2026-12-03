/* Retain one inline primary and allocate up to three alternatives on demand. */
typedef struct ProtoSlot {
    JSShape *shape;
    JSObject *holder;
    uint16_t offset;
} ProtoSlot;

typedef struct ProtoRead {
    JSObject *holder;
    uint32_t epoch;
    uint8_t expanded, count, next;
    ProtoSlot extra[];
} ProtoRead;

static void proto_slot_drop(JSRuntime *rt, ProtoSlot p)
{
    js_free_shape_null(rt, p.shape);
    JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, p.holder));
}

static void proto_read_free(JSRuntime *rt, ProtoRead *entry)
{
    if (!entry)
        return;
    for (unsigned i=0; i<entry->count; ++i)
        proto_slot_drop(rt, entry->extra[i]);
    JS_FreeValueRT(rt, JS_MKPTR(JS_TAG_OBJECT, entry->holder));
    js_free_rt(rt, entry);
}

static void proto_read_mark(JSRuntime *rt, ProtoRead *entry, JS_MarkFunc *mark)
{
    mark(rt, &entry->holder->header);
    for (unsigned i=0; i<entry->count; ++i) {
        mark(rt, &entry->extra[i].holder->header);
        mark(rt, &entry->extra[i].shape->header);
    }
}

static no_inline BOOL proto_extra_try(JSContext *ctx, ReadICSite *site, JSShape *shape, JSValue *result)
{
    ProtoRead *entry = site->alt.proto_read;
    for (unsigned i=0; i<entry->count; ++i) {
        ProtoSlot *slot=&entry->extra[i];
        if (slot->shape==shape) {
            ProtoSlot next = *slot;
            *slot = (ProtoSlot){site->shape, entry->holder, site->prop_offset};
            site->shape = next.shape;
            site->prop_offset = next.offset;
            entry->holder = next.holder;
            *result = JS_DupValue(ctx, next.holder->prop[next.offset].u.value);
            PIC_COUNT(W_PIC_PROTO_HIT);
            return TRUE;
        }
    }
    return FALSE;
}

static force_inline BOOL proto_pic_try(JSContext *ctx, ReadICSite *site, JSShape *shape, JSValue *result)
{
    ProtoRead *entry=site->alt.proto_read;
    if (entry->epoch != ctx->rt->proto_epoch[site->atom & 63])
        return FALSE;
    if (site->shape==shape) {
        *result=JS_DupValue(ctx, entry->holder->prop[site->prop_offset].u.value);
        REF_COUNT(W_REF_HIT);
        return TRUE;
    }
    return entry->count && proto_extra_try(ctx,site,shape,result);
}

static no_inline void v6_proto_update(JSContext *ctx, ReadICSite *site,
                                     JSObject *receiver, JSObject *holder, uint32_t offset)
{
    JSRuntime *rt=ctx->rt;
    uint32_t epoch=rt->proto_epoch[site->atom & 63];
    if (!receiver->shape->is_hashed || epoch==UINT32_MAX ||
        receiver->class_id!=JS_CLASS_OBJECT || receiver->is_exotic)
        return;
    JSObject *p;
    for (p=receiver->shape->proto; p; p=p->shape->proto) {
        if (p->class_id!=JS_CLASS_OBJECT || p->is_exotic || !p->is_prototype)
            return;
        if (p==holder)
            break;
    }
    if (p!=holder)
        return;
    ProtoRead *old=site->secondary_offset==RDI_PROTO_SENTINEL ? site->alt.proto_read : NULL;
    if (old && old->epoch==epoch && site->shape!=receiver->shape) {
        ProtoRead *entry=old;
        if (!old->expanded) {
            entry=js_malloc_rt(rt,sizeof(*entry)+3*sizeof(ProtoSlot));
            if (!entry)
                return;
            *entry=*old;
            entry->expanded=1;
            site->alt.proto_read=entry;
            /* The new allocation took over the primary holder reference. */
            js_free_rt(rt,old);
        }
        BOOL full=entry->count==3;
        unsigned index=full ? entry->next : entry->count++;
        ProtoSlot victim=full ? entry->extra[index] : (ProtoSlot){0};
        entry->next=(index+1)%3;
        JS_DupValue(ctx,JS_MKPTR(JS_TAG_OBJECT,holder));
        entry->extra[index]=(ProtoSlot){js_dup_shape(receiver->shape),holder,offset};
        PIC_COUNT(W_PIC_PROTO_FILL);
        if (victim.shape)
            proto_slot_drop(rt,victim);
        return;
    }
    ProtoRead *entry=js_malloc_rt(rt,sizeof(*entry));
    if (!entry)
        return;
    JS_DupValue(ctx,JS_MKPTR(JS_TAG_OBJECT,holder));
    *entry=(ProtoRead){.holder=holder,.epoch=epoch};
    JSShape *old_shape=site->shape;
    site->shape=js_dup_shape(receiver->shape);
    site->prop_offset=offset;
    site->alt.proto_read=entry;
    site->secondary_offset=RDI_PROTO_SENTINEL;
    REF_COUNT(W_REF_FILL);
    js_free_shape_null(rt,old_shape);
    proto_read_free(rt,old);
}
