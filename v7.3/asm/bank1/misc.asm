.filenamespace bank1
//----------------------------------------------------------------------------
// Tape helper and the default function key texts
//----------------------------------------------------------------------------
// ROM $9CED-$9EFF

        .fill   19, $00                 // 9CED
s9D00:
        sty     $D7                     // 9D00
        ldx     #$07                    // 9D02
l9D04:
        lda     #$0C                    // 9D04
        jsr     $0101                   // 9D06
        ldx     #$03                    // 9D09
        inc     $AC                     // 9D0B
        bne     l9D13                   // 9D0D
        inc     $AD                     // 9D0F
        dex                             // 9D11
        dex                             // 9D12
l9D13:
        lda     $AC                     // 9D13
        cmp     $AE                     // 9D15
        lda     $AD                     // 9D17
        sbc     $AF                     // 9D19
        ldy     #$00                    // 9D1B
        bcc     l9D04                   // 9D1D
        rts                             // 9D1F
        .fill   16, $00                 // 9D20
fkey_defaults:
        .byte   $00                     // 9D30
        .text   "%0:*"                  // 9D31
        .byte   $00                     // 9D35
        .text   "/0:*"                  // 9D36
        .byte   $00                     // 9D3A
        .text   "LOAD"                  // 9D3B
        .byte   $22,$22,$2C,$37,$0D,$00 // 9D3F
        .text   "RUN:"                  // 9D45
        .byte   $0D,$00,$93,$24,$3A,$2A,$0D,$00// 9D49
        .byte   $93                     // 9D51
        .text   "LIST"                  // 9D52
        .byte   $0D,$00                 // 9D56
        .text   "SAVE"                  // 9D58
        .byte   $22,$00                 // 9D5C
        .text   "MON:"                  // 9D5E
        .byte   $0D,$00                 // 9D62
        .text   "LOAD"                  // 9D64
        .byte   $0D,$52,$55,$4E,$0D,$00 // 9D68
        .fill   402, $00                // 9D6E
