.filenamespace bank3
//----------------------------------------------------------------------------
// Tape turbo and superturbo load/save
//----------------------------------------------------------------------------
// Pulse width coding with CIA timers, header 'RB', XOR checksum, and the boot code
// written into the tape header ($0351).
// ROM $89F9-$8D6C

tape_save_hdr:
        jmp     l8C70                   // 89F9
tape_save_cont:
        jmp     l8AFC                   // 89FC
tape_save:
        jmp     tape_save_main          // 89FF

// A = file type, X/Y = load address
tape_load:
        jmp     tape_load_main          // 8A02
tape_load_main:
        stx     $B4                     // 8A05
        sty     $B5                     // 8A07
        sta     $B0                     // 8A09
        tsx                             // 8A0B
        stx     $97                     // 8A0C
        ldx     #$0D                    // 8A0E
        sei                             // 8A10
l8A11:
        lda     $8B3B,x                 // 8A11
        sta     $0100,x                 // 8A14
        dex                             // 8A17
        bne     l8A11                   // 8A18
        lda     #$7F                    // 8A1A
        sta     CIA2_ICR                // 8A1C
        sta     CIA1_ICR                // 8A1F
        sta     CIA1_PRA                // 8A22
        lda     #$07                    // 8A25
        sta     $01                     // 8A27
        sta     $C0                     // 8A29
        lda     #$D0                    // 8A2B
        sta     CIA2_TBLO               // 8A2D
        inx                             // 8A30
        stx     CIA2_TBHI               // 8A31
        ldx     #$19                    // 8A34
        stx     CIA2_CRB                // 8A36
l8A39:
        jsr     tape_get_bit            // 8A39
        bcs     l8A39                   // 8A3C
        jsr     tape_get_byte           // 8A3E
        cmp     #$52                    // 8A41
        bne     l8A39                   // 8A43
        jsr     tape_get_byte           // 8A45
        cmp     #$42                    // 8A48
        bne     l8A39                   // 8A4A
        ldy     #$05                    // 8A4C
l8A4E:
        jsr     tape_get_byte           // 8A4E
        sta.abs $00AA,y                 // 8A51
        dey                             // 8A54
        bne     l8A4E                   // 8A55
        cmp     $B0                     // 8A57
        bne     l8A39                   // 8A59
        sty     $90                     // 8A5B
        jsr     tape_get_byte           // 8A5D
        sta     $B0                     // 8A60
        cmp     $B7                     // 8A62
        beq     l8A6A                   // 8A64
        cpy     $B7                     // 8A66
        bne     l8A39                   // 8A68
l8A6A:
        cpy     $B0                     // 8A6A
        beq     l8A7C                   // 8A6C
        jsr     tape_get_byte           // 8A6E
        cmp     ($BB),y                 // 8A71
        beq     l8A79                   // 8A73
        lda     $B7                     // 8A75
        bne     l8A39                   // 8A77
l8A79:
        iny                             // 8A79
        bne     l8A6A                   // 8A7A
l8A7C:
        jsr     tape_get_byte           // 8A7C
        jsr     $0101                   // 8A7F
        eor     $90                     // 8A82
        sta     $90                     // 8A84
        inc     $B4                     // 8A86
        bne     l8A8C                   // 8A88
        inc     $B5                     // 8A8A
l8A8C:
        inc     $AE                     // 8A8C
        bne     l8A7C                   // 8A8E
        inc     $AF                     // 8A90
        bne     l8A7C                   // 8A92
        jsr     tape_get_byte           // 8A94
        eor     $90                     // 8A97
        sta     $90                     // 8A99
        jmp     tape_done               // 8A9B
tape_get_byte:
        lda     #$80                    // 8A9E
        sta     $B6                     // 8AA0
l8AA2:
        jsr     tape_get_bit            // 8AA2
        ror     $B6                     // 8AA5
        bcc     l8AA2                   // 8AA7
        lda     $B6                     // 8AA9
        rts                             // 8AAB

// pulse length with CIA2 timer B; key pressed -> abort
tape_get_bit:
        lda     #$10                    // 8AAC
l8AAE:
        bit     CIA1_PRB                // 8AAE
        bpl     l8AC4                   // 8AB1
        bit     CIA1_ICR                // 8AB3
        beq     l8AAE                   // 8AB6
        lda     CIA2_ICR                // 8AB8
        stx     CIA2_CRB                // 8ABB
        lsr                             // 8ABE
        lsr                             // 8ABF
        inc     VIC_BORDER              // 8AC0
        rts                             // 8AC3
l8AC4:
        ldx     $97                     // 8AC4
        txs                             // 8AC6
        jmp     tape_done               // 8AC7
tape_save_main:
        jsr     tape_checksum           // 8ACA
        ldy     #$51                    // 8ACD
