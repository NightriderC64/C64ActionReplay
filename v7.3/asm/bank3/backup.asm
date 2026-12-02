.filenamespace bank3
//----------------------------------------------------------------------------
// Backup saves, SAVE LOADER, file name input, DOS command
//----------------------------------------------------------------------------
// ROM $8738-$87BD


// $BD = $80
backup_disk_turbo:
        lda     #$80                    // 8738
l873A:
.label backup_disk_warp = * + 1
        bit.abs $00A9                   // 873A
l873D:
.label backup_tape_turbo = * + 1
        bit     $40A9                   // 873D
l8740:
.label backup_tape_super = * + 1
        bit     $C0A9                   // 8740
        sta     $0338                   // 8743
        sta     $BD                     // 8746
        jsr     input_name              // 8748
        bit     $BD                     // 874B
        bvc     backup_disk             // 874D
        jsr     check_kernal            // 874F
        jsr     tape_save_hdr           // 8752
        jsr     restore_save_params     // 8755
        lda     $BD                     // 8758
        sta     $BA                     // 875A
        ldx     $AC                     // 875C
        ldy     $AD                     // 875E
        jsr     tape_save               // 8760
l8763:
        rts                             // 8763
backup_disk:
        lda     $BD                     // 8764
        bne     l8776                   // 8766
        ldy     $B7                     // 8768
        lda     #$2C                    // 876A
        sta     ($BB),y                 // 876C
        iny                             // 876E
        lda     #$57                    // 876F
        sta     ($BB),y                 // 8771
        iny                             // 8773
        sty     $B7                     // 8774
l8776:
        jsr     call_save               // 8776
        jsr     print_cr                // 8779
        jmp     show_status             // 877C

// F7 SAVE LOADER (bank 2)
save_loader:
        jsr     bank_call+2             // 877F
        .word   bank2.jt_save_loader    // 8782 -> bank 2: jt_save_loader
        jmp     press_key               // 8784

// file name input (bank 0); empty -> back to the menu
input_name:
        jsr     bank_call               // 8787
        .word   bank0.e8057             // 878A -> bank 0
        bne     print_cr                // 878C
        jmp     menu_restart            // 878E
print_cr:
l8791:
        lda     #$0D                    // 8791
        jmp     CHROUT                  // 8793

// F2 DOS COMMAND: input and send through the bank 2 wedge
dos_command:
        jsr     print_inline            // 8796
        .text   "ENTER COMMAND:>"       // 8799
        .byte   $A0                     // 87A8
        ldx     #$10                    // 87A9
        ldy     #$38                    // 87AB
        jsr     bank_call               // 87AD
        .word   bank0.e805D             // 87B0 -> bank 0
        php                             // 87B2
        jsr     bank_call+2             // 87B3
        .word   bank2.jt_wedge          // 87B6 -> bank 2: jt_wedge
        plp                             // 87B8
        beq     l87D5                   // 87B9
        jmp     show_status             // 87BB
