.filenamespace bank3
//----------------------------------------------------------------------------
// Menu entry, screen header, backup and utilities menus
//----------------------------------------------------------------------------
// ROM $8153-$826D


// $AE/$AF end, $C1/$C2 = $0801, $BD backup type
restore_save_params:
        lda     $0336                   // 8153
        sta     $AE                     // 8156
        lda     $0337                   // 8158
        sta     $AF                     // 815B
        ldx     #$01                    // 815D
        stx     $C1                     // 815F
        ldy     #$08                    // 8161
        sty     $C2                     // 8163
        lda     $0338                   // 8165
        sta     $BD                     // 8168
        jmp     k_ptr_start             // 816A

// IOINIT, RAM and BASIC init, "ACTION REPLAY V7.3" header
screen_init:
        sei                             // 816D
        jsr     k_ioinit                // 816E
        jsr     ram_init                // 8171
        jsr     k_cint                  // 8174
        jsr     b_initv                 // 8177
        jsr     b_initcz                // 817A
        lda     #$03                    // 817D
        sta     $2D                     // 817F
        lda     #$08                    // 8181
        sta     $2E                     // 8183
        lda     #$80                    // 8185
        sta     $9D                     // 8187
        lda     #$37                    // 8189
        sta     $01                     // 818B
        sta     $C0                     // 818D
        ldx     #$01                    // 818F
        ldy     #$0B                    // 8191
        jsr     print_at                // 8193
        .byte   $05                     // 8196
        .text   "ACTION REPLAY V7."     // 8197
        .byte   $B3                     // 81A8
        ldx     #$02                    // 81A9
        ldy     #$0B                    // 81AB
        jsr     plot_xy                 // 81AD
        ldx     #$11                    // 81B0
        lda     #$A3                    // 81B2
l81B4:
        jsr     CHROUT                  // 81B4
        dex                             // 81B7
        bpl     l81B4                   // 81B8
        ldx     #<(bank1.e9F2F+1+IO2)   // 81BA IMAIN -> bank 1 I/O-2
        ldy     #>(bank1.e9F2F+1+IO2)   // 81BC
        stx     $0302                   // 81BE
        sty     $0303                   // 81C1
        rts                             // 81C4
backup_entry:
        ldx     #<backup_menu           // 81C5
        ldy     #>backup_menu           // 81C7
        bne     menu_enter              // 81C9
utilities_entry:
        ldx     #<utilities_menu        // 81CB
        ldy     #>utilities_menu        // 81CD

// X/Y = menu routine; keeps device 8/9 and the program end address
menu_enter:
        stx     $033A                   // 81CF
        sty     $033B                   // 81D2
        sei                             // 81D5
        ldx     #$FB                    // 81D6
        txs                             // 81D8
        cld                             // 81D9
        ldx     $BA                     // 81DA
        cpx     #$08                    // 81DC
        beq     l81E6                   // 81DE
        cpx     #$09                    // 81E0
        beq     l81E6                   // 81E2
        ldx     #$08                    // 81E4
l81E6:
        stx     $0339                   // 81E6
        lda     $AE                     // 81E9
        sta     $0336                   // 81EB
        lda     $AF                     // 81EE
        sta     $0337                   // 81F0
        jsr     screen_init             // 81F3

// reset stack, redraw the screen, JMP ($033A)
menu_restart:
        sei                             // 81F6
        ldx     #$FB                    // 81F7
        txs                             // 81F9
        cld                             // 81FA
        stx     $CC                     // 81FB
        jsr     screen_init             // 81FD
        jsr     $A660                   // 8200
        lda     $0339                   // 8203
        sta     $BA                     // 8206
        jmp     ($033A)                 // 8208
backup_menu:
        jsr     restore_save_params     // 820B
        ldy     #$0E                    // 820E
        jsr     print_at3               // 8210
        .byte   $12                     // 8213
        .text   "BACKUP  MENU"          // 8214
        .byte   $8D                     // 8220
        jsr     show_blocks             // 8221
        ldx     #<backup_items          // 8224
        ldy     #>backup_items          // 8226
        lda     #$08                    // 8228
run_menu:
        jsr     menu                    // 822A
        jmp     menu_restart            // 822D
utilities_menu:
        ldy     #$0D                    // 8230
        jsr     print_at3               // 8232
        .byte   $12                     // 8235
        .text   "UTILITIES MENU"        // 8236
        .byte   $8D                     // 8244
        ldx     #<utility_items         // 8245
        ldy     #>utility_items         // 8247
        lda     #$18                    // 8249
        bne     run_menu                // 824B

// F3 DIRECTORY (bank 2)
directory:
        jsr     bank_call+2             // 824D
        .word   bank2.jt_dir            // 8250 -> bank 2: jt_dir

// "PRESS A KEY" and wait
press_key:
        jsr     print_inline            // 8252
        .byte   $0D                     // 8255
        .text   "PRESS A KE"            // 8256
        .byte   $D9                     // 8260
wait_key:
        lda     #$00                    // 8261
        sta     $C6                     // 8263
l8265:
        jsr     SCNKEY                  // 8265
        jsr     GETIN                   // 8268
        beq     l8265                   // 826B
        rts                             // 826D
