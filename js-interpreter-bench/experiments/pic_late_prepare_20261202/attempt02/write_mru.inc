static void st_drop_entry(JSRuntime *rt, StoreSite entry)
{
    js_free_shape_null(rt,entry.to);
    js_free_shape_null(rt,entry.from);
}

static StoreSite *st_replacement(JSRuntime *rt, StoreSite *site, JSShape *shape)
{
    if (!site->to || site->to==shape || site->from==shape)
        return site;
    if (!site->extra) {
        site->extra=js_mallocz_rt(rt,sizeof(*site));
        if (!site->extra)
            return NULL;
    }
    return site->extra;
}

/* The one inlined path is an own overwrite in the primary slot. The
 * alternate, transitions, learning, and releases run in this handler. */
static no_inline int st_miss(JSContext *ctx, StoreSite *site, JSValueConst obj, JSValue val)
{
    StoreSite *alt = site->extra;
    if (alt && !site->from && !alt->from && JS_VALUE_GET_TAG(obj) == JS_TAG_OBJECT) {
        JSObject *p = JS_VALUE_GET_OBJ(obj);
        if (p->shape == alt->to && p->class_id == JS_CLASS_OBJECT && !p->is_exotic) {
            JSShape *old_shape = site->to;
            uint32_t old_offset = site->offset;
            site->to = alt->to;
            site->offset = alt->offset;
            alt->to = old_shape;
            alt->offset = old_offset;
            PIC_COUNT(W_PIC_WRITE_ALT);
            PIC_COUNT(W_PIC_WRITE_PROMOTE);
            XIC_COUNT(W_IC_OVERWRITE);
            set_value(ctx, &p->prop[site->offset].u.value, val);
            return TRUE;
        }
    }
    if (alt && st_try(ctx, alt, obj, val, NULL)) {
        PIC_COUNT(W_PIC_WRITE_ALT);
        return TRUE;
    }
    if (st_try(ctx,site,obj,val,NULL))
        return TRUE;
    if (JS_VALUE_GET_TAG(obj)==JS_TAG_OBJECT) {
        JSObject *p=JS_VALUE_GET_OBJ(obj);
        JSProperty *pr;
        JSShapeProperty *desc=find_own_property(&pr,p,site->atom);
        if (desc && (desc->flags & (JS_PROP_TMASK | JS_PROP_WRITABLE | JS_PROP_LENGTH))==JS_PROP_WRITABLE) {
            StoreSite old={0};
            if (p->class_id==JS_CLASS_OBJECT && !p->is_exotic && p->shape->is_hashed) {
                StoreSite *slot=st_replacement(ctx->rt,site,p->shape);
                if (slot && !slot->from) {
                    old=*slot;
                    slot->to=js_dup_shape(p->shape);
                    slot->atom=site->atom;
                    slot->offset=pr-p->prop;
                    XIC_COUNT(W_IC_OWN_FILL);
                }
            }
            set_value(ctx,&pr->u.value,val);
            st_drop_entry(ctx->rt,old);
            return TRUE;
        }
    }
    XIC_COUNT(W_IC_FALLBACK);
    StoreObservation o={0};
    o.target=site;
    int ret=js_set_property_observed(ctx,obj,site->atom,val,obj,JS_PROP_THROW_STRICT,&o);
    if (o.learned.to) {
        StoreSite *slot=NULL;
        if (ret>0 && o.learned.epoch==ctx->rt->proto_epoch[site->atom & 63])
            slot=st_replacement(ctx->rt,site,o.learned.from);
        if (slot) {
            StoreSite old=*slot;
            o.learned.extra=slot->extra;
            *slot=o.learned;
            XIC_COUNT(W_IC_FILL);
            st_drop_entry(ctx->rt,old);
        } else {
            st_drop_entry(ctx->rt,o.learned);
        }
    }
    return ret;
}

static void st_mark(JSRuntime *rt, StoreSite *site, JS_MarkFunc *mark)
{
    if (site->to) mark(rt,&site->to->header);
    if (site->from) mark(rt,&site->from->header);
    if (site->extra) {
        StoreSite *s=site->extra;
        if (s->to) mark(rt,&s->to->header);
        if (s->from) mark(rt,&s->from->header);
    }
}

static void st_free(JSRuntime *rt, JSFunctionBytecode *b)
{
    for (uint32_t i=0;i<b->store_count;i++) {
        StoreSite *site=&b->store_sites[i];
        if (site->extra) {
            st_drop_entry(rt,*site->extra);
            js_free_rt(rt,site->extra);
        }
        st_drop_entry(rt,*site);
        JS_FreeAtomRT(rt,site->atom);
    }
    js_free_rt(rt,b->store_sites);
}
