/* LFSR version of the random baseline loop over the 15 instructions of tests/zbbzbc/example.
 * The pairs (a1, a2) are consecutive words of a xorshift32 sequence. */
#include "sbst.inc"

SBST_BEGIN
    SBST_SIG_INIT
    li a1, 0x91b7584a   /* set the seed */
    mv a2, a1
    slli t2, a2, 13
    xor a2, a2, t2
    srli t2, a2, 17
    xor a2, a2, t2
    slli t2, a2, 5
    xor a2, a2, t2
    li t3, 0
    li t0, 14           /* we can tune the number of pairs, cycles will change*/
1:  and t4, a1, a2
    srl a4, t4, t3
    or t4, a1, a2
    sll a5, t4, t3
    clz a3, a4
    SBST_SIG a3
    ctz a3, a5
    SBST_SIG a3
    cpop a3, a5
    SBST_SIG a3
    orc.b a3, a4
    SBST_SIG a3
    rev8 a3, a1
    SBST_SIG a3
    sext.b a3, a2
    SBST_SIG a3
    sext.h a3, a4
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
    mv a1, a2
    slli t2, a2, 13
    xor a2, a2, t2
    srli t2, a2, 17
    xor a2, a2, t2
    slli t2, a2, 5
    xor a2, a2, t2
    addi t3, t3, 5
    addi t0, t0, -1
    bnez t0, 1b
    ret
SBST_END