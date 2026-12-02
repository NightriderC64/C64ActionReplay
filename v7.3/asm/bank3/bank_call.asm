.filenamespace bank3
//----------------------------------------------------------------------------
// Bank call trampoline
//----------------------------------------------------------------------------
// JSR bank_call+n / .word target: call target in bank n (0..3), 5 = kernal.
// ROM $8856-$88A9

// JSR bank_call+n: the trampoline takes n from the low byte of the JSR operand
        .errorif (bank_call & $FF) > $FA, "bank_call+5 must not cross a page"
bank_call:
        nop                             // 8856
        nop                             // 8857
        nop                             // 8858
        nop                             // 8859
        nop                             // 885A
        nop                             // 885B
        sei                             // 885C
        cld                             // 885D
        sta     $A5                     // 885E
        stx     $A6                     // 8860
        sty     $A7                     // 8862
        php                             // 8864
        pla                             // 8865
        sta     $A8                     // 8866
        pla                             // 8868
        sta     $9E                     // 8869
        clc                             // 886B
        adc     #$02                    // 886C
        tax                             // 886E
        pla                             // 886F
        sta     $9F                     // 8870
        adc     #$00                    // 8872
        pha                             // 8874
        txa                             // 8875
        pha                             // 8876
        lda     $9E                     // 8877
        bne     l887D                   // 8879
        dec     $9F                     // 887B
l887D:
        dec     $9E                     // 887D
        ldy     #$00                    // 887F
        lda     ($9E),y                 // 8881
        sec                             // 8883
        sbc     #<bank_call             // 8884 JSR operand low byte - bank_call = bank
        tax                             // 8886
        lda     io2_cfg_self+IO2        // 8887
        pha                             // 888A
        lda     #>(e9FE3+IO2-1)         // 888B return through the I/O-2 page
        pha                             // 888D
        lda     #<(e9FE3+IO2-1)         // 888E
        pha                             // 8890
        ldy     #$03                    // 8891
        lda     ($9E),y                 // 8893
        pha                             // 8895
        dey                             // 8896
        lda     ($9E),y                 // 8897
        pha                             // 8899
        lda     $A8                     // 889A
        pha                             // 889C
        lda     $A5                     // 889D
        pha                             // 889F
        lda     io2_cfg_tab+IO2,x       // 88A0
        ldx     $A6                     // 88A3
        ldy     $A7                     // 88A5
        jmp     l9FDE+$4000             // 88A7
