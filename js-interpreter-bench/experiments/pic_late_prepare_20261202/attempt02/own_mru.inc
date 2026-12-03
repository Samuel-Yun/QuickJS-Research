#define RDI_OWN_PIC UINT16_MAX-1
#define RDI_OWN_MASK UINT16_C(8191)
#define RDI_OWN_STRIKE UINT16_C(8192)
#define OWN_SPILL_SLOTS 5

typedef struct OwnSlot {
    JSShape *shape;
    uint16_t offset;
} OwnSlot;

typedef struct OwnPIC {
    OwnSlot slots[OWN_SPILL_SLOTS];
    unsigned next;
} OwnPIC;

static void own_pic_mark(JSRuntime *rt, OwnPIC *pic, JS_MarkFunc *mark)
{
    for (unsigned i=0;i<OWN_SPILL_SLOTS;i++)
        if (pic->slots[i].shape)
            mark(rt,&pic->slots[i].shape->header);
}

static void own_pic_free(JSRuntime *rt, OwnPIC *pic)
{
    for (unsigned i=0;i<OWN_SPILL_SLOTS;i++)
        js_free_shape_null(rt,pic->slots[i].shape);
    js_free_rt(rt,pic);
}

static force_inline void own_miss_streak_reset(ReadICSite *site)
{
    uint16_t state = site->secondary_offset;
    if (unlikely(state >= RDI_OWN_STRIKE && state < (RDI_OWN_PIC))) {
        site->secondary_offset = state & RDI_OWN_MASK;
        PIC_COUNT(W_PIC_OWN_RESET);
    }
}

static no_inline uint32_t own_pic_probe(ReadICSite *site, JSShape *shape)
{
    OwnPIC *pic = site->alt.own_pic;
    for (unsigned i = 0; i < OWN_SPILL_SLOTS; i++) {
        OwnSlot *slot = &pic->slots[i];
        if (slot->shape == shape) {
            OwnSlot next = *slot;
            *slot = (OwnSlot){site->shape, site->prop_offset};
            site->shape = next.shape;
            site->prop_offset = next.offset;
            PIC_COUNT(W_PIC_OWN_HIT);
            return next.offset;
        }
    }
    return UINT32_MAX;
}

static no_inline void rdi_update_own(JSContext *ctx, ReadICSite *site,
                                    JSShape *shape, uint32_t offset RDI_DPARAM)
{
    if (offset>RDI_OWN_MASK)
        return;
    RDI_COUNT(updates);
    REF_COUNT(W_REF_FILL);
    if (site->secondary_offset==RDI_OWN_PIC) {
        OwnPIC *pic=site->alt.own_pic;
        unsigned i=pic->next;
        JSShape *victim=pic->slots[i].shape;
        pic->slots[i]=(OwnSlot){js_dup_shape(shape),offset};
        pic->next=(i+1)%OWN_SPILL_SLOTS;
        js_free_shape_null(ctx->rt,victim);
        return;
    }
    unsigned strikes=site->secondary_offset/RDI_OWN_STRIKE;
    if (site->alt.secondary_shape && ++strikes>=8) {
        OwnPIC *pic=js_mallocz_rt(ctx->rt,sizeof(*pic));
        if (pic) {
            pic->slots[0]=(OwnSlot){site->alt.secondary_shape,site->secondary_offset&RDI_OWN_MASK};
            pic->slots[1]=(OwnSlot){js_dup_shape(shape),offset};
            pic->next=2;
            site->alt.own_pic=pic;
            site->secondary_offset=RDI_OWN_PIC;
            PIC_COUNT(W_PIC_OWN_UPGRADE);
            return;
        }
        strikes=0;
    }
    JSShape *victim=site->alt.secondary_shape;
    js_dup_shape(shape);
    site->alt.secondary_shape=site->shape;
    /* 8190/8191 at strike 7 would collide with the two sentinels. */
    if (site->prop_offset >= RDI_OWN_MASK-1 && strikes==7)
        strikes=6;
    site->secondary_offset=site->prop_offset+strikes*RDI_OWN_STRIKE;
    site->shape=shape;
    site->prop_offset=offset;
    js_free_shape_null(ctx->rt,victim);
}

static force_inline uint16_t rdi_promote(ReadICSite *site)
{
    JSShape *old=site->shape;
    uint16_t offset=site->secondary_offset&RDI_OWN_MASK;
    site->shape=site->alt.secondary_shape;
    site->alt.secondary_shape=old;
    site->secondary_offset=site->prop_offset;
    site->prop_offset=offset;
    REF_COUNT(W_REF_SIDE);
    return offset;
}
