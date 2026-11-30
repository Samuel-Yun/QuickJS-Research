/* Diagnostic build only. No JS/IC objects are changed by these counters. */
static const char *const wb_names[] = {
#define FMT(f)
#define DEF(id,size,pop,push,fmt) #id,
#define def(id,size,pop,push,fmt)
#include "quickjs-opcode.h"
#undef def
#undef DEF
#undef FMT
};
_Static_assert(countof(wb_names)==OP_COUNT && OP_COUNT<=256, "runtime opcode names");
enum {
    W_ARG_PAIR, W_LOC_PAIR, W_ARG_ELIGIBLE, W_LOC_ELIGIBLE,
    W_ARG_TRY, W_ARG_HIT, W_ARG_MISS, W_LOC_TRY, W_LOC_HIT, W_LOC_MISS,
    W_RDI_ENTER, W_RDI_OWN, W_RDI_FALLBACK, W_RDI_UPDATE,
    W_RDI2_ENTER, W_RDI2_OWN, W_RDI2_PROTO, W_RDI2_FALLBACK,
    W_RDI2_OWN_UPDATE, W_RDI2_PROTO_UPDATE,
    W_SECOND_PROBE, W_SECOND_HIT, W_SECOND_MOVE, W_SECOND_EVICT,
    W_FIND_OWN, W_COUNT
};
static const char *const wb_counter_names[W_COUNT] = {
    "arg0_pair", "loc0_pair", "arg0_eligible_pair", "loc0_eligible_pair",
    "arg0_fuse_attempt", "arg0_fuse_hit", "arg0_fuse_miss",
    "loc0_fuse_attempt", "loc0_fuse_hit", "loc0_fuse_miss",
    "rdi_enter", "rdi_own_hit", "rdi_fallback", "rdi_own_update",
    "rdi2_enter", "rdi2_own_hit", "rdi2_proto_hit", "rdi2_fallback",
    "rdi2_own_update", "rdi2_proto_update",
    "secondary_probe", "secondary_hit", "secondary_transfer", "secondary_eviction",
    "own_descriptor_queries"
};
static uint64_t wb_op[256], wb_c[W_COUNT], wb_epoch;
static int wb_active, wb_skip_drop, wb_last = -1, wb_penultimate = -1;
#define WB_ADD_EXPR(k) (wb_active ? (void)wb_c[k]++ : (void)0)
#define WB_ADD(k) do { if(wb_active) wb_c[k]++; } while(0)
/* Called at a real bytecode dispatch; previous PC belongs to this C activation.
   Entry/resume/exception restart resets it. Recursion has its own local state. */
static force_inline int wb_dispatch(JSFunctionBytecode *b, const uint8_t *pc,
                                    const uint8_t **prev, int *prev_op,
                                    uint64_t *epoch)
{
    int op = *pc;
    if (!wb_active) { *prev = NULL; return op; }
    if (*epoch != wb_epoch) { *prev = NULL; *epoch = wb_epoch; }
    if (wb_skip_drop) {
        assert(op == OP_drop); wb_skip_drop = 0; *prev = NULL; return op;
    }
    wb_op[op]++; wb_penultimate = wb_last; wb_last = op;
    int field = op == OP_get_field;
#ifdef WB_SPARSE
    field |= op == OP_get_field_rdi;
#endif
    if (field && *prev && pc == *prev + 1) {
        if (*prev_op == OP_get_arg0 || *prev_op == OP_get_loc0) {
            int local = *prev_op == OP_get_loc0;
            wb_c[local ? W_LOC_PAIR : W_ARG_PAIR]++;
            /* Frozen prepare's exact syntactic pair rule, in the final image.
               Allocation/UINT32 size failure is checked separately on SPARSE. */
            if (pc < b->byte_code_buf + b->byte_code_len)
                wb_c[local ? W_LOC_ELIGIBLE : W_ARG_ELIGIBLE]++;
        }
    }
    *prev = pc; *prev_op = op; return op;
}
void wb_begin(void)
{
    assert(!wb_active);
    memset(wb_op, 0, sizeof(wb_op)); memset(wb_c, 0, sizeof(wb_c));
    wb_epoch++; wb_skip_drop = 1; wb_last = wb_penultimate = -1; wb_active = 1;
}
void wb_end(void)
{
    assert(wb_active && !wb_skip_drop);
    /* The end marker is a fixed own global binding, invoked as get_var/call0.
       Exclude its two dispatched instructions, as well as begin's dropped result.
       There are no measured getter/property operations in this marker plumbing. */
    assert(wb_penultimate == OP_get_var && wb_last == OP_call0);
    assert(wb_op[OP_get_var] && wb_op[OP_call0]);
    wb_op[OP_get_var]--; wb_op[OP_call0]--; wb_active = 0;
    uint64_t total = 0; for(int i=0;i<256;i++) total += wb_op[i];
    fprintf(stderr,"WB_COUNTS:{\"total_dispatch\":%llu,\"counters\":{",(unsigned long long)total);
    for(int i=0;i<W_COUNT;i++) fprintf(stderr,"%s\"%s\":%llu",i?",":"",wb_counter_names[i],(unsigned long long)wb_c[i]);
    fprintf(stderr,"},\"opcodes\":{"); int first = 1;
    for(unsigned i=0;i<min_int(countof(wb_names),256);i++) if(wb_op[i]) {
        fprintf(stderr,"%s\"%s\":%llu",first?"":",",wb_names[i],(unsigned long long)wb_op[i]); first=0;
    }
    fprintf(stderr,"},\"marker_dispatches_excluded\":3}\n");
}
