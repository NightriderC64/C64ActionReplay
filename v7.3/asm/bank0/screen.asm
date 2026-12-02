.filenamespace bank0
//----------------------------------------------------------------------------
// Screen save/restore helpers
//----------------------------------------------------------------------------
// ROM $9DE8-$9EFF

s9DE8:
        lda     #$15                    // 9DE8
        jsr     s9E18                   // 9DEA
l9DED:
        jsr     $02B3                   // 9DED
        sta     ($8E),y                 // 9DF0
        iny                             // 9DF2
        bne     l9DED                   // 9DF3
        inc     $8F                     // 9DF5
        dex                             // 9DF7
        bne     l9DED                   // 9DF8
        lda     #$0A                    // 9DFA
s9DFC:
        sta     $0878                   // 9DFC
        sta     $02CA                   // 9DFF
        jmp     l8DE9                   // 9E02
s9E05:
        lda     #$0A                    // 9E05
        jsr     s9E18                   // 9E07
l9E0A:
        lda     ($8E),y                 // 9E0A
        jsr     $02A7                   // 9E0C
        iny                             // 9E0F
        bne     l9E0A                   // 9E10
        inc     $8F                     // 9E12
        dex                             // 9E14
        bne     l9E0A                   // 9E15
        rts                             // 9E17
s9E18:
        cmp     $0878                   // 9E18
        bne     l9E35                   // 9E1B
        jsr     s9E38                   // 9E1D
        lda     #$24                    // 9E20
        sta     $02DD                   // 9E22
        lda     #$15                    // 9E25
        jsr     s9DFC                   // 9E27
        lda     #$0A                    // 9E2A
        sta     $8F                     // 9E2C
        ldy     #$00                    // 9E2E
        sty     $8E                     // 9E30
        ldx     #$0B                    // 9E32
        rts                             // 9E34
l9E35:
        pla                             // 9E35
        pla                             // 9E36
        rts                             // 9E37
s9E38:
        ldx     #$53                    // 9E38
l9E3A:
        lda     e9E4A,x                 // 9E3A
        sta     $02A7,x                 // 9E3D
        dex                             // 9E40
        bpl     l9E3A                   // 9E41
        lda     $0878                   // 9E43
        sta     $02CA                   // 9E46
        rts                             // 9E49
e9E4A:
        sta     $02E9                   // 9E4A
        stx     $02F7                   // 9E4D
        ldx     #$8E                    // 9E50
        lda     #$8D                    // 9E52
        bne     l9E5D                   // 9E54
        stx     $02F7                   // 9E56
        ldx     #$8E                    // 9E59
        lda     #$AD                    // 9E5B
l9E5D:
        sta     $02EA                   // 9E5D
        sei                             // 9E60
        tya                             // 9E61
        clc                             // 9E62
        adc     $00,x                   // 9E63
        sta     $02EB                   // 9E65
        lda     $01,x                   // 9E68
        adc     #$00                    // 9E6A
        cmp     #$0A                    // 9E6C
        bcs     l9E72                   // 9E6E
        adc     #>CRAM                  // 9E70 pages $00-$09 are kept in cart RAM
l9E72:
        sta     $02EC                   // 9E72
        ldx     #$34                    // 9E75
        lda     #$00                    // 9E77
        bcs     l9E86                   // 9E79
l9E7B:
        lda     VIC_RASTER              // 9E7B
        sbc     #$30                    // 9E7E
        bcs     l9E7B                   // 9E80
        ldx     #$37                    // 9E82
        lda     #$23                    // 9E84
l9E86:
        sta     AR_CTRL                 // 9E86
        stx     $01                     // 9E89
        lda     #$FF                    // 9E8B
        sta     $FFFF                   // 9E8D
        ldx     #$37                    // 9E90
        stx     $01                     // 9E92
        ldx     #$00                    // 9E94
        stx     AR_CTRL                 // 9E96
        ldx     #$FF                    // 9E99
        and     #$FF                    // 9E9B
        rts                             // 9E9D
        .fill   98, $00                 // 9E9E
