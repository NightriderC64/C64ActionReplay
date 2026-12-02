.filenamespace bank1
//----------------------------------------------------------------------------
// Monitor: inline print, command table, memory access code
//----------------------------------------------------------------------------
// ROM $9B63-$9CEC


// text after the JSR, ends at 0
print_inline:
        pla                             // 9B63
        sta     $22                     // 9B64
        pla                             // 9B66
        sta     $23                     // 9B67
        sty     $24                     // 9B69
        ldy     #$00                    // 9B6B
l9B6D:
        inc     $22                     // 9B6D
        bne     l9B73                   // 9B6F
        inc     $23                     // 9B71
l9B73:
        lda     ($22),y                 // 9B73
        beq     l9B7C                   // 9B75
        jsr     CHROUT                  // 9B77
        bcc     l9B6D                   // 9B7A
l9B7C:
        ldy     $24                     // 9B7C
        lda     $23                     // 9B7E
        pha                             // 9B80
        lda     $22                     // 9B81
        pha                             // 9B83
        rts                             // 9B84

// *: RAM/ROM configuration
mon_star:
        lda     #$52                    // 9B85
        jsr     CHROUT                  // 9B87
        lda     $0160                   // 9B8A
        cmp     #$34                    // 9B8D
        beq     l9B97                   // 9B8F
        cmp     #$37                    // 9B91
        beq     l9B97                   // 9B93
        lda     #$37                    // 9B95
l9B97:
        eor     #$03                    // 9B97
        sta     $0160                   // 9B99
        ldy     #$41                    // 9B9C
        ldx     $0167                   // 9B9E
        and     #$03                    // 9BA1
        beq     l9BA9                   // 9BA3
        ldy     #$4F                    // 9BA5
        ldx     #$00                    // 9BA7
l9BA9:
        tya                             // 9BA9
        jsr     CHROUT                  // 9BAA
        lda     #$4D                    // 9BAD
        jsr     CHROUT                  // 9BAF
        lda     #$2E                    // 9BB2
        cpy     #$41                    // 9BB4
        beq     l9BBA                   // 9BB6
        ora     #$80                    // 9BB8
l9BBA:
        sta     $0165                   // 9BBA
        stx     $0163                   // 9BBD
        rts                             // 9BC0
mon_commands:
        .text   "XMRLFCHTGD:;PSVNA>I,B*$@-"// 9BC1
        .byte   $00                     // 9BDA

// RTS dispatch table (address - 1)
mon_handlers:
        .word   mon_x-1                 // 9BDB
        .word   mon_m-1                 // 9BDD
        .word   mon_r-1                 // 9BDF
        .word   mon_l-1                 // 9BE1
        .word   mon_f-1                 // 9BE3
        .word   mon_c-1                 // 9BE5
        .word   mon_h-1                 // 9BE7
        .word   mon_t-1                 // 9BE9
        .word   mon_g-1                 // 9BEB
        .word   mon_d-1                 // 9BED
        .word   mon_colon-1             // 9BEF
        .word   mon_semicolon-1         // 9BF1
        .word   mon_p-1                 // 9BF3
        .word   mon_s-1                 // 9BF5
        .word   mon_v-1                 // 9BF7
        .word   mon_n-1                 // 9BF9
        .word   mon_a-1                 // 9BFB
        .word   mon_a-1                 // 9BFD
        .word   mon_i-1                 // 9BFF
        .word   mon_comma-1             // 9C01
        .word   mon_b-1                 // 9C03
        .word   mon_star-1              // 9C05
        .word   jt_dir_print-1          // 9C07
        .word   mon_at-1                // 9C09
        .word   mon_minus-1             // 9C0B
mon_reg_header:
        .text   "  ADDR AR XR YR SP 01 NV-BDIZC"// 9C0D
        .byte   $00                     // 9C2B

