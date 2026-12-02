.filenamespace bank2
//----------------------------------------------------------------------------
// Fast SAVE, C64 side
//----------------------------------------------------------------------------
// See v7.3/README.md for the complete sequence.
// ROM $8C45-$8E40


// SAVE vector: start address $C1/$C2 -> $C3/$C4, ',W' = warp
save_entry:
        lda     $C1                     // 8C45
        sta     $C3                     // 8C47
        lda     $C2                     // 8C49
        sta     $C4                     // 8C4B
save_entry2:
        lda     $C2                     // 8C4D
        cmp     #$03                    // 8C4F
        bcc     save_kernal             // 8C51
        ldx     #$FE                    // 8C53
        ldy     $B7                     // 8C55
        cpy     #$03                    // 8C57
        bcc     l8C6D                   // 8C59
        dey                             // 8C5B
        jsr     io2_name_byte+$4000     // 8C5C
        cmp     #$57                    // 8C5F
        bne     l8C6D                   // 8C61
        dey                             // 8C63
        jsr     io2_name_byte+$4000     // 8C64
        cmp     #$2C                    // 8C67
        bne     l8C6D                   // 8C69
        ldx     #$F0                    // 8C6B
l8C6D:
        stx     $BF                     // 8C6D

// also the 'A' (try again) answer to FULL
save_retry:
        jsr     detect_drive            // 8C6F
        bne     l8C7A                   // 8C72

// no fastload drive / start below $0300: kernal SAVE
save_kernal:
        jsr     bank_call+5             // 8C74
        .word   k_save                  // 8C77 -> kernal (cartridge off): k_save
        rts                             // 8C79
l8C7A:
        and     #$20                    // 8C7A
        bne     l8C82                   // 8C7C
        lda     #$FE                    // 8C7E
        sta     $BF                     // 8C80
l8C82:
        lda     $B7                     // 8C82
        beq     save_kernal             // 8C84

// run save_turbo in bank 2, then kernal CLOSE ($F642), then check ST
save_call:
        jsr     bank_call+2             // 8C86
        .word   save_turbo              // 8C89
        jsr     k_closeser              // 8C8B kernal CLOSE of SA 1: LISTEN, SECOND $E1, UNLISTEN
        lda     $90                     // 8C8E
        cmp     #$55                    // 8C90 $55 = FULL
        beq     save_full_prompt        // 8C92
        asl                             // 8C94
        php                             // 8C95
        lsr                             // 8C96
        plp                             // 8C97
        bcs     l8CC5                   // 8C98 ST bit 7 -> C=1, A=ST&$7F (BASIC error, $83 -> ?FILE NOT OPEN)
        bit     $9D                     // 8C9A
        bpl     save_ok                 // 8C9C
        lda     $90                     // 8C9E
        beq     save_ok                 // 8CA0
        jsr     print_cr                // 8CA2
        jsr     jt_status               // 8CA5
        jmp     save_ok                 // 8CA8

// ST=$55: FULL: <A> TRY AGAIN <B> QUIT
save_full_prompt:
        lda     #<d_txt_full            // 8CAB
        ldy     #>d_txt_full            // 8CAD
        jsr     b_strout                // 8CAF
        lda     #$00                    // 8CB2
        sta     $C6                     // 8CB4
l8CB6:
        jsr     k_scnkey                // 8CB6
        jsr     k_getin_kbd             // 8CB9
        cmp     #$41                    // 8CBC
        beq     save_retry              // 8CBE
        cmp     #$42                    // 8CC0
        bne     l8CB6                   // 8CC2
save_ok:
        clc                             // 8CC4
l8CC5:
        rts                             // 8CC5
d_txt_full:
        .byte   $0D                     // 8CC6
        .text   "FULL: <A> TRY AGAIN  <B> QUIT"// 8CC7
        .byte   $0D,$00                 // 8CE4