l8ACF:
        lda     $8C28,y                 // 8ACF
        sta.abs $00FF,y                 // 8AD2
        dey                             // 8AD5
        bne     l8ACF                   // 8AD6
        sty     $B7                     // 8AD8
        lda     $90                     // 8ADA
        sta     $AB                     // 8ADC
        jsr     tape_write_header       // 8ADE
        lda     #$D0                    // 8AE1
        bit     $BA                     // 8AE3
        bpl     l8AF4                   // 8AE5
        lda     #$11                    // 8AE7
        jsr     tape_put_byte           // 8AE9
        jsr     tape_put_byte           // 8AEC
        lda     #$05                    // 8AEF
        jmp     $0100                   // 8AF1
l8AF4:
        jsr     tape_put_byte           // 8AF4
        jsr     tape_put_byte           // 8AF7
        beq     l8B04                   // 8AFA
l8AFC:
        sta     $AB                     // 8AFC
        jsr     tape_checksum           // 8AFE
        jsr     tape_write_header       // 8B01
l8B04:
        jsr.abs $004E                   // 8B04
        jsr     tape_put_byte           // 8B07
        inc     $B4                     // 8B0A
        bne     l8B10                   // 8B0C
        inc     $B5                     // 8B0E
l8B10:
        inc     $AE                     // 8B10
        bne     l8B04                   // 8B12
        inc     $AF                     // 8B14
        bne     l8B04                   // 8B16
        lda     $90                     // 8B18
        jsr     tape_put_byte           // 8B1A
        jsr     tape_put_byte           // 8B1D
tape_done:
        lda     #$37                    // 8B20
        sta     $01                     // 8B22
        sta     $C0                     // 8B24
        clc                             // 8B26
        sei                             // 8B27
        lda     #$10                    // 8B28
        ora     VIC_CR1                 // 8B2A
        sta     VIC_CR1                 // 8B2D
        rts                             // 8B30
// ---- code copied to $004E before use (11 bytes) ----
rom_8B31:
        .pseudopc $004E {
        lda     #$04                    // 004E
        sta     $01                     // 0050
        lda     ($AC),y                 // 0052
        ldx     #$07                    // 0054
        stx     $01                     // 0056
        rts                             // 0058
        }
// ---- code copied to $0101 before use (13 bytes) ----
rom_8B3C:
        .pseudopc $0101 {
        ldy     #$04                    // 0101
        sty     $01                     // 0103
        ldy     #$00                    // 0105
        sta     ($B4),y                 // 0107
        ldy     #$07                    // 0109
        sty     $01                     // 010B
        rts                             // 010D
        }

// lead-in, $7F, 'RB', header bytes, file name
tape_write_header:
        lda     #$0B                    // 8B49
        sta     VIC_CR1                 // 8B4B
        lda     #$7F                    // 8B4E
        sta     CIA1_ICR                // 8B50
        lda     CIA1_ICR                // 8B53
        lda     #$07                    // 8B56
        sta     $01                     // 8B58
        sta     $C0                     // 8B5A
        lda     #$04                    // 8B5C
l8B5E:
        dey                             // 8B5E
        bne     l8B5E                   // 8B5F
        dex                             // 8B61
        bne     l8B5E                   // 8B62
        sbc     #$01                    // 8B64
        bne     l8B5E                   // 8B66
        lda     #$82                    // 8B68
        sty     CIA1_TBLO               // 8B6A
        sta     CIA1_TBHI               // 8B6D
        lda     #$19                    // 8B70
        sta     CIA1_CRB                // 8B72
l8B75:
        lda     #$FF                    // 8B75
        jsr     tape_put_byte           // 8B77
        dey                             // 8B7A
        bne     l8B75                   // 8B7B
        lda     #$7F                    // 8B7D
        jsr     tape_put_byte           // 8B7F
        lda     #$52                    // 8B82
        jsr     tape_put_byte           // 8B84
        lda     #$42                    // 8B87
        jsr     tape_put_byte           // 8B89
        ldy     #$05                    // 8B8C
l8B8E:
        lda.abs $00AA,y                 // 8B8E
        jsr     tape_put_byte           // 8B91
        dey                             // 8B94
        bne     l8B8E                   // 8B95
        lda     $B7                     // 8B97
        jsr     tape_put_byte           // 8B99
l8B9C:
        cpy     $B7                     // 8B9C
        beq     l8BA8                   // 8B9E
        lda     ($BB),y                 // 8BA0
        jsr     tape_put_byte           // 8BA2
        iny                             // 8BA5
        bne     l8B9C                   // 8BA6
l8BA8:
        ldy     #$00                    // 8BA8
        rts                             // 8BAA
tape_put_byte:
        sta     $B6                     // 8BAB
        ldx     #$08                    // 8BAD