// copied to $0100 by mem_code_install
mon_mem_code:
        sta     $0137                   // 9C2C
        stx     $0144                   // 9C2F
        ldx     #$AC                    // 9C32
        sei                             // 9C34
        tya                             // 9C35
        clc                             // 9C36
        adc     $00,x                   // 9C37
        sta     $0138                   // 9C39
        lda     $01,x                   // 9C3C
        adc     #$00                    // 9C3E
        cmp     $0163                   // 9C40
        bcs     l9C47                   // 9C43
        adc     #$80                    // 9C45
l9C47:
        sta     $0139                   // 9C47
        ldx     $0160                   // 9C4A
        lda     #$0B                    // 9C4D
        bcs     l9C5C                   // 9C4F
l9C51:
        lda     VIC_RASTER              // 9C51
        sbc     #$30                    // 9C54
        bcs     l9C51                   // 9C56
        ldx     #$37                    // 9C58
        lda     #$03                    // 9C5A
l9C5C:
        sta     AR_CTRL                 // 9C5C
        stx     $01                     // 9C5F
        lda     #$FF                    // 9C61
        sta     $FFFF                   // 9C63
        ldx     #$37                    // 9C66
        stx     $01                     // 9C68
        ldx     #$0A                    // 9C6A
        stx     AR_CTRL                 // 9C6C
        ldx     #$FF                    // 9C6F
        and     #$FF                    // 9C71
        rts                             // 9C73
l9C74:
        lda     $0164                   // 9C74
        cmp     $DFED                   // 9C77
        beq     l9CB5                   // 9C7A
        jsr     k_clrscr                // 9C7C
        ldx     #$90                    // 9C7F
        ldy     #$D0                    // 9C81
l9C83:
        lda     #$00                    // 9C83
        sta     $C1                     // 9C85
        sty     $C2                     // 9C87
        jsr     print_cr                // 9C89
l9C8C:
        ldy     #$2D                    // 9C8C
        jsr     s9270                   // 9C8E
        ldy     #$C2                    // 9C91
        jsr     s8E28                   // 9C93
        ldy     #$08                    // 9C96
l9C98:
        lda     $0800,x                 // 9C98
        jsr     s8E09                   // 9C9B
        inc     $C1                     // 9C9E
        inx                             // 9CA0
        dey                             // 9CA1
        bne     l9C98                   // 9CA2
        cpx     #$E0                    // 9CA4
        beq     l9CB5                   // 9CA6
        ldy     #$DC                    // 9CA8
        cpx     #$C0                    // 9CAA
        beq     l9C83                   // 9CAC
        iny                             // 9CAE
        cpx     #$D0                    // 9CAF
        beq     l9C83                   // 9CB1
        bne     l9C8C                   // 9CB3
l9CB5:
        jsr     print_cr                // 9CB5
        jmp     mon_r                   // 9CB8

// -: drive memory
mon_minus:
        jsr     s9218                   // 9CBB
        ldx     #$90                    // 9CBE
        lda     $C2                     // 9CC0
        cmp     #$D0                    // 9CC2
        beq     l9CD2                   // 9CC4
        ldx     #$C0                    // 9CC6
        cmp     #$DC                    // 9CC8
        beq     l9CD2                   // 9CCA
        ldx     #$D0                    // 9CCC
        cmp     #$DD                    // 9CCE
        bne     l9CEA                   // 9CD0
l9CD2:
        txa                             // 9CD2
        clc                             // 9CD3
        adc     $C1                     // 9CD4
        bcs     l9CEA                   // 9CD6
        cmp     #$D9                    // 9CD8
        bcs     l9CEA                   // 9CDA
        tay                             // 9CDC
        ldx     #$08                    // 9CDD
l9CDF:
        jsr     get_hex_byte            // 9CDF
        sta     $0800,y                 // 9CE2
        iny                             // 9CE5
        dex                             // 9CE6
        bne     l9CDF                   // 9CE7
        rts                             // 9CE9
l9CEA:
        jmp     mon_error               // 9CEA
