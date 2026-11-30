/* One 16-byte inline record. POLY uses prop_offset for the spill index and
   holder_id for the primary offset. Only non-keep own reads use these tags. */
#define RDI_STRIKE UINT32_C(0x40000000)
#define RDI_POLY UINT32_C(0x80000000)
#define RDI_MEGA UINT32_C(0xc0000000)
#define RDI_STATE_MASK RDI_MEGA
#define RDI_PAYLOAD_MASK (RDI_STRIKE - 1)

typedef struct ReadPolyEntry {
    uint32_t ids[4];
    uint32_t offsets[4];
} ReadPolyEntry;

struct ReadPolyPool {
    uint32_t count;
    uint32_t capacity;
    ReadPolyEntry entries[];
};

#ifndef POLY_COUNT
#define POLY_COUNT(name) ((void)0)
#endif

static force_inline uint32_t rdi_own_offset(ReadICSite *site)
{
    uint32_t encoded = site->prop_offset;
    if (likely(encoded < RDI_STRIKE))
        return encoded;
    if (encoded < RDI_POLY) {
        site->prop_offset = encoded & RDI_PAYLOAD_MASK;
        POLY_COUNT(W_STRIKE_CLEAR);
        return encoded & RDI_PAYLOAD_MASK;
    }
    /* MEGA has shape_id=0 and cannot call this helper. */
    return site->holder_id;
}

static force_inline uint32_t rdi_poly_probe(JSFunctionBytecode *b, ReadICSite *site, uint32_t id)
{
    ReadPolyEntry *entry = &b->read_ic_pool->entries[site->prop_offset & RDI_PAYLOAD_MASK];
    POLY_COUNT(W_POLY_PROBE);
    /* Index zero is the primary, already checked by the caller. */
    for (unsigned i = 1; i < 4; i++) {
        if (entry->ids[i] == id) {
            POLY_COUNT(W_POLY_HIT);
            return entry->offsets[i];
        }
    }
    return UINT32_MAX;
}

static no_inline uint32_t rdi_poly_new(JSRuntime *rt, JSFunctionBytecode *b)
{
    ReadPolyPool *pool = b->read_ic_pool;
    uint32_t count = pool ? pool->count : 0;
    uint32_t capacity = pool ? pool->capacity : 0;
    if (count == capacity) {
        size_t limit = (SIZE_MAX - sizeof(*pool)) / sizeof(ReadPolyEntry);
        if (limit > RDI_STRIKE)
            limit = RDI_STRIKE;
        if (count >= limit)
            return UINT32_MAX;
        size_t next = capacity ? (size_t)capacity * 2 : 1;
        if (next > limit)
            next = limit;
        pool = js_realloc_rt(rt, pool, sizeof(*pool) + next * sizeof(ReadPolyEntry));
        if (!pool)
            return UINT32_MAX;
        pool->count = count;
        pool->capacity = next;
        b->read_ic_pool = pool;
        POLY_COUNT(W_POOL_GROW);
    }
    return pool->count++;
}

static no_inline void rdi_own_miss(JSContext *ctx, JSFunctionBytecode *b, ReadICSite *site,
                                  uint32_t id, uint32_t offset)
{
    uint32_t state = site->prop_offset & RDI_STATE_MASK;
    if (state == RDI_MEGA) {
        POLY_COUNT(W_MEGA_BYPASS);
        return;
    }
    if (state == RDI_POLY) {
        ReadPolyEntry *entry = &b->read_ic_pool->entries[site->prop_offset & RDI_PAYLOAD_MASK];
        for (unsigned i = 1; i < 4; i++) {
            if (!entry->ids[i]) {
                entry->ids[i] = id;
                entry->offsets[i] = offset;
                POLY_COUNT(W_POLY_ADD);
                POLY_COUNT(W_RDI_UPDATE);
                return;
            }
        }
        site->shape_id = 0;
        site->holder_id = 0;
        site->prop_offset = RDI_MEGA;
        POLY_COUNT(W_MEGA_ENTER);
        POLY_COUNT(W_RDI_UPDATE);
        return;
    }
    if (!site->shape_id) {
        site->shape_id = id;
        site->prop_offset = offset;
        POLY_COUNT(W_RDI_UPDATE);
        return;
    }
    if (state == 0) {
        site->prop_offset |= RDI_STRIKE;
        POLY_COUNT(W_STRIKE_SET);
        return;
    }

    uint32_t primary_offset = site->prop_offset & RDI_PAYLOAD_MASK;
    uint32_t index = rdi_poly_new(ctx->rt, b);
    if (index == UINT32_MAX) {
        site->prop_offset = primary_offset;
        POLY_COUNT(W_POOL_OOM);
        return;
    }
    b->read_ic_pool->entries[index] = (ReadPolyEntry) {
        {site->shape_id, id, 0, 0}, {primary_offset, offset, 0, 0}
    };
    site->holder_id = primary_offset;
    site->prop_offset = RDI_POLY | index;
    POLY_COUNT(W_POLY_UPGRADE);
    POLY_COUNT(W_RDI_UPDATE);
}
