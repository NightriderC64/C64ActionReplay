.filenamespace bank3
//----------------------------------------------------------------------------
// Kernal vectors and system RAM init
//----------------------------------------------------------------------------
// ROM $80E7-$8119


// kernal RAM vectors, clear zero page and $0259-$02A6, buffers
ram_init:
        ldy     #$20                    // 80E7
l80E9:
        lda     $FD2F,y                 // 80E9
        sta     $0313,y                 // 80EC
        dey                             // 80EF
        bne     l80E9                   // 80F0
        tya                             // 80F2
l80F3:
        sta.abs $0002,y                 // 80F3
        iny                             // 80F6
        bne     l80F3                   // 80F7
        ldy     #$59                    // 80F9
l80FB:
        sta     $0200,y                 // 80FB
        iny                             // 80FE
        cpy     #$A7                    // 80FF
        bne     l80FB                   // 8101
        lda     #$3C                    // 8103
        sta     $B2                     // 8105
        lda     #$03                    // 8107
        sta     $B3                     // 8109
        lda     #$A0                    // 810B
        sta     $0284                   // 810D
        lda     #$08                    // 8110
        sta     $0282                   // 8112
        lsr                             // 8115
        sta     $0288                   // 8116
        rts                             // 8119
