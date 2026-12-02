.filenamespace bank3
//----------------------------------------------------------------------------
// Kernal check, disk device selection, exit to fastload
//----------------------------------------------------------------------------
// ROM $87BE-$880A


// tape saves need the original kernal ($F86C = $38)
check_kernal:
        lda     $F86C                   // 87BE
        cmp     #$38                    // 87C1
        beq     l87EC                   // 87C3
        jsr     print_inline            // 87C5
        .byte   $0D                     // 87C8
        .text   "BAD KERNA"             // 87C9
        .byte   $CC                     // 87D2
        pla                             // 87D3
        pla                             // 87D4
l87D5:
        jmp     press_key               // 87D5

// 8 -> 9 -> 8
next_device:
        ldx     $BA                     // 87D8
        cpx     #$08                    // 87DA
        bcs     l87E0                   // 87DC
        ldx     #$07                    // 87DE
l87E0:
        inx                             // 87E0
        cpx     #$0A                    // 87E1
        bcc     l87E7                   // 87E3
        ldx     #$08                    // 87E5
l87E7:
        stx     $BA                     // 87E7
        stx     $0339                   // 87E9
l87EC:
        rts                             // 87EC

// F1
toggle_device:
        jsr     next_device             // 87ED
show_device:
        ldx     #$05                    // 87F0
        ldy     #$1D                    // 87F2
        jsr     plot_xy                 // 87F4
        lda     $BA                     // 87F7
        clc                             // 87F9
        adc     #$30                    // 87FA
        jmp     CHROUT                  // 87FC

// bank 1
exit_fastload:
        jsr     bank_call+1             // 87FF
        .word   $8009                   // 8802 -> bank 1: jt_cold
// ---- code copied to $00A5 before use (7 bytes) ----
rom_8804:
        .pseudopc $00A5 {
        inc     $01                     // 00A5
        lda     ($AC),y                 // 00A7
        dec     $01                     // 00A9
        rts                             // 00AB
        }