// @ -> scratch first, OPEN SA 1, 2 dummy bytes, upload, blocks
save_turbo:
        ldy     #$01                    // 8CE6
        jsr     io2_name_byte+$4000     // 8CE8
        cmp     #$2A                    // 8CEB
        beq     l8CF3                   // 8CED
        cmp     #$3F                    // 8CEF
        bne     l8CFE                   // 8CF1
l8CF3:
        dey                             // 8CF3
        jsr     io2_name_byte+$4000     // 8CF4
        cmp     #$3F                    // 8CF7
        bne     l8CFE                   // 8CF9
        jsr     name_skip2              // 8CFB
l8CFE:
        jsr     name_fix_star           // 8CFE
        jsr     find_colon              // 8D01
        bmi     l8D25                   // 8D04
        bit     $1F                     // 8D06
        bmi     l8D25                   // 8D08
        ldy     #$00                    // 8D0A
        jsr     io2_name_byte+$4000     // 8D0C
        cmp     #$40                    // 8D0F
        bne     l8D25                   // 8D11
        lda     #$53                    // 8D13
        sta     ($BB),y                 // 8D15
        jsr     dos_cmd                 // 8D17
        ldy     #$00                    // 8D1A
        lda     #$40                    // 8D1C
        sta     ($BB),y                 // 8D1E
        bcs     save_err_devnp          // 8D20
        jsr     name_skip2              // 8D22
l8D25:
        lda     #$61                    // 8D25 OPEN SA 1 with the file name
        jsr     dos_open_sa             // 8D27
        bcc     save_opened             // 8D2A
save_err_devnp:
        lda     #$85                    // 8D2C
l8D2E:
        sta     $90                     // 8D2E
        rts                             // 8D30
save_opened:
        jsr     io2_msg_saving+$4000    // 8D31
        lda     #$61                    // 8D34
        jsr     listen_sa               // 8D36
        jsr     ciout_ax                // 8D39 2 dummy bytes to SA 1 (not written by the drive)
        jsr     UNLSN                   // 8D3C
        lda     $90                     // 8D3F
        beq     save_go                 // 8D41
        lda     #$0A                    // 8D43
        bne     l8D2E                   // 8D45
save_go:
        jsr     dsk_enter               // 8D47
        txs                             // 8D4A
        jsr     scr_cfg                 // 8D4B
        bne     l8D58                   // 8D4E
        jsr     bank_call               // 8D50
        .word   bank0.e801B             // 8D53 -> bank 0
        jsr     scr_blank               // 8D55
l8D58:
        jsr     save_upload             // 8D58
        lda     $BF                     // 8D5B
        cmp     #$FE                    // 8D5D
        beq     save_count              // 8D5F
        jmp     warp_save               // 8D61

// send block count; CLK released after ~1.3 ms = FULL
save_count:
        ldy     $1F                     // 8D64
        bmi     save_loop               // 8D66
        txa                             // 8D68 block count
        jsr     tx_byte                 // 8D69
l8D6C:
        iny                             // 8D6C
        bne     l8D6C                   // 8D6D
        bit     CIA2_PRA                // 8D6F CLK released? -> FULL
        bvc     save_loop               // 8D72
        jmp     save_full               // 8D74

// one 256 byte page per block: [0] blocks left, [1] last size, data
save_loop:
        ldx     #$04                    // 8D77
l8D79:
        jsr     hook_rts                // 8D79
        jsr     $0115                   // 8D7C
        tya                             // 8D7F
        clc                             // 8D80
        adc     $AC                     // 8D81
        sta     $AC                     // 8D83
        bcc     l8D89                   // 8D85
        inc     $AD                     // 8D87
l8D89:
        dec     $0200                   // 8D89
        php                             // 8D8C
        jsr     tx_page                 // 8D8D
        ldx     #$02                    // 8D90
        plp                             // 8D92
        bne     l8D79                   // 8D93

