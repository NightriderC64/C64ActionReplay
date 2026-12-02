.filenamespace bank3
//----------------------------------------------------------------------------
// Menu engine, item texts and handler table
//----------------------------------------------------------------------------
// Draws the disk part (F1-F7) and a list of items A, B, C ...; dispatches through the
// RTS table menu_handlers (offset 0 = disk keys, 8 = backup menu, $18 = utilities).
// ROM $8504-$86E2


// X/Y = item texts, A = handler table offset
menu:
        stx     $AE                     // 8504
        sty     $AF                     // 8506
        sta     $AD                     // 8508
        jsr     show_device             // 850A
        ldx     #$05                    // 850D
        ldy     #$0A                    // 850F
        jsr     print_at                // 8511
        .text   "F1 - DISK DEVICE:"     // 8514
        .byte   $01                     // 8525
        .text   "F2 - DOS COMMAND"      // 8526
        .byte   $01                     // 8536
        .text   "F3 - DIRECTORY"        // 8537
        .byte   $01                     // 8545
        .text   "F5 - FORMAT"           // 8546
        .byte   $01                     // 8551
        .text   "F7 - SAVE LOADER"      // 8552
        .byte   $01,$00                 // 8562
        lda     #$41                    // 8564
        sta     $AB                     // 8566
        ldy     #$00                    // 8568
l856A:
        sty     $FB                     // 856A
        ldx     $D6                     // 856C
        inx                             // 856E
        cmp     #$20                    // 856F
        bne     l8574                   // 8571
        inx                             // 8573
l8574:
        ldy     #$06                    // 8574
        jsr     plot_xy                 // 8576
        lda     $AB                     // 8579
        inc     $AB                     // 857B
        jsr     CHROUT                  // 857D
        jsr     print_inline            // 8580
        .byte   $20,$2D,$A0             // 8583
        ldy     $FB                     // 8586
l8588:
        lda     ($AE),y                 // 8588
        beq     menu_key                // 858A
        php                             // 858C
        and     #$7F                    // 858D
        jsr     CHROUT                  // 858F
        iny                             // 8592
        plp                             // 8593
        bpl     l8588                   // 8594
        bne     l856A                   // 8596
menu_key:
        jsr     wait_key                // 8598
        cmp     #$85                    // 859B
        bne     l85A4                   // 859D
        jsr     toggle_device           // 859F
        bcc     menu_key                // 85A2
l85A4:
        ldx     #$00                    // 85A4
        cmp     #$86                    // 85A6
        beq     menu_dispatch           // 85A8
        ldx     #$02                    // 85AA
        cmp     #$87                    // 85AC
        beq     menu_dispatch           // 85AE
        ldx     #$04                    // 85B0
        cmp     #$88                    // 85B2
        beq     menu_dispatch           // 85B4
        ldx     #$06                    // 85B6
        cmp     #$89                    // 85B8
        beq     menu_dispatch           // 85BA
        cmp     #$41                    // 85BC
        bcc     menu_key                // 85BE
        cmp     $AB                     // 85C0
        bcs     menu_key                // 85C2
        sec                             // 85C4
        sbc     #$41                    // 85C5
        asl                             // 85C7
        clc                             // 85C8
        adc     $AD                     // 85C9
        tax                             // 85CB
menu_dispatch:
        lda     menu_handlers+1,x       // 85CC
        pha                             // 85CF
        lda     menu_handlers,x         // 85D0
        pha                             // 85D3
        jsr     restore_save_params     // 85D4
        ldx     #$16                    // 85D7
        ldy     #$00                    // 85D9

// cursor to row X, column Y
plot_xy:
        clc                             // 85DB
        jmp     PLOT                    // 85DC
backup_items:
        .text   "DISK SAVE - TURB"      // 85DF
        .byte   $CF                     // 85EF
        .text   "DISK SAVE - WARP*2"    // 85F0
        .byte   $B5                     // 8602
        .text   "DISK SAVE - STANDARD"  // 8603
        .byte   $A0                     // 8617
        .text   "TAPE SAVE - TURB"      // 8618
        .byte   $CF                     // 8628
        .text   "TAPE SAVE - SUPERTURBO"// 8629
        .byte   $A0                     // 863F
        .text   "RESTART PROGRA"        // 8640
        .byte   $CD                     // 864E
        .text   "EXIT TO UTILITIE"      // 864F
        .byte   $D3                     // 865F
        .text   "EXIT TO FASTLOAD"      // 8660
        .byte   $00                     // 8670
utility_items:
        .text   "DISK FILECOP"          // 8671
        .byte   $D9                     // 867D
        .text   "WHOLE DISK COP"        // 867E
        .byte   $D9                     // 868C
        .text   "NOVA TRANSFER TO DIS"  // 868D
        .byte   $CB                     // 86A1
        .text   "TAPE SLIDESHO"         // 86A2
        .byte   $D7                     // 86AF
        .text   "EXIT TO FASTLOAD"      // 86B0
        .byte   $00                     // 86C0

// RTS dispatch table (address - 1)
menu_handlers:
        .word   directory-1             // 86C1 disk keys: F3, F5, F7, F2
        .word   format_disk-1           // 86C3
        .word   save_loader-1           // 86C5
        .word   dos_command-1           // 86C7
        .word   backup_disk_turbo-1     // 86C9 backup menu
        .word   backup_disk_warp-1      // 86CB
        .word   backup_disk_std-1       // 86CD
        .word   backup_tape_turbo-1     // 86CF
        .word   backup_tape_super-1     // 86D1
        .word   $080C                   // 86D3 RESTART PROGRAM: $080D in RAM
        .word   jt_utilities-1          // 86D5
        .word   exit_fastload-1         // 86D7
        .word   menu_filecopy-1         // 86D9 utilities menu
        .word   jt_diskcopy-1           // 86DB
        .word   nova_transfer-1         // 86DD
        .word   slideshow-1             // 86DF
        .word   exit_fastload-1         // 86E1
