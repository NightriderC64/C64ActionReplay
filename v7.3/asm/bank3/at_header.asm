.filenamespace bank3
//----------------------------------------------------------------------------
// @H - change disk name and ID without formatting
//----------------------------------------------------------------------------
// Reads the BAM block (1541: 18/0, 1581: 40/0) with bank 1, puts the new name and ID
// in it and writes it back.
// ROM $897A-$89F8

at_header:
        jsr     bank_call+2             // 897A
        .word   bank2.detect_drive      // 897D -> bank 2: detect_drive
        beq     l89F8                   // 897F
        php                             // 8981
        lda     #$12                    // 8982
        ldx     #$90                    // 8984
        plp                             // 8986
        bpl     l898D                   // 8987
        lda     #$28                    // 8989
        ldx     #$04                    // 898B
l898D:
        sta     $FB                     // 898D
        stx     $FC                     // 898F
        jsr     at_h_b0                 // 8991
        lda     $BC                     // 8994
        pha                             // 8996
        lda     $BB                     // 8997
        pha                             // 8999
        lda     $B7                     // 899A
        pha                             // 899C
        lda     $FB                     // 899D
        ldy     #$00                    // 899F
        ldx     #$0F                    // 89A1
        stx     $FD                     // 89A3
        jsr     bank_call+1             // 89A5
        .word   bank1.jt_block_read     // 89A8 bank 1: read block
        pla                             // 89AA
        sta     $B7                     // 89AB
        pla                             // 89AD
        sta     $BB                     // 89AE
        pla                             // 89B0
        sta     $BC                     // 89B1
        jsr     bank_call+2             // 89B3
        .word   bank2.print_status      // 89B6 -> bank 2: print_status
        bcs     at_h_b0                 // 89B8
        ldy     #$00                    // 89BA
l89BC:
        lda     ($BB),y                 // 89BC
        cpy     $FE                     // 89BE
        bcs     l89C6                   // 89C0
        cpy     $B7                     // 89C2
        bcc     l89C8                   // 89C4
l89C6:
        lda     #$A0                    // 89C6
l89C8:
        sta     ($FC),y                 // 89C8
        iny                             // 89CA
        cpy     #$14                    // 89CB
        bne     l89BC                   // 89CD
        ldy     $FE                     // 89CF
        bmi     l89E2                   // 89D1
        iny                             // 89D3
        lda     ($BB),y                 // 89D4
        tax                             // 89D6
        iny                             // 89D7
        lda     ($BB),y                 // 89D8
        ldy     #$13                    // 89DA
        sta     ($FC),y                 // 89DC
        dey                             // 89DE
        txa                             // 89DF
        sta     ($FC),y                 // 89E0
l89E2:
        lda     $FB                     // 89E2
        ldy     #$00                    // 89E4
        ldx     #$0F                    // 89E6
        jsr     bank_call+1             // 89E8
        .word   bank1.jt_block_write    // 89EB bank 1: write block

// bank 0 $8012 (A=$9A, Y=$0F, X=1)
at_h_b0:
        lda     #>cram_page_9A          // 89ED
        ldy     #$0F                    // 89EF
        ldx     #$01                    // 89F1
        jsr     bank_call               // 89F3
        .word   bank0.e8012             // 89F6 -> bank 0
l89F8:
        rts                             // 89F8
