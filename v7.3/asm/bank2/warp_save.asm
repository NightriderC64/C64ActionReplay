.filenamespace bank2
//----------------------------------------------------------------------------
// WARP save, C64 side
//----------------------------------------------------------------------------
// Encodes 240 bytes per sector into 320 6-bit symbols (GCR like table) and sends them.
// ROM $8F3E-$9114


// send header page, then the encoded sectors track by track
warp_save:
        ldx     #$BA                    // 8F3E
        txs                             // 8F40
        jsr     tx_page                 // 8F41
        lda     $0200                   // 8F44
        sta     $12                     // 8F47
        jsr     rx_byte                 // 8F49
        bpl     l8F52                   // 8F4C

// ST=$55 (FULL)
save_full:
        lda     #$55                    // 8F4E
        bne     save_exit               // 8F50
l8F52:
        sta     $10                     // 8F52
        jsr     rx_byte                 // 8F54
        sta     $0F                     // 8F57
        lda     $AC                     // 8F59
        sta     $0C                     // 8F5B
        lda     $AD                     // 8F5D
        sta     $0D                     // 8F5F
        jsr     warp_track_init         // 8F61
        bne     l8F69                   // 8F64
l8F66:
        jsr     warp_next_addr          // 8F66
l8F69:
        jsr     hook_rts                // 8F69
        jsr     warp_send_sector        // 8F6C
        dec     $12                     // 8F6F
        bne     l8F66                   // 8F71
        lda     #$00                    // 8F73

// ST=A, screen restore, dsk_leave
save_exit:
        sta     $90                     // 8F75
        jsr     scr_cfg                 // 8F77
        bne     l8F84                   // 8F7A
        jsr     scr_blank               // 8F7C
        jsr     bank_call               // 8F7F
        .word   bank0.e801E             // 8F82 -> bank 0
l8F84:
        jmp     dsk_leave               // 8F84

// check the screen setting (bank 0 $9F00 == 'A')
scr_cfg:
        ldx     #>cram_io2              // 8F87
        ldy     #$00                    // 8F89
        jsr     io2_bank_saving         // 8F8B
        cmp     #$41                    // 8F8E
        rts                             // 8F90

// bank 0 $8012: screen handling around the transfer
scr_blank:
        lda     #$04                    // 8F91
        ldy     #>(CRAM+$0400)          // 8F93
        ldx     #$06                    // 8F95
        jsr     bank_call               // 8F97
        .word   bank0.e8012             // 8F9A -> bank 0
        rts                             // 8F9C

// memory address of the next sector in disk order (interleave 2)
warp_next_addr:
        ldy     $11                     // 8F9D
        tya                             // 8F9F
        dey                             // 8FA0
        clc                             // 8FA1
        adc     $0F                     // 8FA2
        cmp     $13                     // 8FA4
        bcc     l8FB9                   // 8FA6
        cpy     #$01                    // 8FA8
        bne     l8FB2                   // 8FAA
        and     #$01                    // 8FAC
        eor     #$01                    // 8FAE
        bpl     l8FB9                   // 8FB0
l8FB2:
        ldx     $14                     // 8FB2
        inc     $14                     // 8FB4
        lda     d_warp_start+4,x        // 8FB6
l8FB9:
        sta     $0F                     // 8FB9
        bne     l8FDD                   // 8FBB
l8FBD:
        inc     $10                     // 8FBD
        lda     $10                     // 8FBF
        cmp     #$12                    // 8FC1
        beq     l8FBD                   // 8FC3
        lda     $AC                     // 8FC5
        ldx     $AD                     // 8FC7
        cpy     #$01                    // 8FC9
        bne     l8FD2                   // 8FCB
        jsr     s8FFB                   // 8FCD
        beq     l8FD7                   // 8FD0
l8FD2:
        ldy     $13                     // 8FD2
        jsr     s8FF7                   // 8FD4
l8FD7:
        sta     $0C                     // 8FD7
        stx     $0D                     // 8FD9
        beq     warp_track_init         // 8FDB
l8FDD:
        ldx     $AD                     // 8FDD
        lda     $AC                     // 8FDF
        cpy     #$01                    // 8FE1
        beq     s8FFB                   // 8FE3
        lda     $0F                     // 8FE5
        lsr                             // 8FE7
        bcc     l8FF6                   // 8FE8
        adc     #$08                    // 8FEA
        ldx     $13                     // 8FEC
        cpx     #$13                    // 8FEE
        adc     #$00                    // 8FF0
        cpx     #$15                    // 8FF2
        adc     #$00                    // 8FF4
l8FF6:
        tay                             // 8FF6
s8FF7:
        ldx     $0D                     // 8FF7
        lda     $0C                     // 8FF9
s8FFB:
        clc                             // 8FFB
        adc     #$F0                    // 8FFC
        bcc     l9001                   // 8FFE
        inx                             // 9000