// no handshake after the last page: ST=0, leave (CLOSE follows in save_call)
save_done:
        lda     $AE                     // 8D95
        sta     $AC                     // 8D97
        lda     $AF                     // 8D99
        sta     $AD                     // 8D9B
        lda     #$00                    // 8D9D
        jmp     save_exit               // 8D9F

// X = number of blocks, Y = size of the last block ($BF bytes per block)
calc_blocks:
        ldx     $BF                     // 8DA2
        jsr     k_ptr_start             // 8DA4
        cpx     #$FE                    // 8DA7
        bne     l8DB5                   // 8DA9
        lda     $AC                     // 8DAB
        sbc     #$02                    // 8DAD
        sta     $AC                     // 8DAF
        bcs     l8DB5                   // 8DB1
        dec     $AD                     // 8DB3
l8DB5:
        ldx     #$01                    // 8DB5
l8DB7:
        lda     $AE                     // 8DB7
        sec                             // 8DB9
        sbc     $AC                     // 8DBA
        tay                             // 8DBC
        lda     $AF                     // 8DBD
        sbc     $AD                     // 8DBF
        beq     l8DD1                   // 8DC1
l8DC3:
        lda     $AC                     // 8DC3
        clc                             // 8DC5
        adc     $BF                     // 8DC6
        sta     $AC                     // 8DC8
        bcc     l8DCE                   // 8DCA
        inc     $AD                     // 8DCC
l8DCE:
        inx                             // 8DCE
        bne     l8DB7                   // 8DCF
l8DD1:
        cpy     $BF                     // 8DD1
        beq     l8DD7                   // 8DD3
        bcs     l8DC3                   // 8DD5
l8DD7:
        lda     $BF                     // 8DD7
        cmp     #$F0                    // 8DD9
        beq     l8DDF                   // 8DDB
        iny                             // 8DDD
        iny                             // 8DDE
l8DDF:
        jmp     k_ptr_start             // 8DDF

// upload the saver (1541: $044F turbo or warp, 1581: $0641), build header
save_upload:
        ldx     #$0E                    // 8DE2
        ldy     $1F                     // 8DE4
        bmi     l8DF4                   // 8DE6
        ldx     #$00                    // 8DE8
        ldy     #$05                    // 8DEA
        lda     $BF                     // 8DEC
        cmp     #$F0                    // 8DEE
        bne     l8DF4                   // 8DF0
        ldy     #$0F                    // 8DF2
l8DF4:
        jsr     upload                  // 8DF4 Y=5 turbo save $044F, Y=$0F warp, X=$0E 1581
        jsr     calc_blocks             // 8DF7
        stx     $0200                   // 8DFA
        sty     $0201                   // 8DFD
        lda     $C3                     // 8E00
        sta     $0202                   // 8E02
        lda     $C4                     // 8E05
        sta     $0203                   // 8E07
save_ram_setup:
        ldy     #$3F                    // 8E0A
l8E0C:
        lda     save_ram_code-1,y       // 8E0C
        sta.abs $00FF,y                 // 8E0F
        dey                             // 8E12
        bne     l8E0C                   // 8E13
        sty     $22                     // 8E15
        lda     #$02                    // 8E17
        sta     $23                     // 8E19
        rts                             // 8E1B

// copied to $0100
save_ram_code:
        inc     $01                     // 8E1C
        lda     ($AC),y                 // 8E1E
        sta     $29                     // 8E20
        iny                             // 8E22
        lda     ($AC),y                 // 8E23
        sta     $2A                     // 8E25
        iny                             // 8E27
        lda     ($AC),y                 // 8E28
        sta     $2B                     // 8E2A
        dec     $01                     // 8E2C
        jmp     l9073                   // 8E2E
        .byte   $E6,$01,$A0,$00,$B1,$AC,$9D,$00// 8E31
        .byte   $02,$C8,$E8,$D0,$F7,$C6,$01,$60// 8E39
