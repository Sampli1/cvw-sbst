/* Replica of the random baseline loop over the 15 instructions of tests/zbbzbc/example.
 * It uses the 16 random pairs of tests/alu/adder.*/
#include "sbst.inc"
#include "vectors.inc"

SBST_BEGIN
    la t0, add_vectors
    la t1, add_vectors_end
    SBST_SIG_INIT
1:  beq t0, t1, 2f
    lw a1, 0(t0)
    lw a2, 4(t0)
    clz a3, a1
    SBST_SIG a3
    ctz a3, a1
    SBST_SIG a3
    cpop a3, a1
    SBST_SIG a3
    orc.b a3, a1
    SBST_SIG a3
    rev8 a3, a1
    SBST_SIG a3
    sext.b a3, a1
    SBST_SIG a3
    sext.h a3, a1
    SBST_SIG a3
    zext.h a3, a2
    SBST_SIG a3
    min a3, a1, a2
    SBST_SIG a3
    minu a3, a1, a2
    SBST_SIG a3
    max a3, a1, a2
    SBST_SIG a3
    maxu a3, a1, a2
    SBST_SIG a3
    clmul a3, a1, a2
    SBST_SIG a3
    clmulh a3, a1, a2
    SBST_SIG a3
    clmulr a3, a1, a2
    SBST_SIG a3
    addi t0, t0, 8
    j 1b
2:  ret
SBST_END