l9001:
        dey                             // 9001
        bne     s8FFB                   // 9002
        sta     $AC                     // 9004
        stx     $AD                     // 9006
        rts                             // 9008

// sectors per track for track $10 -> $13
zone_sectors:
        ldx     $10                     // 9009
        lda     #$00                    // 900B
        cpx     #$12                    // 900D
        adc     #$00                    // 900F
        cpx     #$19                    // 9011
        adc     #$00                    // 9013
        cpx     #$1F                    // 9015
        adc     #$00                    // 9017
        tax                             // 9019
        lda     d_zone_secs,x           // 901A
        sta     $13                     // 901D
        rts                             // 901F
warp_track_init:
        jsr     zone_sectors            // 9020
        ldx     $0F                     // 9023
        bne     l9030                   // 9025
        cmp     $12                     // 9027
        lda     d_warp_start,x          // 9029
        ldx     #$07                    // 902C
        bcc     l9032                   // 902E
l9030:
        ldx     #$02                    // 9030
l9032:
        sta     $14                     // 9032
        stx     $11                     // 9034
        rts                             // 9036

// 21, 19, 18, 17
d_zone_secs:
        .byte   $15,$13,$12,$11         // 9037
d_warp_start:
        .byte   $00,$07,$0E,$15,$01,$02,$03,$04// 903B
        .byte   $05,$06,$00,$02,$04,$06,$01,$03// 9043
        .byte   $05,$00,$03,$06,$02,$05,$01,$04// 904B
        .byte   $00,$04,$01,$05,$02,$06,$03,$00// 9053

// encode 240 bytes ($29-$2B, 3 at a time) into 320 symbols and send
warp_send_sector:
        ldy     #$00                    // 905B
        sty     $22                     // 905D
        sty     $15                     // 905F
        sty     $2C                     // 9061
        iny                             // 9063
        sty     $23                     // 9064
        lda     #$50                    // 9066
        sta     $2E                     // 9068
        ldy     #$BE                    // 906A
        sty     $2D                     // 906C
l906E:
        ldy     $2C                     // 906E
        jmp     $0100                   // 9070
l9073:
        iny                             // 9073
        sty     $2C                     // 9074
        ldy     $2D                     // 9076
        lda     $29                     // 9078
        jsr     warp_put6               // 907A
        lda     $2A                     // 907D
        asl     $29                     // 907F
        rol                             // 9081
        asl     $29                     // 9082
        rol                             // 9084
        jsr     warp_put6               // 9085
        lda     $2A                     // 9088
        lsr     $2B                     // 908A
        ror                             // 908C
        lsr     $2B                     // 908D
        ror                             // 908F
        lsr                             // 9090
        lsr                             // 9091
        jsr     warp_put6               // 9092
        lda     $2B                     // 9095
        jsr     warp_put6               // 9097
        sty     $2D                     // 909A
        dec     $2E                     // 909C
        bne     l906E                   // 909E
        ldx     $15                     // 90A0
        lda     d_warp_gcr,x            // 90A2
        sta     ($22),y                 // 90A5
        iny                             // 90A7
        sta     ($22),y                 // 90A8
        lda     $0F                     // 90AA
        sta     $01BB                   // 90AC
        lda     $10                     // 90AF
        sta     $01BC                   // 90B1
        ldy     #$01                    // 90B4
        sty     $23                     // 90B6
        ldy     #$BB                    // 90B8
        jsr     l8244                   // 90BA
        inc     $23                     // 90BD
        jmp     tx_page                 // 90BF

// XOR chain + 6-bit -> disk byte table
warp_put6:
        and     #$3F                    // 90C2
        tax                             // 90C4
        eor     $15                     // 90C5
        stx     $15                     // 90C7
        tax                             // 90C9
        lda     d_warp_gcr,x            // 90CA
        sta     ($22),y                 // 90CD
        iny                             // 90CF
        bne     l90D4                   // 90D0
        inc     $23                     // 90D2
l90D4:
        rts                             // 90D4

// 64 entry 6-bit -> 8-bit code table
d_warp_gcr:
        .byte   $49,$56,$4B,$5A,$99,$AA,$9B,$AD// 90D5
        .byte   $4E,$5D,$53,$65,$9E,$B2,$A6,$B5// 90DD
        .byte   $69,$76,$6B,$7A,$B9,$CE,$BB,$D3// 90E5
        .byte   $6E,$92,$73,$95,$C9,$D6,$CB,$DA// 90ED
        .byte   $4A,$59,$4D,$5B,$9A,$AB,$9D,$AE// 90F5
        .byte   $52,$5E,$55,$66,$A5,$B3,$A9,$B6// 90FD
        .byte   $6A,$79,$6D,$7B,$BA,$D2,$BD,$D5// 9105
        .byte   $72,$93,$75,$96,$CA,$D9,$CD,$DB// 910D
