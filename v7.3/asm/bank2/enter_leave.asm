.filenamespace bank2
//----------------------------------------------------------------------------
// Save/restore machine state around the disk code
//----------------------------------------------------------------------------
// Blanks IRQs, saves CIA/VIC/NMI state and zero page $02-$3D, and puts it back.
// ROM $8698-$8786


// save machine state, disable IRQ/NMI sources, X=$FF
dsk_enter:
        sei                             // 8698
        lda     #$01                    // 8699
        ldy     #>cram_9500             // 869B
        ldx     #$02                    // 869D
        jsr     bank_call               // 869F
        .word   bank0.e8015             // 86A2 -> bank 0
        jsr     wait_raster_fc          // 86A4
l86A7:
        lda.abs $0002,y                 // 86A7
        jsr     io2_bank_search         // 86AA
        dey                             // 86AD
        bpl     l86A7                   // 86AE
        lda     CIA1_CRA                // 86B0
        sta     $02                     // 86B3
        lda     CIA1_CRB                // 86B5
        sta     $03                     // 86B8
        lda     VIC_SPREN               // 86BA
        sta     $04                     // 86BD
        lda     VIC_IRQEN               // 86BF
        sta     $05                     // 86C2
        lda     $0318                   // 86C4
        sta     $06                     // 86C7
        lda     $0319                   // 86C9
        sta     $07                     // 86CC
        lda     CIA2_PRA                // 86CE
        and     #$07                    // 86D1
        sta     $1D                     // 86D3
        lda     CIA2_DDRA               // 86D5
        sta     $1B                     // 86D8
        lda     #$3F                    // 86DA
        sta     CIA2_DDRA               // 86DC
        lda     #<nmi_abort_load        // 86DF
        sta     $0318                   // 86E1
        lda     #>nmi_abort_load        // 86E4
        sta     $0319                   // 86E6
        lda     #$00                    // 86E9
        sta     CIA1_CRA                // 86EB
        sta     CIA1_CRB                // 86EE
        sta     CIA2_CRA                // 86F1
        sta     CIA2_CRB                // 86F4
        sta     VIC_SPREN               // 86F7
        sta     VIC_IRQEN               // 86FA
        sta     $02A1                   // 86FD
        sta     $A3                     // 8700
        sta     $94                     // 8702
        lda     VIC_IRQ                 // 8704
        sta     VIC_IRQ                 // 8707
        sta     $90                     // 870A
        lda     CIA1_ICR                // 870C
        lda     VIC_CR1                 // 870F
        and     #$7F                    // 8712
        sta     $08                     // 8714
        lda     $0288                   // 8716
        sta     $0A                     // 8719
        lda     $0286                   // 871B
        sta     $09                     // 871E
        tsx                             // 8720
        inx                             // 8721
        inx                             // 8722
        stx     $0B                     // 8723
        ldx     #$FF                    // 8725
        rts                             // 8727

// restore machine state and return to the caller of the disk code
dsk_leave:
        sei                             // 8728
        lda     $1B                     // 8729
        sta     CIA2_DDRA               // 872B
        lda     $1D                     // 872E
        and     #$03                    // 8730
        sta     CIA2_PRA                // 8732
        lda     $02                     // 8735
        sta     CIA1_CRA                // 8737
        lda     $03                     // 873A
        sta     CIA1_CRB                // 873C
        lda     $04                     // 873F
        sta     VIC_SPREN               // 8741
        lda     $05                     // 8744
        sta     VIC_IRQEN               // 8746
        lda     $06                     // 8749
        sta     $0318                   // 874B
        lda     $07                     // 874E
        sta     $0319                   // 8750
        lda     $08                     // 8753
        sta     VIC_CR1                 // 8755
        ldx     $0B                     // 8758
        txs                             // 875A
        jsr     wait_raster_fc          // 875B
l875E:
        jsr     io2_bank_saving         // 875E
        sta.abs $0002,y                 // 8761
        dey                             // 8764
        bpl     l875E                   // 8765
        ldy     #$01                    // 8767
        ldx     #$02                    // 8769
        lda     #>bank0.e8015           // 876B RTI to bank 0 io2_copy_write
        pha                             // 876D
        lda     #<bank0.e8015           // 876E
        pha                             // 8770
        php                             // 8771
        lda     #>cram_9500             // 8772
        pha                             // 8774
        lda     #$00                    // 8775
        jmp     l9FDE                   // 8777
wait_raster_fc:
        sei                             // 877A
        lda     #$FC                    // 877B
l877D:
        cmp     VIC_RASTER              // 877D
        bne     l877D                   // 8780
        ldx     #>cram_page_9E          // 8782
        ldy     #$3B                    // 8784
        rts                             // 8786
