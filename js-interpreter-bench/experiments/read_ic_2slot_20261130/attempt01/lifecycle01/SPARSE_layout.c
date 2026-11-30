#include <stdio.h>
#include <stddef.h>
#include <stdint.h>
typedef struct JSShape JSShape;
typedef uint32_t JSAtom;
#include "read_ic_types.h"
int main(void) {
    printf("%zu %zu %zu %zu %zu\n", sizeof(ReadICSite),
        offsetof(ReadICSite, shape), offsetof(ReadICSite, holder_shape),
        offsetof(ReadICSite, prop_offset), offsetof(ReadICSite, atom));
    return 0;
}