l8BAF:
        lsr     $B6                     // 8BAF
l8BB1:
        lda     #$80                    // 8BB1
        bcc     l8BB6                   // 8BB3
        asl                             // 8BB5
l8BB6:
        sta     CIA1_TBLO               // 8BB6
        bcc     l8BBD                   // 8BB9
        ora     #$82                    // 8BBB
l8BBD:
        sta     CIA1_TBHI               // 8BBD
l8BC0:
        bit     CIA1_TBHI               // 8BC0
        bmi     l8BC0                   // 8BC3
        lda     #$19                    // 8BC5
        sta     CIA1_CRB                // 8BC7
        lda     $01                     // 8BCA
        eor     #$08                    // 8BCC
        sta     $01                     // 8BCE
        clc                             // 8BD0
        and     #$08                    // 8BD1
        bne     l8BB1                   // 8BD3
        dex                             // 8BD5
        stx     VIC_BORDER              // 8BD6
        bne     l8BAF                   // 8BD9
        rts                             // 8BDB
tape_checksum:
        sei                             // 8BDC
        txa                             // 8BDD
        pha                             // 8BDE
        tya                             // 8BDF
        pha                             // 8BE0
        ldy     #$0B                    // 8BE1
l8BE3:
        lda     $8B30,y                 // 8BE3
        sta.abs $004D,y                 // 8BE6
        dey                             // 8BE9
        bne     l8BE3                   // 8BEA
        lda     $AC                     // 8BEC
        sta     $B4                     // 8BEE
        lda     $AD                     // 8BF0
        sta     $B5                     // 8BF2
        ldy     #$00                    // 8BF4
        sty     $90                     // 8BF6
l8BF8:
        jsr.abs $004E                   // 8BF8
        eor     $90                     // 8BFB
        sta     $90                     // 8BFD
        jsr     $FCDB                   // 8BFF
        jsr     $FCD1                   // 8C02
        bcc     l8BF8                   // 8C05
        lda     #$B4                    // 8C07
        sta     $53                     // 8C09
        lda     $AE                     // 8C0B
        sec                             // 8C0D
        sbc     $B4                     // 8C0E
        eor     #$FF                    // 8C10
        sta     $AE                     // 8C12
        lda     $AF                     // 8C14
        sbc     $B5                     // 8C16
        eor     #$FF                    // 8C18
        sta     $AF                     // 8C1A
        inc     $AE                     // 8C1C
        bne     l8C22                   // 8C1E
        inc     $AF                     // 8C20
l8C22:
        pla                             // 8C22
        sta     $AD                     // 8C23
        pla                             // 8C25
        sta     $AC                     // 8C26
        rts                             // 8C28
// ---- code copied to $0100 before use (81 bytes) ----
rom_8C29:
        .pseudopc $0100 {
        sta     $01                     // 0100
r100_0102:
        dec     $01                     // 0102
        lda     ($B4),y                 // 0104
        inc     $01                     // 0106
        sta     $B6                     // 0108
        ldx     #$08                    // 010A
r100_010C:
        lsr     $B6                     // 010C
r100_010E:
        lda     #$40                    // 010E
        bcc     r100_0114               // 0110
        lda     #$FF                    // 0112
r100_0114:
        sta     CIA1_TBLO               // 0114
r100_0117:
        bit     CIA1_TBHI               // 0117
        bmi     r100_0117               // 011A
        lda     #$19                    // 011C
        sta     CIA1_CRB                // 011E
        lda     $01                     // 0121
        eor     #$08                    // 0123
        sta     $01                     // 0125
        clc                             // 0127
        and     #$08                    // 0128
        bne     r100_010E               // 012A
        dex                             // 012C
        stx     VIC_BORDER              // 012D
        bne     r100_010C               // 0130
        inc     $B4                     // 0132
        bne     r100_0138               // 0134
        inc     $B5                     // 0136
r100_0138:
        inc     $AE                     // 0138
        bne     r100_0102               // 013A
        inc     $AF                     // 013C
        bne     r100_0102               // 013E
        lda     #$37                    // 0140
        sta     $01                     // 0142
        jmp     $8B1D                   // 0144
.label l8C70 = rom_8C29 + 71// also called in place from ROM
        .byte   $20                     // 0147
        .byte   $D7                     // 0148
        .byte   $F7                     // 0149
        .byte   $A0                     // 014A
        .byte   $AE                     // 014B
.label l8C75 = rom_8C29 + 76// also called in place from ROM
        .byte   $B9                     // 014C
        .byte   $C2                     // 014D
        .byte   $8C                     // 014E
        .byte   $99                     // 014F
        .byte   $50                     // 0150
        }
        .byte   $03                     // 8C7A
        dey                             // 8C7B
        bne     l8C75                   // 8C7C
        ldy     #$0F                    // 8C7E
