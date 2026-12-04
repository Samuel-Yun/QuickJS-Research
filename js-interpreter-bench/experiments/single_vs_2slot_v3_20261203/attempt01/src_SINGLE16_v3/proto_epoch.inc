/* UINT32_MAX is permanent saturation. No recorded epoch can match it. */
static inline void proto_epoch_bump(uint32_t *epoch)
{
    if (*epoch != UINT32_MAX)
        ++*epoch;
}

static inline void proto_epoch_note(JSRuntime *rt, JSObject *obj, JSAtom atom)
{
    if (unlikely(obj->is_prototype)) {
        proto_epoch_bump(&rt->proto_epoch[atom & 63]);
        proto_epoch_bump(&rt->proto_epoch_all);
    }
}

/* Link change or slot compaction may affect any cached name. */
static no_inline void proto_epoch_bump_all(JSRuntime *rt)
{
    for (unsigned i = 0; i != 64; i++)
        proto_epoch_bump(&rt->proto_epoch[i]);
    proto_epoch_bump(&rt->proto_epoch_all);
}
