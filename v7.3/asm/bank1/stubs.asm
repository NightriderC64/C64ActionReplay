.filenamespace bank1
//----------------------------------------------------------------------------
// Spare space and bank call stubs
//----------------------------------------------------------------------------
// ROM $802E-$80E8

        .fill   130, $00                // 802E
e80B0:
        jmp     l80D1                   // 80B0
        .byte   $00,$00,$00,$00,$00,$00,$00,$00// 80B3
        .byte   $00,$00,$00,$00,$00,$00,$00,$00// 80BB
        .byte   $00,$00,$00,$00,$00     // 80C3
        jmp     e80D7                   // 80C8
        jmp     e80DD                   // 80CB
        jmp     e80E3                   // 80CE
l80D1:
        jsr     bank_call+2             // 80D1
        .word   bank2.jt_save           // 80D4 -> bank 2: jt_save
        rts                             // 80D6
e80D7:
        jsr     bank_call+3             // 80D7
        .word   bank3.jt_save_c1        // 80DA -> bank 3: jt_save_c1
        rts                             // 80DC
e80DD:
        jsr     bank_call+3             // 80DD
        .word   bank3.jt_save_std       // 80E0 -> bank 3: jt_save_std
        rts                             // 80E2
e80E3:
        jsr     bank_call+2             // 80E3
        .word   bank2.jt_save2          // 80E6 -> bank 2: jt_save2
        rts                             // 80E8
