.filenamespace bank0
//----------------------------------------------------------------------------
// I/O-2 area ($DF00-$DFFF when mapped)
//----------------------------------------------------------------------------
// "ACTREP40" signature, RAM copy loop with patched operands, bank switching.
// ROM $9F00-$9FFF


// ACTREP40
        pin($9F00)
io2_signature:
        .text   "ACTREP40"              // 9F00
        .byte   $00                     // 9F08
        .fill   60, $00                 // 9F09
io2_copy_read:
        sec                             // 9F45
l9F46:
.label io2_copy_write = * + 1
        bit     $18                     // 9F46
        jsr     s9F89                   // 9F48
        sta     io2_copy_loop+2         // 9F4B
        sta     l9F64+2                 // 9F4E
        sty     e9F5F+4                 // 9F51
        sty     l9F68+2                 // 9F54
        stx     l9FA8+2                 // 9F57
        ldy     #$00                    // 9F5A

// opcode patched at run time (LDA abs,Y)
io2_copy_loop:
        .byte   $BF,$00,$00             // 9F5C
e9F5F:
        bcc     l9F68                   // 9F5F
        lda.abs $0000,y                 // 9F61
l9F64:
        sta.abs $0000,y                 // 9F64
        txa                             // 9F67
l9F68:
        sta.abs $0000,y                 // 9F68
        iny                             // 9F6B
        bne     io2_copy_loop           // 9F6C
        dec     l9FA8+2                 // 9F6E
        beq     l9FB7                   // 9F71
        lda     #$20                    // 9F73
        sta     AR_CTRL                 // 9F75
        jsr     s9F89                   // 9F78
        inc     io2_copy_loop+2         // 9F7B
        inc     l9F64+2                 // 9F7E
        inc     e9F5F+4                 // 9F81
        inc     l9F68+2                 // 9F84
        bne     io2_copy_loop           // 9F87
s9F89:
        php                             // 9F89
        pha                             // 9F8A
        lda     #$FB                    // 9F8B
l9F8D:
        cmp     VIC_RASTER              // 9F8D
        bne     l9F8D                   // 9F90
        pla                             // 9F92
        plp                             // 9F93
s9F94:
        jsr     s9FBF                   // 9F94
s9F97:
        pha                             // 9F97
        lda     #$23                    // 9F98
        sta     AR_CTRL                 // 9F9A
        pla                             // 9F9D
        stx     l9FB4+2                 // 9F9E
        rts                             // 9FA1
e9FA2:
        jsr     s9FBF                   // 9FA2
        stx     l9FA8+2+IO2             // 9FA5
l9FA8:
        lda.abs $0000,y                 // 9FA8
        jmp     l9FB7                   // 9FAB
l9FAE:
        jsr     s9FBF                   // 9FAE
        jsr     s9F97                   // 9FB1
l9FB4:
        sta.abs $0000,y                 // 9FB4
l9FB7:
        pha                             // 9FB7
        lda     #$00                    // 9FB8
        sta     AR_CTRL                 // 9FBA
        pla                             // 9FBD
        rts                             // 9FBE
s9FBF:
        pha                             // 9FBF
        sei                             // 9FC0
        lda     #$00                    // 9FC1
        pha                             // 9FC3
        lda     #$20                    // 9FC4
        sta     AR_CTRL                 // 9FC6
        pla                             // 9FC9
        sta     l9FB7+2+IO2             // 9FCA
        pla                             // 9FCD
        rts                             // 9FCE
e9FCF:
        pha                             // 9FCF
        lda     io2_cfg_tab+4+IO2       // 9FD0
        sta     AR_CTRL                 // 9FD3
        pla                             // 9FD6
        sta     cram_cfg+IO2            // 9FD7
        sta     AR_CTRL                 // 9FDA
        rts                             // 9FDD
l9FDE:
        sta     AR_CTRL                 // 9FDE
        pla                             // 9FE1
        rti                             // 9FE2
e9FE3:
        nop                             // 9FE3
        sta     $9E                     // 9FE4
        pla                             // 9FE6
        jsr     e9FCF+$4000             // 9FE7
        lda     $9E                     // 9FEA
        rts                             // 9FEC
// $DE00 values: this bank, then the bank_call table (banks 0-3, 4 = RAM, 5 = cartridge off)
        pin($9FED)
io2_cfg_self:
        .byte   $00                     // 9FED
io2_cfg_tab:
        .byte   $00,$08,$10,$18,$20,$02,$23// 9FEE
        .byte   $06,$43,$EA             // 9FF5
// CPU vectors while the ROM is seen at $E000-$FFFF (ultimax, freeze)
        pin($9FF8)
        .word   freeze_nmi+ULTIMAX      // 9FF8
        .word   freeze_nmi+ULTIMAX      // 9FFA NMI
        .word   freeze_nmi+ULTIMAX      // 9FFC RESET
        .word   freeze_irq+ULTIMAX      // 9FFE IRQ
        pin($A000)
