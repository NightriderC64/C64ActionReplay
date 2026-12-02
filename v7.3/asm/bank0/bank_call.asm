.filenamespace bank0
//----------------------------------------------------------------------------
// Bank call trampoline
//----------------------------------------------------------------------------
// JSR bank_call+n / .word target: call target in bank n (0..3), 4/5 = other $DE00 configs.
// ROM $8EA0-$8EFF

bank_call:
        nop                             // 8EA0
        nop                             // 8EA1
        nop                             // 8EA2
        nop                             // 8EA3
        nop                             // 8EA4
        nop                             // 8EA5
        cld                             // 8EA6
        sta     $A5                     // 8EA7
        stx     $A6                     // 8EA9
        sty     $A7                     // 8EAB
        php                             // 8EAD
        jmp     l8EBB                   // 8EAE
e8EB1:
        ldx     #$00                    // 8EB1
        sta     AR_CTRL                 // 8EB3
l8EB6:
        dex                             // 8EB6
        bne     l8EB6                   // 8EB7
        tax                             // 8EB9
        rts                             // 8EBA
l8EBB:
        pla                             // 8EBB
        sta     $A8                     // 8EBC
        pla                             // 8EBE
        sta     $A9                     // 8EBF
        clc                             // 8EC1
        adc     #$02                    // 8EC2
        tax                             // 8EC4
        pla                             // 8EC5
        sta     $AA                     // 8EC6
        adc     #$00                    // 8EC8
        pha                             // 8ECA
        txa                             // 8ECB
        pha                             // 8ECC
        lda     $A9                     // 8ECD
        bne     l8ED3                   // 8ECF
        dec     $AA                     // 8ED1
l8ED3:
        dec     $A9                     // 8ED3
        ldy     #$00                    // 8ED5
        lda     ($A9),y                 // 8ED7
        sec                             // 8ED9
        sbc     #$A0                    // 8EDA
        tax                             // 8EDC
        lda     $DFED                   // 8EDD
        pha                             // 8EE0
        lda     #$DF                    // 8EE1
        pha                             // 8EE3
        lda     #$E2                    // 8EE4
        pha                             // 8EE6
        ldy     #$03                    // 8EE7
        lda     ($A9),y                 // 8EE9
        pha                             // 8EEB
        dey                             // 8EEC
        lda     ($A9),y                 // 8EED
        pha                             // 8EEF
        lda     $A8                     // 8EF0
        pha                             // 8EF2
        lda     $A5                     // 8EF3
        pha                             // 8EF5
        lda     $DFEE,x                 // 8EF6
        ldx     $A6                     // 8EF9
        ldy     $A7                     // 8EFB
        jmp     l9FDE+$4000             // 8EFD
