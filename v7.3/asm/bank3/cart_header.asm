.filenamespace bank3
//----------------------------------------------------------------------------
// Cartridge header
//----------------------------------------------------------------------------
// CBM80 signature with cold/warm start vectors.
// ROM $8000-$8008


// CBM80 cartridge header
cart_vectors:
        ora     #$80                    // 8000
        .byte   $0C,$80,$C3,$C2,$CD,$38,$30// 8002
