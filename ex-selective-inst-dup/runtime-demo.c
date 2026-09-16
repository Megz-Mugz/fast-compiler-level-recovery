#include "external.h"

/* Exercise runtime linkage directly; this does not run the LLVM pass. */
int main(void)
{
    check_flag();
    return 0;
}
