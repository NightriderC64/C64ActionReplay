.filenamespace bank3
//----------------------------------------------------------------------------
// Tape slideshow
//----------------------------------------------------------------------------
// Loads Koala-like pictures from tape and shows them.
// ROM $826E-$8336

slideshow:
        jsr     k_clrscr                // 826E
        jsr     print_inline            // 8271
        .text   "TAPE SLIDESHOW"        // 8274
        .byte   $0D,$0D                 // 8282
        .text   "SPACE/FIRE FOR NEXT PICTURE"// 8284
        .byte   $0D,$0D                 // 829F
        .text   "INSERT PICTURE TAPE AND PRESS PLA"// 82A1
        .byte   $D9                     // 82C2
l82C3:
        lda     #$00                    // 82C3
        sta     $B7                     // 82C5
        tax                             // 82C7
        ldy     #$40                    // 82C8
        jsr     jt_tape_load            // 82CA
        lda     #$FF                    // 82CD
        ldx     #$00                    // 82CF
        ldy     #$60                    // 82D1
        jsr     jt_tape_load            // 82D3
        lda     #$40                    // 82D6
        ldy     #$20                    // 82D8
        ldx     #$20                    // 82DA
        jsr     copy_pages              // 82DC
        lda     #$60                    // 82DF
        ldy     #$04                    // 82E1
        ldx     #$04                    // 82E3
        jsr     copy_pages              // 82E5
        lda     #$64                    // 82E8
        ldy     #$D8                    // 82EA
        ldx     #$04                    // 82EC
        jsr     copy_pages              // 82EE
        lda     $5F7F                   // 82F1
        sta     VIC_BORDER              // 82F4
        lda     $5F80                   // 82F7
        sta     VIC_BG0                 // 82FA
        lda     #$D8                    // 82FD
        sta     VIC_CR2                 // 82FF
        lda     #$1D                    // 8302
        sta     VIC_MEMPTR              // 8304
        lda     #$3B                    // 8307
        sta     VIC_CR1                 // 8309
        cli                             // 830C
        lda     #$7F                    // 830D
        sta     CIA1_PRA                // 830F
l8312:
        lda     CIA1_PRA                // 8312
        and     CIA1_PRB                // 8315
        and     #$10                    // 8318
        bne     l8312                   // 831A
        beq     l82C3                   // 831C

// copy X pages from A*256 to Y*256
copy_pages:
        sta     $23                     // 831E
        sty     $25                     // 8320
        ldy     #$00                    // 8322
        sty     $22                     // 8324
        sty     $24                     // 8326
l8328:
        lda     ($22),y                 // 8328
        sta     ($24),y                 // 832A
        iny                             // 832C
        bne     l8328                   // 832D
        inc     $23                     // 832F
        inc     $25                     // 8331
        dex                             // 8333
        bne     l8328                   // 8334
        rts                             // 8336
