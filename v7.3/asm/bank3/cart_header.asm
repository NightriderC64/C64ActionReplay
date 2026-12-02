.filenamespace bank3
//----------------------------------------------------------------------------
// Cartridge header
//----------------------------------------------------------------------------
// CBM80 signature with cold/warm start vectors.
// ROM $8000-$8008


// CBM80 cartridge header
cart_vectors:
        .word   jt_exit_fastload        // 8000 cold start
        .word   jt_nmi                  // 8002 warm start (NMI)
        .byte   $C3,$C2,$CD,$38,$30     // 8004 "CBM80"
