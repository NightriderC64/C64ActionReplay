.filenamespace bank3
//----------------------------------------------------------------------------
// Disk file copy entry and standard (kernal like) save
//----------------------------------------------------------------------------
// ROM $86E3-$8737

menu_filecopy:
        jsr     jt_filecopy             // 86E3
        jsr     print_cr                // 86E6
        jmp     show_status             // 86E9

// SAVE from $C1/$C2
save_c1:
        lda     $C1                     // 86EC
        sta     $C3                     // 86EE
        lda     $C2                     // 86F0
        sta     $C4                     // 86F2

// standard IEC save with the cartridge mapped ($A5 peek code)
std_save:
        jsr     bank_call+5             // 86F4
        .word   k_msg_saving            // 86F7 -> kernal (cartridge off): k_msg_saving
        jsr     k_ptr_start             // 86F9
        lda     #$61                    // 86FC
        sta     $B9                     // 86FE
        jsr     s9FC3+$4000             // 8700
        bcs     l8763                   // 8703
        lda     $BA                     // 8705
        jsr     LISTEN                  // 8707
        lda     $B9                     // 870A
        jsr     SECOND                  // 870C
        lda     $C3                     // 870F
        jsr     CIOUT                   // 8711
        lda     $C4                     // 8714
        jsr     CIOUT                   // 8716
std_save_loop:
        jsr     $FCD1                   // 8719
        bcs     l8735                   // 871C
        sei                             // 871E
        ldy     #$07                    // 871F
l8721:
        lda     exit_fastload+4,y       // 8721
        sta.abs $00A4,y                 // 8724
        dey                             // 8727
        bne     l8721                   // 8728
        jsr.abs $00A5                   // 872A
        jsr     CIOUT                   // 872D
        jsr     $FCDB                   // 8730
        bne     std_save_loop           // 8733
l8735:
        jmp     $F63F                   // 8735
