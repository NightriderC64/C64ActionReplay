.filenamespace bank1
//----------------------------------------------------------------------------
// I/O-2 area ($DF00-$DFFF when mapped)
//----------------------------------------------------------------------------
// Bank switching code that runs from I/O-2, fastload vectors ($DF82 LOAD, $DF89 SAVE)
// and the $DE00 value table.
// ROM $9F00-$9FFF

        pin($9F00)
io2_bank_back:
        sei                             // 9F00
        php                             // 9F01
        pha                             // 9F02
        lda     $01                     // 9F03
        ora     #$03                    // 9F05
        sta     $01                     // 9F07
        lda     io2_cfg_self+IO2        // 9F09
        jsr     s9FCF+$4000             // 9F0C
        pla                             // 9F0F
        plp                             // 9F10
        rts                             // 9F11
l9F12:
        nop                             // 9F12
        php                             // 9F13
        pha                             // 9F14
        lda     io2_cfg_tab+5+IO2       // 9F15
        jsr     s9FCF+$4000             // 9F18
        pla                             // 9F1B
        plp                             // 9F1C
        cli                             // 9F1D
        rts                             // 9F1E
e9F1F:
        nop                             // 9F1F
        jsr     io2_bank_back+$4000     // 9F20
.label io2_brk = * + 2                   // BRK vector target: $DF in the operand, then JSR bank_call+1
        lda     io2_cfg_self+IO2        // 9F23
        ldx     #$00                    // 9F26
        jsr     bank_call+1             // 9F28
        .word   e8CB3                   // 9F2B
        nop                             // 9F2D
        nop                             // 9F2E
e9F2F:
        nop                             // 9F2F
        jsr     io2_bank_back+$4000     // 9F30
        jmp     jt_ready                // 9F33
io2_stop:
        txa                             // 9F36 STOP vector target
e9F37:
        pha                             // 9F37
        tsx                             // 9F38
        lda     $0105,x                 // 9F39
        cmp     #$F8                    // 9F3C
        bne     l9F47                   // 9F3E
        lda     $0104,x                 // 9F40
        cmp     #$C9                    // 9F43
        beq     l9F4C                   // 9F45
l9F47:
        pla                             // 9F47
        tax                             // 9F48
        jmp     k_stop                  // 9F49
l9F4C:
        pla                             // 9F4C
        lda     $01                     // 9F4D
        ora     #$20                    // 9F4F
        pha                             // 9F51
        jsr     io2_bank_back+$4000     // 9F52
        jsr     tape_save_main          // 9F55
        sta     $BD                     // 9F58
        pla                             // 9F5A
        sta     $01                     // 9F5B
        lda     $BD                     // 9F5D
        jmp     l9F12+$4000             // 9F5F
l9F62:
        pla                             // 9F62
        sta     $01                     // 9F63
        lda     $9E                     // 9F65
        jmp     l9F12+$4000             // 9F67
s9F6A:
        dec     $01                     // 9F6A
        lda     ($BB),y                 // 9F6C
        inc     $01                     // 9F6E
        rts                             // 9F70
l9F71:
        jsr     l9F12+$4000             // 9F71
        lda     $95                     // 9F74
        sta     $01                     // 9F76
        lda     $93                     // 9F78
        bcc     l9F7F                   // 9F7A
io2_load_off:
        jmp     $F4A5                   // 9F7C
l9F7F:
io2_save_off:
        jmp     k_save                  // 9F7F
// LOAD vector target ($0330 = io2_load+IO2), SAVE vector target ($0332 = io2_save+IO2)
io2_load:
        .byte   $EA,$EA,$EA             // 9F82
e9F85:
        nop                             // 9F85
        sec                             // 9F86
        bcs     l9F8E                   // 9F87
io2_save:
        nop                             // 9F89
        nop                             // 9F8A
        nop                             // 9F8B
        nop                             // 9F8C
        clc                             // 9F8D
l9F8E:
        sta     $93                     // 9F8E
        lda     $01                     // 9F90
        sta     $95                     // 9F92
        jsr     io2_bank_back+$4000     // 9F94
        jmp     e8A45                   // 9F97
        .fill   8, $00                  // 9F9A
e9FA2:
        jsr     s9FBF+$4000             // 9FA2
l9FA5:
        jsr     $0120                   // 9FA5
        jsr     io2_bank_back+$4000     // 9FA8
        jmp     l906B                   // 9FAB
e9FAE:
        jsr     s9FBF+$4000             // 9FAE
        bit     ROML_DUMMY              // 9FB1
        bit     ROML_DUMMY              // 9FB4
        bit     ROML_DUMMY              // 9FB7
        sta     AR_CTRL                 // 9FBA
        pla                             // 9FBD
        rts                             // 9FBE
s9FBF:
        pha                             // 9FBF
        sei                             // 9FC0
        lda     #$08                    // 9FC1
        pha                             // 9FC3
        lda     #$20                    // 9FC4
        sta     AR_CTRL                 // 9FC6
        bit     ROML_DUMMY              // 9FC9
        bit     ROML_DUMMY              // 9FCC
s9FCF:
        pha                             // 9FCF
        lda     io2_cfg_tab+4+IO2       // 9FD0
        sta     AR_CTRL                 // 9FD3
        pla                             // 9FD6
        sta     cram_cfg+IO2            // 9FD7
        sta     AR_CTRL                 // 9FDA
        rts                             // 9FDD
l9FDE:
        jsr     s9FCF+$4000             // 9FDE
        pla                             // 9FE1
        rti                             // 9FE2
e9FE3:
        nop                             // 9FE3
        sta     $9E                     // 9FE4
        pla                             // 9FE6
l9FE7:
        jsr     s9FCF+$4000             // 9FE7
        lda     $9E                     // 9FEA
        rts                             // 9FEC
// $DE00 values: this bank, then the bank_call table (banks 0-3, 4 = RAM, 5 = cartridge off)
        pin($9FED)
io2_cfg_self:
        .byte   $08                     // 9FED
io2_cfg_tab:
        .byte   $00,$08,$10,$18,$20,$0A,$23// 9FEE
        .byte   $06                     // 9FF5
io2_dollar:
        .text   "$"                     // 9FF6 file name for the directory
        .byte   $00,$00,$00,$00,$00,$00 // 9FF7
        .byte   $00,$00,$00             // 9FFD
        pin($A000)
