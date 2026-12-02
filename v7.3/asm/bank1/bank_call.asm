.filenamespace bank1
//----------------------------------------------------------------------------
// Bank call trampoline
//----------------------------------------------------------------------------
// JSR bank_call+n / .word target: call target in bank n (0..3), 4/5 = other $DE00 configs.
// ROM $8C5D-$8CAF

// JSR bank_call+n: the trampoline takes n from the low byte of the JSR operand
        .errorif (bank_call & $FF) > $FA, "bank_call+5 must not cross a page"
bank_call:
        nop                             // 8C5D
        nop                             // 8C5E
        nop                             // 8C5F
        nop                             // 8C60
        nop                             // 8C61
        nop                             // 8C62
        cld                             // 8C63
        sta     $A5                     // 8C64
        stx     $A6                     // 8C66
        sty     $A7                     // 8C68
        php                             // 8C6A
        pla                             // 8C6B
        sta     $A8                     // 8C6C
        pla                             // 8C6E
        sta     $9E                     // 8C6F
        clc                             // 8C71
        adc     #$02                    // 8C72
        tax                             // 8C74
        pla                             // 8C75
        sta     $9F                     // 8C76
        adc     #$00                    // 8C78
        pha                             // 8C7A
        txa                             // 8C7B
        pha                             // 8C7C
        lda     $9E                     // 8C7D
        bne     l8C83                   // 8C7F
        dec     $9F                     // 8C81
l8C83:
        dec     $9E                     // 8C83
        ldy     #$00                    // 8C85
        lda     ($9E),y                 // 8C87
        sec                             // 8C89
        sbc     #<bank_call             // 8C8A JSR operand low byte - bank_call = bank
        tax                             // 8C8C
        lda     io2_cfg_self+IO2        // 8C8D
        pha                             // 8C90
        lda     #>(e9FE3+IO2-1)         // 8C91 return through the I/O-2 page
        pha                             // 8C93
        lda     #<(e9FE3+IO2-1)         // 8C94
        pha                             // 8C96
        ldy     #$03                    // 8C97
        lda     ($9E),y                 // 8C99
        pha                             // 8C9B
        dey                             // 8C9C
        lda     ($9E),y                 // 8C9D
        pha                             // 8C9F
        lda     $A8                     // 8CA0
        pha                             // 8CA2
        lda     $A5                     // 8CA3
        pha                             // 8CA5
        lda     io2_cfg_tab+IO2,x       // 8CA6
        ldx     $A6                     // 8CA9
        ldy     $A7                     // 8CAB
        jmp     l9FDE+$4000             // 8CAD
