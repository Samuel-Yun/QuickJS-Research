/* Experimental per-final-read-site 16B single-slot IC. */
#include "read_ic_config.h"
#define RDI_PROTO_TAG ((uintptr_t)1)
typedef struct ReadICSite {
    uintptr_t target; /* bit 0 == 0: JSShape *shape; bit 0 == 1: ProtoRead *entry */
    uint32_t prop_offset;
    JSAtom atom;
} ReadICSite;
_Static_assert(sizeof(ReadICSite) == 16, "16B single-slot read record");

typedef struct RDIFunctionDiag RDIFunctionDiag;
#ifdef READ_IC_DIAGNOSTIC
#define RDI_DPARAM , RDICounters *d
#define RDI_DARG(x) , (x)
#define RDI_COUNT(field) (++d->field)
#define RDI_REASON(field) (++d->field)
#define RDI_DLOCAL(index) RDICounters *d = &b->read_ic_diag->sites[index]
#define RDI_QUERY() rdi_diag_query(d)
#define RDI_OCCUPY() rdi_diag_occupy(d)
#define RDI_REPLACE() (++rdi_diag_shape_unref, ++rdi_diag_shape_ref, ++d->replacements)
#else
#define RDI_DPARAM
#define RDI_DARG(x)
#define RDI_COUNT(field) ((void)0)
#define RDI_REASON(field) ((void)0)
#define RDI_DLOCAL(index)
#define RDI_QUERY() ((void)0)
#define RDI_OCCUPY() ((void)0)
#define RDI_REPLACE() ((void)0)
#endif
