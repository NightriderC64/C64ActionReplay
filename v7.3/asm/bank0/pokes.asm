.filenamespace bank0
//----------------------------------------------------------------------------
// E POKES
//----------------------------------------------------------------------------
// ROM $963E-$969D


// E: POKES
menu_pokes:
        lda     #<l9647                 // 963E
        ldy     #>l9647                 // 9640
        jsr     s9D72                   // 9642
        bne     l964D                   // 9645
l9647:
        jsr     s9692                   // 9647
        ldx     #$FB                    // 964A
        txs                             // 964C
l964D:
        jsr     print_inline_y          // 964D
        .text   "POKE "                 // 9650
        .byte   $00                     // 9655
        ldx     #$05                    // 9656
        stx     $8D                     // 9658
        ldy     #$10                    // 965A
        jsr     s9ADA                   // 965C
        jsr.abs $0079                   // 965F
        cmp     #$2A                    // 9662
        bne     l966D                   // 9664
        lda     #$40                    // 9666
        sta     $8D                     // 9668
        jsr.abs $0073                   // 966A
l966D:
        jsr.abs $0079                   // 966D
        beq     l963B                   // 9670
        jsr     $B7EB                   // 9672
        txa                             // 9675
        ldy     $14                     // 9676
        ldx     #$00                    // 9678
        stx     $8E                     // 967A
        ldx     $15                     // 967C
        stx     $8F                     // 967E
        bne     l968C                   // 9680
        bit     $8D                     // 9682
        bvc     l968C                   // 9684
        jsr     $02A7                   // 9686
        jmp     l964D                   // 9689
l968C:
        jsr     s9C98                   // 968C
        jmp     l964D                   // 968F
s9692:
        jsr     print_inline_y          // 9692
        .text   "ERROR!"                // 9695
        .byte   $0D,$00                 // 969B
        rts                             // 969D
