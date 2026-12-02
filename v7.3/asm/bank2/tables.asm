.filenamespace bank2
//----------------------------------------------------------------------------
// Drive code upload descriptor tables
//----------------------------------------------------------------------------
// ROM $9E96-$9F7F


// 7 bytes: source, M-W address, M-E address, number of 34 byte blocks
d_boot_desc:
        .byte   $2F,$8A,$50,$01,$50,$01,$02,$8A// 9E96
        .byte   $99,$00,$05,$00,$05,$09,$50,$9A// 9E9E
        .byte   $C6,$05,$41,$06,$0C,$94,$92,$00// 9EA6
        .byte   $03,$00,$03,$05,$50,$9A,$C6,$05// 9EAE
        .byte   $1E,$06,$0C,$8A,$99,$00,$05,$46// 9EB6
        .byte   $05,$09                 // 9EBE

// 5 bytes: source, pages, exec address
d_stage_desc:
        .byte   $C1,$94,$02,$31,$03,$41,$8E,$02// 9EC0
        .byte   $4F,$04,$C4,$9B,$02,$38,$04,$15// 9EC8
        .byte   $91,$02,$00,$04,$C4,$9B,$02,$69// 9ED0
        .byte   $04,$15,$91,$02,$5A,$05,$B5,$96// 9ED8
        .byte   $01,$13,$04,$00,$00     // 9EE0
        .fill   155, $00                // 9EE5
