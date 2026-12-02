.filenamespace bank2
//----------------------------------------------------------------------------
// SAVE LOADER (disk menu F7) and its boot sector code
//----------------------------------------------------------------------------
// ROM $931F-$93C1


// write the LOADER program and the boot sector code
save_loader:
        jsr     listen_cmd              // 931F
        bcs     l9350                   // 9322
        lda     #$44                    // 9324
        ldx     #$30                    // 9326
        jsr     ciout_ax                // 9328
        jsr     UNLSN                   // 932B
        lda     #$06                    // 932E
        ldx     #$F8                    // 9330
        ldy     #$DF                    // 9332
        jsr     SETNAM                  // 9334
        jsr     k_msg_saving            // 9337
        lda     #$61                    // 933A
        jsr     dos_open_sa             // 933C
        jsr     print_cr                // 933F
        jsr     print_status            // 9342
        bcs     l9350                   // 9345
        jsr     k_closeser              // 9347
        jsr     bank_call+3             // 934A
        .word   $8039                   // 934D -> bank 3: jt_dc_9BF7
        clc                             // 934F
l9350:
        rts                             // 9350
        .byte   $60                     // 9351

// 1541 code for the LOADER boot sector (T18 S6, run with B-E)
d_drv_loader_boot:
        .byte   $A9,$08,$8D,$00,$18,$A9,$7A,$8D// 9352
        .byte   $02,$18,$A9,$0A,$8D,$2A,$02,$20// 935A
        .byte   $EE,$C1,$20,$98,$C3,$20,$20,$C3// 9362
        .byte   $20,$CA,$C3,$20,$9D,$C4,$20,$94// 936A
        .byte   $C1,$20,$A1,$03,$A0,$1F,$B1,$94// 9372
        .byte   $20,$B8,$03,$88,$88,$10,$F7,$A0// 937A
        .byte   $02,$B1,$94,$85,$0F,$88,$B1,$94// 9382
        .byte   $85,$0E,$84,$1C,$88,$B1,$94,$C9// 938A
        .byte   $82,$08,$A0,$1C,$B1,$94,$85,$8C// 9392
        .byte   $C8,$B1,$94,$85,$8D,$A2,$0C,$BD// 939A
        .byte   $64,$03,$95,$01,$CA,$10,$F8,$58// 93A2
        .byte   $A5,$01,$05,$02,$05,$03,$30,$F8// 93AA
        .byte   $4C,$03,$04,$80,$80,$80,$00,$00// 93B2
        .byte   $00,$00,$12,$0E,$12,$11,$12,$03// 93BA
