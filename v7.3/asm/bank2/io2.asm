.filenamespace bank2
//----------------------------------------------------------------------------
// Code visible at $DF80-$DFFF (I/O-2 window)
//----------------------------------------------------------------------------
// Helpers that switch $01 or the cartridge bank and are called as $DFxx from any bank.
// ROM $9F80-$9FFF


// LDA ($BB),Y with the kernal mapped in
        pin($9F80)
io2_name_byte:
        dec     $01                     // 9F80
        lda     ($BB),y                 // 9F82
        inc     $01                     // 9F84
        rts                             // 9F86
io2_open:
        jsr     io2_openser+$4000       // 9F87
        inc     $01                     // 9F8A
        rts                             // 9F8C
io2_openser:
        dec     $01                     // 9F8D
        jsr     k_openser               // 9F8F
        rts                             // 9F92
        .fill   15, $00                 // 9F93
io2_bank_saving:
        jsr     io2_bank_switch         // 9FA2
io2_msg_saving:
        dec     $01                     // 9FA5
        jsr     k_msg_saving            // 9FA7
        inc     $01                     // 9FAA
        rts                             // 9FAC
        .byte   $EA                     // 9FAD
io2_bank_search:
        jsr     io2_bank_switch         // 9FAE
io2_msg_searching:
        dec     $01                     // 9FB1
        jsr     k_msg_searching         // 9FB3
        inc     $01                     // 9FB6
        rts                             // 9FB8
        nop                             // 9FB9
        bit     ROML_DUMMY              // 9FBA
        pla                             // 9FBD
        rts                             // 9FBE

// switch cartridge banks through the $DE00 register
io2_bank_switch:
        pha                             // 9FBF
        lda     #$10                    // 9FC0
        sei                             // 9FC2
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
l9FE3:
        nop                             // 9FE3
        sta     $9E                     // 9FE4
        pla                             // 9FE6
        jsr     s9FCF+$4000             // 9FE7
        lda     $9E                     // 9FEA
        rts                             // 9FEC
// $DE00 values: this bank, then the bank_call table (banks 0-3, 4 = RAM, 5 = cartridge off)
        pin($9FED)
io2_cfg_self:
        .byte   $10                     // 9FED
io2_cfg_tab:
        .byte   $00,$08,$10,$18,$20,$12,$EA// 9FEE
        .byte   $EA,$EA,$EA             // 9FF5
io2_loader_name:
        .text   "LOADER"                // 9FF8
        .byte   $00,$00                 // 9FFE
        pin($A000)
