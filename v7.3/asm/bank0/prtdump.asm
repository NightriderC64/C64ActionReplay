.filenamespace bank0
//----------------------------------------------------------------------------
// H PRINTER DUMP (calls bank 3)
//----------------------------------------------------------------------------
// ROM $95F0-$963D


// H: PRINTER DUMP
menu_printer_dump:
        lda     #<l95F9                 // 95F0
        ldy     #>l95F9                 // 95F2
        jsr     s9D72                   // 95F4
        bne     l95FF                   // 95F7
l95F9:
        jsr     s9692                   // 95F9
        ldx     #$FB                    // 95FC
        txs                             // 95FE
l95FF:
        jsr     print_inline_y          // 95FF
        .byte   $0D                     // 9602
        .text   "PRINT TYPE: "          // 9603
        .byte   $00                     // 960F
        lda     #$30                    // 9610
        sta     $0277                   // 9612
        lda     #$9D                    // 9615
        sta     $0278                   // 9617
        lda     #$02                    // 961A
        sta     $C6                     // 961C
        ldx     #$0C                    // 961E
        ldy     #$0E                    // 9620
        jsr     s9ADA                   // 9622
        jsr.abs $0079                   // 9625
        beq     l963B                   // 9628
        jsr     $B79E                   // 962A
        txa                             // 962D
        pha                             // 962E
        jsr     s8816                   // 962F
        pla                             // 9632
        jsr     bank_call+3             // 9633
        .word   bank3.jt_prtdump        // 9636 -> bank 3: jt_prtdump
        jsr     s88BD                   // 9638
l963B:
        jmp     ($0334)                 // 963B
