.filenamespace bank2
//----------------------------------------------------------------------------
// The @ disk wedge
//----------------------------------------------------------------------------
// @ (status), @$ (directory), @S (scratch, fast for 1541), @N (format, fast for 1541),
// @=n (device number), @R (rename), @H (disk header, bank 3), anything else goes to
// the command channel.
// ROM $8B33-$8C44


// direct mode: "ARE YOU SURE?", returns to the caller's caller on anything but Y
confirm:
        ldy     #$59                    // 8B33
        bit     $9D                     // 8B35
        bpl     l8B4E                   // 8B37
        lda     #<d_txt_sure            // 8B39
        ldy     #>d_txt_sure            // 8B3B
        jsr     b_strout                // 8B3D
        ldy     #$00                    // 8B40
l8B42:
        jsr     CHRIN                   // 8B42
        cpy     #$00                    // 8B45
        bne     l8B4A                   // 8B47
        tay                             // 8B49
l8B4A:
        cmp     #$0D                    // 8B4A
        bne     l8B42                   // 8B4C
l8B4E:
        cpy     #$59                    // 8B4E
        bne     l8B55                   // 8B50
        jmp     detect_drive            // 8B52
l8B55:
        pla                             // 8B55
        pla                             // 8B56
        rts                             // 8B57
d_txt_sure:
        .byte   $0D                     // 8B58
        .text   "ARE YOU SURE? "        // 8B59
        .byte   $00                     // 8B67

// ?* in the name -> ??
name_qmark_fix:
        lda     $B7                     // 8B68
        cmp     #$03                    // 8B6A
        bcc     l8B83                   // 8B6C
        ldy     #$00                    // 8B6E
        jsr     io2_name_byte+$4000     // 8B70
        cmp     #$3F                    // 8B73
        bne     l8B83                   // 8B75
        iny                             // 8B77
        jsr     io2_name_byte+$4000     // 8B78
        cmp     #$2A                    // 8B7B
        bne     l8B83                   // 8B7D
        lda     #$3F                    // 8B7F
        sta     ($BB),y                 // 8B81
l8B83:
        rts                             // 8B83

// '*' -> $A0 up to '='
name_fix_star:
        ldy     #$00                    // 8B84
l8B86:
        jsr     io2_name_byte+$4000     // 8B86
        cmp     #$3D                    // 8B89
        beq     l8B9A                   // 8B8B
        cmp     #$2A                    // 8B8D
        bne     l8B95                   // 8B8F
        lda     #$A0                    // 8B91
        sta     ($BB),y                 // 8B93
l8B95:
        iny                             // 8B95
        cpy     $B7                     // 8B96
        bne     l8B86                   // 8B98
l8B9A:
        rts                             // 8B9A

// skip the first two characters of the name
name_skip2:
        lda     $BB                     // 8B9B
        clc                             // 8B9D
        adc     #$02                    // 8B9E
        sta     $BB                     // 8BA0
        bcc     l8BA6                   // 8BA2
        inc     $BC                     // 8BA4
l8BA6:
        dec     $B7                     // 8BA6
        dec     $B7                     // 8BA8
l8BAA:
        rts                             // 8BAA

// @=n: new device number via M-W $0077
at_devnum:
        iny                             // 8BAB
        jsr     io2_name_byte+$4000     // 8BAC
        and     #$0F                    // 8BAF
        tay                             // 8BB1
        cmp     #$08                    // 8BB2
        bcc     l8BAA                   // 8BB4
        jsr     send_mw                 // 8BB6
        lda     #$77                    // 8BB9
        ldx     #$00                    // 8BBB
        jsr     ciout_ax                // 8BBD
        lda     #$02                    // 8BC0
        jsr     CIOUT                   // 8BC2
        tya                             // 8BC5
        ora     #$40                    // 8BC6
        tax                             // 8BC8
        tya                             // 8BC9
        ora     #$20                    // 8BCA
        jsr     ciout_ax                // 8BCC
        sty     $BA                     // 8BCF
        jmp     print_status            // 8BD1

// @S: fast scratch on 1541 (drive code at $0300), else DOS
at_scratch:
        jsr     confirm                 // 8BD4
        and     #$20                    // 8BD7
        beq     dos_cmd                 // 8BD9
        ldx     #$15                    // 8BDB
        jsr     upload_boot_only        // 8BDD
        jmp     UNLSN                   // 8BE0
at_cmd2:
        cmp     #$3D                    // 8BE3
        beq     at_devnum               // 8BE5
        cmp     #$52                    // 8BE7
        beq     at_rename               // 8BE9
        cmp     #$48                    // 8BEB
        bne     dos_cmd                 // 8BED

// @H: rename disk (bank 3 $897A)
at_header:
        jsr     find_colon              // 8BEF
        bmi     dos_cmd                 // 8BF2
        jsr     name_skip2              // 8BF4
        beq     l8C05                   // 8BF7
        lda     #$2C                    // 8BF9
        jsr     find_char               // 8BFB
        sty     $FE                     // 8BFE
        jsr     bank_call+3             // 8C00
        .word   bank3.jt_at_h           // 8C03 -> bank 3: jt_at_h
l8C05:
        rts                             // 8C05

// @R
at_rename:
        jsr     name_fix_star           // 8C06
        beq     dos_cmd                 // 8C09

// @ command dispatch, name in $BB/$B7
at_wedge:
        lda     $B7                     // 8C0B
        bne     l8C12                   // 8C0D
        jmp     print_status            // 8C0F
l8C12:
        ldy     #$00                    // 8C12
        jsr     io2_name_byte+$4000     // 8C14
        cmp     #$53                    // 8C17
        beq     at_scratch              // 8C19
        cmp     #$24                    // 8C1B
        beq     at_dir                  // 8C1D
        cmp     #$4E                    // 8C1F
        bne     at_cmd2                 // 8C21

// @N: confirm, fast format on 1541
at_new:
        jsr     confirm                 // 8C23
        and     #$20                    // 8C26
        bne     at_new_fast             // 8C28

// send the name to the command channel ($F3D5 with SA 15)
dos_cmd:
        lda     #$6F                    // 8C2A

// SA = A, kernal open on the serial bus
dos_open_sa:
        sta     $B9                     // 8C2C
        jmp     io2_open+$4000          // 8C2E
at_new_fast:
        ldy     #$0A                    // 8C31
        jsr     upload_1541             // 8C33
        jsr     UNLSN                   // 8C36

// @$
at_dir:
        jsr     print_cr                // 8C39
        jsr     jt_dir                  // 8C3C
        rts                             // 8C3F
print_cr:
        lda     #$0D                    // 8C40
        jmp     CHROUT                  // 8C42
