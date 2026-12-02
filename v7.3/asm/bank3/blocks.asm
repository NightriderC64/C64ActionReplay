.filenamespace bank3
//----------------------------------------------------------------------------
// Block count display for the backup menu
//----------------------------------------------------------------------------
// Shows the number of blocks the backup takes as a turbo file and as a warp file.
// ROM $880B-$8855


// "BLOCKS": turbo ($FE bytes) and warp ($F0 bytes per block)
show_blocks:
        ldx     #$0A                    // 880B
        ldy     #$1F                    // 880D
        jsr     print_at                // 880F
        .text   "BLOCK"                 // 8812
        .byte   $D3                     // 8817
        ldy     #$80                    // 8818
l881A:
        dex                             // 881A
        bne     l881A                   // 881B
        dey                             // 881D
        bne     l881A                   // 881E
        lda     #$FE                    // 8820
        ldx     #$0B                    // 8822
        jsr     print_blocks            // 8824
        lda     $BF                     // 8827
        pha                             // 8829
        lda     #$F0                    // 882A
        ldx     #$0C                    // 882C
        jsr     print_blocks            // 882E
        ldx     #$0D                    // 8831
        ldy     #$20                    // 8833
        jsr     plot_xy                 // 8835
        pla                             // 8838
        tax                             // 8839
        cpx     #$CB                    // 883A
        bcc     l8851                   // 883C
        inx                             // 883E
        bne     l8851                   // 883F
print_blocks:
        ldy     #$20                    // 8841
        sta     $BF                     // 8843
        jsr     plot_xy                 // 8845
        ldx     $BF                     // 8848
        jsr     bank_call+2             // 884A
        .word   $8121                   // 884D -> bank 2: jt_blockcount
        stx     $BF                     // 884F
l8851:
        lda     #$00                    // 8851
        jmp     b_linprt                // 8853
