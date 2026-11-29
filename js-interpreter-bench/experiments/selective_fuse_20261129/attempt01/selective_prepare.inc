/* Cold preparation only. Fingerprint original finalized bytecode, never the
   prepared image. Atoms are encoded by UTF-16 contents, not runtime atom IDs.
   The two fixed 64-bit hashes form a non-address 128-bit profile identifier. */
typedef struct SFId { uint64_t a,b; } SFId;
static void sf_byte(SFId*h,uint8_t x)
{
    h->a=(h->a^x)*UINT64_C(1099511628211);
    h->b=(h->b^x)*UINT64_C(14029467366897019727);
}
static void sf_u32(SFId*h,uint32_t x){for(int i=0;i<4;i++){sf_byte(h,x);x>>=8;}}
static void sf_bytes(SFId*h,const char*p,size_t n){sf_u32(h,n);for(size_t i=0;i<n;i++)sf_byte(h,(uint8_t)p[i]);}
static void sf_atom(JSContext*ctx,SFId*h,JSAtom atom,int basename)
{
    if(__JS_AtomIsTaggedInt(atom)){sf_u32(h,1);sf_u32(h,__JS_AtomToUInt32(atom));return;}
    if(atom==JS_ATOM_NULL){sf_u32(h,0);return;}
    JSAtomStruct*s=ctx->rt->atom_array[atom];uint32_t start=0;
    if(basename)for(uint32_t i=0;i<s->len;i++){int c=string_get(s,i);if(c=='/'||c=='\\')start=i+1;}
    sf_u32(h,2+s->atom_type);sf_u32(h,s->len-start);
    for(uint32_t i=start;i<s->len;i++){unsigned c=string_get(s,i);sf_byte(h,c);sf_byte(h,c>>8);}
}
static void sf_source(SFId*h,JSFunctionBytecode*b)
{
    if(b->has_debug&&b->debug.source)sf_bytes(h,b->debug.source,b->debug.source_len);
    else sf_u32(h,0);
}
static SFId sf_identity(JSContext*ctx,JSFunctionBytecode*b)
{
    SFId h={UINT64_C(14695981039346656037),UINT64_C(7809847782465536322)};
    int col=0,line=find_line_num(ctx,b,0,&col);
    sf_u32(&h,1);sf_u32(&h,b->byte_code_len);sf_u32(&h,b->arg_count);sf_u32(&h,b->var_count);
    sf_u32(&h,b->stack_size);sf_u32(&h,b->func_kind);sf_u32(&h,b->js_mode);sf_u32(&h,line);sf_u32(&h,col);
    sf_atom(ctx,&h,b->func_name,0);if(b->has_debug)sf_atom(ctx,&h,b->debug.filename,1);else sf_u32(&h,0);
    sf_source(&h,b);
    for(int i=0;i<b->closure_var_count;i++)sf_atom(ctx,&h,b->closure_var[i].var_name,0);
    if(b->vardefs)for(int i=0;i<b->arg_count+b->var_count;i++)sf_atom(ctx,&h,b->vardefs[i].var_name,0);
    for(int pos=0;pos<b->byte_code_len;){
        int op=b->byte_code_buf[pos];const JSOpCode*oi=&short_opcode_info(op);
        assert(oi->size&&pos+oi->size<=b->byte_code_len);sf_byte(&h,op);
        int atom=oi->fmt==OP_FMT_atom||oi->fmt==OP_FMT_atom_u8||oi->fmt==OP_FMT_atom_u16||oi->fmt==OP_FMT_atom_label_u8||oi->fmt==OP_FMT_atom_label_u16;
        int first=1;if(atom){sf_atom(ctx,&h,get_u32(b->byte_code_buf+pos+1),0);first=5;}
        for(int j=first;j<oi->size;j++)sf_byte(&h,b->byte_code_buf[pos+j]);
        pos+=oi->size;
    }
    sf_u32(&h,b->cpool_count);
    for(int i=0;i<b->cpool_count;i++){
        JSValue v=b->cpool[i];int tag=JS_VALUE_GET_TAG(v);sf_u32(&h,tag);
        if(tag==JS_TAG_STRING){JSString*s=JS_VALUE_GET_STRING(v);sf_u32(&h,s->len);for(int j=0;j<s->len;j++){unsigned c=string_get(s,j);sf_byte(&h,c);sf_byte(&h,c>>8);}}
        else if(tag==JS_TAG_INT)sf_u32(&h,JS_VALUE_GET_INT(v));
        else if(JS_TAG_IS_FLOAT64(tag)){double x=JS_VALUE_GET_FLOAT64(v);uint64_t u;memcpy(&u,&x,8);for(int j=0;j<8;j++){sf_byte(&h,u);u>>=8;}}
        else if(tag==JS_TAG_FUNCTION_BYTECODE){JSFunctionBytecode*c=JS_VALUE_GET_PTR(v);sf_atom(ctx,&h,c->func_name,0);sf_source(&h,c);sf_u32(&h,c->byte_code_len);}
        /* Other constant kinds remain distinguished by original source + tag.
           This selects an optional optimization; it never authorizes a JS read. */
    }
    return h;
}
#ifdef SF_SELECTIVE
#include "selected_sites.h"
typedef struct SFDecision{uint32_t begin,end;}SFDecision;
static SFDecision sf_decide(JSContext*ctx,JSFunctionBytecode*b)
{
    SFDecision d={0,0};uint32_t lo=0,hi=SF_SELECTED_COUNT;
    while(lo<hi){uint32_t m=(lo+hi)/2;if(sf_selected[m].len<(uint32_t)b->byte_code_len)lo=m+1;else hi=m;}
    uint32_t first=lo;while(hi<SF_SELECTED_COUNT&&sf_selected[hi].len==(uint32_t)b->byte_code_len)hi++;
    if(first==hi)return d; /* No matching length: no fingerprint work. */
    SFId h=sf_identity(ctx,b);
    for(uint32_t i=first;i<hi;i++)if(sf_selected[i].a==h.a&&sf_selected[i].b==h.b){
        d.begin=i;do{i++;}while(i<hi&&sf_selected[i].a==h.a&&sf_selected[i].b==h.b);d.end=i;break;
    }
    return d;
}
static int sf_skip(SFDecision*d,uint32_t pc)
{
    uint32_t lo=d->begin,hi=d->end;
    while(lo<hi){uint32_t m=(lo+hi)/2;if(sf_selected[m].pc<pc)lo=m+1;else hi=m;}
    return lo<d->end&&sf_selected[lo].pc==pc;
}
#endif
#ifdef SF_DIAG
static struct SFProfile*sf_prof_get(JSContext*ctx,JSFunctionBytecode*b,int n)
{
    int candidates=0,prev=-1,last=-2;
    for(int pos=0;pos<b->byte_code_len;){int op=b->byte_code_buf[pos];if(op==OP_get_field&&last==pos-1&&(prev==OP_get_arg0||prev==OP_get_loc0))candidates++;last=pos;prev=op;pos+=short_opcode_info(op).size;}
    if(!candidates)return NULL;
    SFId h=sf_identity(ctx,b);unsigned bucket=(h.a^h.b)&4095;struct SFProfile*p;
    for(p=sf_profiles[bucket];p;p=p->next)if(p->h1==h.a&&p->h2==h.b){assert(p->n==n&&p->len==b->byte_code_len);return p;}
    p=calloc(1,sizeof(*p));assert(p);p->rows=calloc(n,sizeof(*p->rows));assert(p->rows);
    p->h1=h.a;p->h2=h.b;p->n=n;p->len=b->byte_code_len;p->argc=b->arg_count;p->locals=b->var_count;
    char tmp[1024];p->name=strdup(JS_AtomGetStr(ctx,tmp,sizeof(tmp),b->func_name));assert(p->name);
    const char*file=b->has_debug?JS_AtomGetStr(ctx,tmp,sizeof(tmp),b->debug.filename):"";
    const char*slash=strrchr(file,'/');p->file=strdup(slash?slash+1:file);assert(p->file);
    p->line=find_line_num(ctx,b,0,&p->col);
#ifdef SF_SELECTIVE
    SFDecision decision=sf_decide(ctx,b);
#endif
    prev=-1;last=-2;int index=0;
    for(int pos=0;pos<b->byte_code_len;){int op=b->byte_code_buf[pos];
        if(op==OP_get_field||op==OP_get_field2){
            if(op==OP_get_field&&last==pos-1&&(prev==OP_get_arg0||prev==OP_get_loc0)){
                SFRow*r=&p->rows[index];r->pc=pos;r->kind=prev==OP_get_arg0?1:2;
#ifdef SF_ALL_DISABLED
                r->disabled=1;
#elif defined(SF_SELECTIVE)
                r->disabled=sf_skip(&decision,pos);
#endif
            }index++;
        }last=pos;prev=op;pos+=short_opcode_info(op).size;
    }
    p->next=sf_profiles[bucket];sf_profiles[bucket]=p;sf_profile_functions++;
    sf_profile_bytes+=sizeof(*p)+n*sizeof(*p->rows)+strlen(p->name)+strlen(p->file)+2;
    return p;
}
#endif
