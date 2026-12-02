.filenamespace bank1
//----------------------------------------------------------------------------
// Reset, fastload install, NMI
//----------------------------------------------------------------------------
// Cold start with the "FASTLOAD 20 X" message, RUN/STOP+RESTORE handling and the
// check for a cartridge at $8000 (CBM80) before the normal reset.
// ROM $80E9-$81E6


// reset with the fastload installed
cold_start:
        sei                             // 80E9
        ldx     #$FB                    // 80EA
        cld                             // 80EC
        txs                             // 80ED
        lda     #$27                    // 80EE
        sta     $01                     // 80F0
        lda     #$2F                    // 80F2
        sta     $00                     // 80F4
        jsr     k_ioinit                // 80F6
        jsr     init_vectors            // 80F9
        jsr     k_cint                  // 80FC
        jsr     b_initv                 // 80FF
        jsr     set_vectors             // 8102
        jsr     b_initcz                // 8105
        jsr     b_initmsg               // 8108
        jsr     print_inline            // 810B
        .byte   $0D,$05                 // 810E
        .text   "     FASTLOAD 20 X  (C) DATEL 1990"// 8110
        .byte   $0D,$00                 // 8132
        lda     #$E3                    // 8134
        pha                             // 8136
        lda     #$85                    // 8137
        sta     $0313                   // 8139
        cmp     $0335                   // 813C
        pha                             // 813F
l8140:
        lda     $C5                     // 8140
        cmp     #$40                    // 8142
        bne     l8140                   // 8144
        lda     #$00                    // 8146
        sta     $C6                     // 8148
        jmp     l9F12+$4000             // 814A
init_vectors:
        jsr     s81DB                   // 814D
        tya                             // 8150
l8151:
        sta.abs $0002,y                 // 8151
        iny                             // 8154
        bne     l8151                   // 8155
        ldy     #$55                    // 8157
l8159:
        sta     $0200,y                 // 8159
        iny                             // 815C
        cpy     #$A7                    // 815D
        bne     l8159                   // 815F
        lda     #$64                    // 8161
        sta     $0255                   // 8163
        lda     #$0A                    // 8166
        sta     $0257                   // 8168
        lda     #$3C                    // 816B
        sta     $B2                     // 816D
        lda     #$03                    // 816F
        sta     $B3                     // 8171
        ldy     #$A0                    // 8173
        sty     $0284                   // 8175
        lda     #$08                    // 8178
        sta     $0282                   // 817A
        sta     $BA                     // 817D
        lsr                             // 817F
        sta     $0288                   // 8180
        rts                             // 8183

// RUN/STOP+RESTORE
nmi_handler:
        jsr     s81BB                   // 8184
        jsr     k_udtim_kbd             // 8187
        jsr     k_stop                  // 818A
        beq     l8192                   // 818D
        jmp     k_nmi_rs232             // 818F
l8192:
        ldx     #$00                    // 8192
l8194:
        dex                             // 8194
        nop                             // 8195
        bne     l8194                   // 8196
        ldx     $0329                   // 8198
        jsr     s81DB                   // 819B
        cpx     #>(io2_stop+IO2)        // 819E
        bne     l81AA                   // 81A0
        lda     #<(io2_stop+IO2)        // 81A2
        sta     $0328                   // 81A4
        stx     $0329                   // 81A7
l81AA:
        jsr     set_vectors             // 81AA
        jsr     k_ioinit                // 81AD
        jsr     k_cint_vic              // 81B0
        lda     #$01                    // 81B3
        sta     $0286                   // 81B5
        jmp     ($A002)                 // 81B8
s81BB:
        lda     $0303                   // 81BB
        cmp     #>(e9F2F+IO2)           // 81BE
        bne     l81DA                   // 81C0
        ldx     $0302                   // 81C2
        cpx     #<(e9F2F-1+IO2)         // 81C5
        beq     l81DA                   // 81C7
        lda     #>(jt_ready-1)          // 81C9
        pha                             // 81CB
        lda     #<(jt_ready-1)          // 81CC
        pha                             // 81CE
        txa                             // 81CF
        sec                             // 81D0
        sbc     #$2D                    // 81D1
        tax                             // 81D3
        lda     io2_cfg_tab+IO2,x       // 81D4
        jmp     l9FE7+$4000             // 81D7
l81DA:
        rts                             // 81DA
s81DB:
        ldy     #$20                    // 81DB
l81DD:
        lda     $FD2F,y                 // 81DD
        sta     $0313,y                 // 81E0
        dey                             // 81E3
        bne     l81DD                   // 81E4
        rts                             // 81E6
