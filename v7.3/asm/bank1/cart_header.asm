.filenamespace bank1
//----------------------------------------------------------------------------
// Cartridge header
//----------------------------------------------------------------------------
// ROM $8000-$8008

cart_vectors:
        .word   jt_cold                 // 8000 cold start
        .word   jt_nmi                  // 8002 warm start (NMI)
        .byte   $C3,$C2,$CD,$38,$30     // 8004 "CBM80"
