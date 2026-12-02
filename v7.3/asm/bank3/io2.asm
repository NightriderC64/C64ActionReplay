.filenamespace bank3
//----------------------------------------------------------------------------
// I/O-2 area ($DFC3-$DFFF when mapped)
//----------------------------------------------------------------------------
// Code that must run from I/O-2 while switching banks, and the bank register table.
// ROM $9FC3-$9FFF

        pin($9FC3)
s9FC3:
        dec     $01                     // 9FC3
        jsr     s9FCB+$4000             // 9FC5
        inc     $01                     // 9FC8
        rts                             // 9FCA
s9FCB:
        jsr     k_openser               // 9FCB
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
        jsr     e9FCF+$4000             // 9FDE
        pla                             // 9FE1
        rti                             // 9FE2
e9FE3:
        nop                             // 9FE3
        sta     $9E                     // 9FE4
        pla                             // 9FE6
        jsr     e9FCF+IO2               // 9FE7
        lda     $9E                     // 9FEA
        rts                             // 9FEC
// $DE00 values: this bank, then the bank_call table (banks 0-3, 4 = RAM, 5 = cartridge off)
        pin($9FED)
io2_cfg_self:
        .byte   $18                     // 9FED
io2_cfg_tab:
        .byte   $00,$08,$10,$18,$20,$1A // 9FEE
        .byte   $EA,$EA,$EA,$EA         // 9FF4
        .text   "LOADER"                // 9FF8
        .byte   $00,$00                 // 9FFE
        pin($A000)
