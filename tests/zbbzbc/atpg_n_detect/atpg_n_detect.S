#include "sbst.inc"

SBST_BEGIN
    SBST_SIG_INIT

    /* clmul: 15 patterns */
    li     a1, 0x8552955a
    li     a2, 0x34632d8c
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x30ab7c1b
    li     a2, 0xc68d2168
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x011330f5
    li     a2, 0xeb1bf979
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0xf922c7bf
    li     a2, 0xd9a29572
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x78e1cd70
    li     a2, 0xf6dbf831
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x734d3ede
    li     a2, 0x73edd71e
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x158672ed
    li     a2, 0x67b04ab7
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x2308ad6d
    li     a2, 0x537f8f29
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x689e6fca
    li     a2, 0xd83d697a
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x80a418fb
    li     a2, 0x7d29acbd
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0xeeb09ab7
    li     a2, 0xa4e78552
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x440caf77
    li     a2, 0xfe115af6
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0xf5fa4c88
    li     a2, 0xab3daf9e
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x7934d3b7
    li     a2, 0x93f767db
    clmul  a3, a1, a2
    SBST_SIG a3
    li     a1, 0x366ef943
    li     a2, 0x8a32b9dc
    clmul  a3, a1, a2
    SBST_SIG a3

    /* clmulh: 5 patterns */
    li     a1, 0x9e5d0847
    li     a2, 0xa0f56c77
    clmulh a3, a1, a2
    SBST_SIG a3
    li     a1, 0xb99a57eb
    li     a2, 0xbf8f9371
    clmulh a3, a1, a2
    SBST_SIG a3
    li     a1, 0x56eb962b
    li     a2, 0x482d65a1
    clmulh a3, a1, a2
    SBST_SIG a3
    li     a1, 0xbbd478d3
    li     a2, 0xb5cbd7e2
    clmulh a3, a1, a2
    SBST_SIG a3
    li     a1, 0xe54f7070
    li     a2, 0xcf7b55f2
    clmulh a3, a1, a2
    SBST_SIG a3

    /* clmulr: 7 patterns */
    li     a1, 0xb5978ee5
    li     a2, 0xcead976e
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0x466c7000
    li     a2, 0xe90c6bcd
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0x14e3ef0e
    li     a2, 0x6d7479a7
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0xcf4d5628
    li     a2, 0x272bba6a
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0x7bddc76b
    li     a2, 0xe35aead4
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0x9e7ea793
    li     a2, 0xd388c8d4
    clmulr a3, a1, a2
    SBST_SIG a3
    li     a1, 0xa5d9cc9e
    li     a2, 0xb779be7d
    clmulr a3, a1, a2
    SBST_SIG a3

    /* cpop: 24 patterns */
    li     a1, 0xa4624e30
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x033b33a0
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xea8b7a21
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x00000048
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xa221805c
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xc65dd4bd
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x00c93007
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x00000000
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x620bce58
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xec0abe58
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x6defcdbf
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x2056d33f
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xcd091000
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x81245efe
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x15f4903f
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x5cc5b000
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x91058000
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xbbbfa857
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x6ccbdf9f
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x0c41903f
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x5fc99023
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x00becfcf
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0x7eddb7df
    cpop   a3, a1
    SBST_SIG a3
    li     a1, 0xfeddf742
    cpop   a3, a1
    SBST_SIG a3

    /* clz: 33 patterns */
    li     a1, 0x0004a451
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x001a0af8
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000003
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0000e000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x18550000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0db70000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000005
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000133
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x000107f6
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x000c4afb
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0000000c
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00800078
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000001
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000079
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00027051
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x02930e9d
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000434
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000a2a
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000259
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x04ab61f9
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0000170f
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0000002a
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0xc3f00000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x01b00972
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x0000001a
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00764000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000087
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00258728
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00003000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x00007000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x6c130000
    clz    a3, a1
    SBST_SIG a3
    li     a1, 0x2be20000
    clz    a3, a1
    SBST_SIG a3

    /* ctz: 33 patterns */
    li     a1, 0x03000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x90000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x88000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x41e00000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x10d44000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x89d6ee00
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xc4007400
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x63e82ba0
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x31f49000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x0dc80000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x20478000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x098c28c0
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xc2adc2ec
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x80000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x80b04d00
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x40000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xc1004580
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x8a000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x20000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x5c800000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x92960000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xb152e98e
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x00000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xaac00000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x9ffc2000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x5a040000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xf0e86800
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xec000000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x5b002c10
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x84a10000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x6c12830d
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0x00b00000
    ctz    a3, a1
    SBST_SIG a3
    li     a1, 0xaea600d8
    ctz    a3, a1
    SBST_SIG a3

    /* min: 4 patterns */
    li     a1, 0x43b6edc3
    li     a2, 0x0aa0d630
    min    a3, a1, a2
    SBST_SIG a3
    li     a1, 0x0d0c2a35
    li     a2, 0xf977d091
    min    a3, a1, a2
    SBST_SIG a3
    li     a1, 0xac26f214
    li     a2, 0xe4d31413
    min    a3, a1, a2
    SBST_SIG a3
    li     a1, 0x5924e9e5
    li     a2, 0xd37c054a
    min    a3, a1, a2
    SBST_SIG a3

    /* minu: 1 patterns */
    li     a1, 0x00000000
    li     a2, 0x37a64ccd
    minu   a3, a1, a2
    SBST_SIG a3

    /* max: 1 patterns */
    li     a1, 0x935fc8f1
    li     a2, 0x44c13d2c
    max    a3, a1, a2
    SBST_SIG a3

    /* maxu: 2 patterns */
    li     a1, 0xd1c13d75
    li     a2, 0xb83bf4ed
    maxu   a3, a1, a2
    SBST_SIG a3
    li     a1, 0xa23ad7ca
    li     a2, 0x4add6e3e
    maxu   a3, a1, a2
    SBST_SIG a3

    /* orc.b: 18 patterns */
    li     a1, 0x00e10294
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x04601a08
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x10b00d04
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x930100a2
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x02087d16
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x20043e8b
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x00002000
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x6f910820
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0xcd02fe01
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x0c5c1010
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x409540d6
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x3f404f5d
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x21209880
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x16fa8040
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0xe180e002
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x08103812
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x013d0163
    orc.b  a3, a1
    SBST_SIG a3
    li     a1, 0x807a044e
    orc.b  a3, a1
    SBST_SIG a3

    /* rev8: 3 patterns */
    li     a1, 0x46764740
    rev8   a3, a1
    SBST_SIG a3
    li     a1, 0xbe8c992f
    rev8   a3, a1
    SBST_SIG a3
    li     a1, 0x39d9e299
    rev8   a3, a1
    SBST_SIG a3

    /* sext.b: 3 patterns */
    li     a1, 0x2db74dfc
    sext.b a3, a1
    SBST_SIG a3
    li     a1, 0xa3ddff23
    sext.b a3, a1
    SBST_SIG a3
    li     a1, 0x00000000
    sext.b a3, a1
    SBST_SIG a3

    /* sext.h: 3 patterns */
    li     a1, 0x855b85de
    sext.h a3, a1
    SBST_SIG a3
    li     a1, 0xbc727be3
    sext.h a3, a1
    SBST_SIG a3
    li     a1, 0x8b00c000
    sext.h a3, a1
    SBST_SIG a3

    /* zext.h: 3 patterns */
    li     a1, 0x31f415f0
    zext.h a3, a1
    SBST_SIG a3
    li     a1, 0x045deaff
    zext.h a3, a1
    SBST_SIG a3
    li     a1, 0x00000000
    zext.h a3, a1
    SBST_SIG a3
    ret
SBST_END
