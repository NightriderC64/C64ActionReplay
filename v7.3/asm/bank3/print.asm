.filenamespace bank3
//----------------------------------------------------------------------------
// Inline text printers
//----------------------------------------------------------------------------
// JSR print_inline followed by the text. The text ends at a byte with bit 7 set
// (printed without bit 7) or at 0. Byte $01 = next line, column 10.
// ROM $811A-$8152


// PLOT row X=3, column Y, then the inline text
print_at3:
        ldx     #$03                    // 811A

// PLOT row X, column Y, then the inline text
print_at:
        jsr     plot_xy                 // 811C

// print the text that follows the JSR
print_inline:
        pla                             // 811F
        sta     $8E                     // 8120
        pla                             // 8122
        sta     $8F                     // 8123
        stx     $8D                     // 8125
l8127:
        ldy     #$00                    // 8127
        inc     $8E                     // 8129
        bne     l812F                   // 812B
        inc     $8F                     // 812D
l812F:
        lda     ($8E),y                 // 812F
        beq     l814A                   // 8131
        cmp     #$01                    // 8133
        bne     l8141                   // 8135
        ldx     $D6                     // 8137
        inx                             // 8139
        ldy     #$0A                    // 813A
        jsr     plot_xy                 // 813C
        bne     l8127                   // 813F
l8141:
        php                             // 8141
        and     #$7F                    // 8142
        jsr     CHROUT                  // 8144
        plp                             // 8147
        bpl     l8127                   // 8148
l814A:
        lda     $8F                     // 814A
        pha                             // 814C
        lda     $8E                     // 814D
        pha                             // 814F
        ldx     $8D                     // 8150
        rts                             // 8152
