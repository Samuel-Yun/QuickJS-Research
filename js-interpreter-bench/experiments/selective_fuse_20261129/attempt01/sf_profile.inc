/* Diagnostic-only C records. No shape/value references, no JS GC ownership.
   Nodes aggregate repeated compilations of the same static definition. */
typedef struct SFRow {
    uint32_t pc;
    uint8_t kind, disabled;
    uint64_t c[8]; /* prefix, try, hit, miss, handler, own, fallback, update */
} SFRow;
struct SFProfile {
    uint64_t h1,h2;
    int len,line,col,argc,locals,n;
    char *name,*file;
    SFRow *rows;
    struct SFProfile *next;
};
static struct SFProfile *sf_profiles[4096];
static uint64_t sf_profile_bytes,sf_profile_functions;
static void sf_prefix(JSFunctionBytecode *b,const uint8_t *pc)
{
    if(!b->sf_profile||!b->read_ic_sites||pc+5>=b->byte_code_buf+b->byte_code_len)return;
    if(pc[1]!=OP_get_field_rdi)return;
    ReadICSite *s=(ReadICSite*)(pc+2+get_u32(pc+2));
    uint32_t index=s-b->read_ic_sites;
    assert(index<b->read_ic_count);
    SFRow *r=&b->sf_profile->rows[index];
    if(r->kind){assert(r->pc==(uint32_t)(pc+1-b->byte_code_buf));r->c[0]++;}
}
static void sf_note(JSFunctionBytecode *b,uint32_t index,unsigned event)
{
    if(!b->sf_profile)return;
    assert(index<(unsigned)b->sf_profile->n && event<8);
    SFRow*r=&b->sf_profile->rows[index];if(r->kind)r->c[event]++;
}
static void sf_fuse(JSFunctionBytecode*b,const uint8_t *pc,unsigned event)
{
    ReadICSite*s=(ReadICSite*)(pc+1+get_u32(pc+1));
    sf_note(b,s-b->read_ic_sites,event);
}
static void sf_reset(void)
{
    for(int i=0;i<4096;i++)for(struct SFProfile*p=sf_profiles[i];p;p=p->next)
        for(int j=0;j<p->n;j++)memset(p->rows[j].c,0,sizeof(p->rows[j].c));
}
static void sf_json(const char*s)
{
    fputc('"',stderr);for(const unsigned char*p=(const unsigned char*)s;*p;p++){
        if(*p=='"'||*p=='\\'){fputc('\\',stderr);fputc(*p,stderr);}
        else if(*p<32)fprintf(stderr,"\\u%04x",*p);else fputc(*p,stderr);
    }fputc('"',stderr);
}
static void sf_report(void)
{
    fprintf(stderr,"SF_PROFILE:{\"schema\":1,\"C_bytes_requested\":%llu,\"function_records\":%llu,\"sites\":[",(unsigned long long)sf_profile_bytes,(unsigned long long)sf_profile_functions);
    unsigned k=0;
    for(int i=0;i<4096;i++)for(struct SFProfile*p=sf_profiles[i];p;p=p->next)for(int j=0;j<p->n;j++){
        SFRow*r=&p->rows[j];if(!r->kind||(!r->c[0]&&!r->c[4]))continue;
        fprintf(stderr,"%s{\"function_id\":\"%016llx%016llx\",\"function\":",k++?",":"",(unsigned long long)p->h1,(unsigned long long)p->h2);sf_json(p->name);
        fprintf(stderr,",\"file\":");sf_json(p->file);
        fprintf(stderr,",\"line\":%d,\"column\":%d,\"bytecode_len\":%d,\"argc\":%d,\"locals\":%d,\"read_pc\":%u,\"kind\":%u,\"disabled\":%u,\"prefix_entries\":%llu,\"attempts\":%llu,\"hits\":%llu,\"misses\":%llu,\"handler\":%llu,\"own\":%llu,\"fallback\":%llu,\"updates\":%llu}",
            p->line,p->col,p->len,p->argc,p->locals,r->pc,r->kind,r->disabled,
            (unsigned long long)r->c[0],(unsigned long long)r->c[1],(unsigned long long)r->c[2],(unsigned long long)r->c[3],
            (unsigned long long)r->c[4],(unsigned long long)r->c[5],(unsigned long long)r->c[6],(unsigned long long)r->c[7]);
    }fprintf(stderr,"]}\n");
}