l8C80:
        lda     $8CAA,y                 // 8C80
        sta     ($C1),y                 // 8C83
        lda     ($BB),y                 // 8C85
        sta     $0341,y                 // 8C87
        dey                             // 8C8A
        bpl     l8C80                   // 8C8B
        lda     #$69                    // 8C8D
        jsr     $F869                   // 8C8F
        ldx     #$AF                    // 8C92
        ldy     #$8C                    // 8C94
        stx     $C1                     // 8C96
        sty     $C2                     // 8C98
        ldx     #$C3                    // 8C9A
        ldy     #$8C                    // 8C9C
        stx     $AE                     // 8C9E
        sty     $AF                     // 8CA0
        lda     #$14                    // 8CA2
        jsr     $F869                   // 8CA4
        jmp     tape_done               // 8CA7
        .byte   $03,$F0,$02,$04,$03     // 8CAA

// boot code written to tape; copies itself to $0351
tape_boot:
        sei                             // 8CAF
        jsr     $FD15                   // 8CB0
        jsr     b_initv                 // 8CB3
        lda     #$7F                    // 8CB6
        sta     CIA1_ICR                // 8CB8
        sei                             // 8CBB
        jmp     $0351                   // 8CBC
        .byte   $F0,$02,$F0,$02         // 8CBF
// ---- code copied to $0351 before use (170 bytes) ----
rom_8CC3:
        .pseudopc $0351 {
        lda     #$0B                    // 0351
        sta     VIC_CR1                 // 0353
        lda     #$05                    // 0356
        sta     $01                     // 0358
        sta     $C0                     // 035A
r351a_035C:
        dey                             // 035C
        bne     r351a_035C              // 035D
        dex                             // 035F
        bne     r351a_035C              // 0360
        lda     #$D0                    // 0362
        iny                             // 0364
        sta     CIA2_TBLO               // 0365
        sty     CIA2_TBHI               // 0368
        ldx     #$19                    // 036B
        stx     CIA2_CRB                // 036D
        lda     CIA1_ICR                // 0370
        lda     CIA2_ICR                // 0373
r351a_0376:
        jsr     r351a_03E8              // 0376
        bcs     r351a_0376              // 0379
        jsr     r351a_03DA              // 037B
        cmp     #$52                    // 037E
        bne     r351a_0376              // 0380
        jsr     r351a_03DA              // 0382
        cmp     #$42                    // 0385
        bne     r351a_0376              // 0387
        ldy     #$05                    // 0389
r351a_038B:
        jsr     r351a_03DA              // 038B
        sta.abs $00AA,y                 // 038E
        dey                             // 0391
        bne     r351a_038B              // 0392
        sty     $90                     // 0394
        jsr     r351a_03DA              // 0396
        jsr     r351a_03DA              // 0399
        sta     CIA2_TBLO               // 039C
        jsr     r351a_03DA              // 039F
r351a_03A2:
        jsr     r351a_03DA              // 03A2
        dec     $01                     // 03A5
        sta     ($AC),y                 // 03A7
        eor     $90                     // 03A9
        sta     $90                     // 03AB
        inc     $01                     // 03AD
        inc     $AC                     // 03AF
        bne     r351a_03B5              // 03B1
        inc     $AD                     // 03B3
r351a_03B5:
        inc     $AE                     // 03B5
        bne     r351a_03A2              // 03B7
        inc     $AF                     // 03B9
        bne     r351a_03A2              // 03BB
        lda     #$37                    // 03BD
        sta     $01                     // 03BF
        sta     $C0                     // 03C1
        lda     #$1B                    // 03C3
        sta     VIC_CR1                 // 03C5
        jsr     IOINIT                  // 03C8
        lda     $AB                     // 03CB
        eor     $90                     // 03CD
        cli                             // 03CF
        beq     r351a_03D7              // 03D0
        ldx     #$1D                    // 03D2
        jmp     b_error                 // 03D4
r351a_03D7:
        jmp     $E37B                   // 03D7
r351a_03DA:
        lda     #$80                    // 03DA
        sta     $B6                     // 03DC
r351a_03DE:
        jsr     r351a_03E8              // 03DE
        ror     $B6                     // 03E1
        bcc     r351a_03DE              // 03E3
        lda     $B6                     // 03E5
        rts                             // 03E7
r351a_03E8:
        lda     #$10                    // 03E8
        bit     CIA1_ICR                // 03EA
        beq     r351a_03E8              // 03ED
        lda     CIA2_ICR                // 03EF
        stx     CIA2_CRB                // 03F2
        lsr                             // 03F5
        lsr                             // 03F6
        inc     VIC_BORDER              // 03F7
        rts                             // 03FA
        }
