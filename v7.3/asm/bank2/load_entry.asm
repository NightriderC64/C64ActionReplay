.filenamespace bank2
//----------------------------------------------------------------------------
// LOAD / VERIFY entry
//----------------------------------------------------------------------------
// Called through the LOAD vector.
// ROM $864D-$8697


// VERIFY entry (A=1)
load_verify_entry:
        ldy     #$63                    // 864D
l864F:
.label load_entry2 = * + 1
        bit     $60A0                   // 864F
        sty     $B8                     // 8652
        sta     $93                     // 8654
        jsr     scr_cfg                 // 8656
        bne     l8676                   // 8659
        jsr     detect_drive            // 865B
        beq     l8676                   // 865E
        bmi     l8676                   // 8660
        jsr     bank_call               // 8662
        .word   $8051                   // 8665 -> bank 0
        jsr     l8676                   // 8667
        pha                             // 866A
        php                             // 866B
        jsr     bank_call               // 866C
        .word   $8054                   // 866F -> bank 0
        plp                             // 8671
        pla                             // 8672
        jmp     l868A                   // 8673
l8676:
        jsr     bank_call+2             // 8676
        .word   load_main               // 8679
        lda     $90                     // 867B
        cmp     #$FF                    // 867D
        beq     delay_long              // 867F
        asl                             // 8681
        php                             // 8682
        lsr                             // 8683
        plp                             // 8684
        bcs     l868A                   // 8685
        jsr     jt_print_end            // 8687
l868A:
        ldx     $AE                     // 868A
        ldy     $AF                     // 868C
        rts                             // 868E
delay_long:
        ldx     #$80                    // 868F
l8691:
        dey                             // 8691
        bne     l8691                   // 8692
        dex                             // 8694
        bne     l8691                   // 8695
        rts                             // 8697
