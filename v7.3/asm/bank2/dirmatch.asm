.filenamespace bank2
//----------------------------------------------------------------------------
// Directory entry matching (runs at $013F)
//----------------------------------------------------------------------------
// Compares the file name with the directory sector in $0200, with * and ? wildcards.
// ROM $885A-$88C3

dirmatch_code:
// ---- code copied to $013F before use (105 bytes) ----
rom_885A:
        .pseudopc $013F {
        ldx     #$20                    // 013F
        stx     AR_CTRL                 // 0141
r13f_0144:
        clc                             // 0144
        adc     $0E                     // 0145
        sta     $10                     // 0147
        lda     #$02                    // 0149
        sta     $0F                     // 014B
r13f_014D:
        ldy     #$03                    // 014D
r13f_014F:
        lda.abs $00FD,y                 // 014F
        cmp     #$A0                    // 0152
        bne     r13f_015A               // 0154
        cmp     ($0F),y                 // 0156
        beq     r13f_0171               // 0158
r13f_015A:
        cmp     ($0F),y                 // 015A
        beq     r13f_016C               // 015C
        cmp     #$2A                    // 015E
        beq     r13f_0171               // 0160
        cmp     #$3F                    // 0162
        bne     r13f_018F               // 0164
        lda     ($0F),y                 // 0166
        cmp     #$A0                    // 0168
        beq     r13f_018F               // 016A
r13f_016C:
        iny                             // 016C
        cpy     #$13                    // 016D
        bne     r13f_014F               // 016F
r13f_0171:
        ldy     #$1D                    // 0171
r13f_0173:
        lda     ($0F),y                 // 0173
        sta.abs $0020,y                 // 0175
        dey                             // 0178
        bpl     r13f_0173               // 0179
        tay                             // 017B
        bpl     r13f_018F               // 017C
        and     #$0F                    // 017E
        beq     r13f_018F               // 0180
        cmp     #$0A                    // 0182
        beq     r13f_01A2               // 0184
        cmp     #$02                    // 0186
        beq     r13f_01A2               // 0188
        eor     $B8                     // 018A
        lsr                             // 018C
        bcc     r13f_01A2               // 018D
r13f_018F:
        lda     $0F                     // 018F
        clc                             // 0191
        adc     #$20                    // 0192
        sta     $0F                     // 0194
        bcc     r13f_014D               // 0196
        dec     $0F                     // 0198
        ldy     #$00                    // 019A
        lda     ($0F),y                 // 019C
        bpl     r13f_0144               // 019E
        sec                             // 01A0
.label r13f_01A2 = * + 1
        bit     $18                     // 01A1
        ldy     #$10                    // 01A3
        sty     AR_CTRL                 // 01A5
        }
l88C3:
        rts                             // 88C3
