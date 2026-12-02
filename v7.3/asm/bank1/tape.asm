.filenamespace bank1
//----------------------------------------------------------------------------
// Tape turbo load/save
//----------------------------------------------------------------------------
// tape_load copies its first part to $0100 and runs it from there.
// ROM $89EC-$8C5C

tape_load:
        ldy     #$50                    // 89EC
l89EE:
        lda     tape_load_code,y        // 89EE
        sta     $0100,y                 // 89F1
        dey                             // 89F4
        bpl     l89EE                   // 89F5
        jmp     $0100                   // 89F7

// copied to $0100
tape_load_code:
        lda     io2_cfg_tab+5+IO2       // 89FA
        pha                             // 89FD
        sei                             // 89FE
        lda     io2_cfg_tab+6+IO2       // 89FF
        sta     AR_CTRL                 // 8A02
        lda     #>(io2_load+IO2)        // 8A05
        sta     CRAM+$0331              // 8A07 saved LOAD vector
        sta     CRAM+$0333              // 8A0A saved SAVE vector
        tay                             // 8A0D
        txa                             // 8A0E
        clc                             // 8A0F
        adc     #<(io2_load+IO2)        // 8A10
        sta     CRAM+$0330              // 8A12
        txa                             // 8A15
        clc                             // 8A16
        adc     #<(io2_save+IO2)        // 8A17
        sta     CRAM+$0332              // 8A19
        lda     #<(io2_stop+IO2)        // 8A1C
        cpx     #$02                    // 8A1E
        beq     l8A29                   // 8A20
        lda     #$ED                    // 8A22
        ldy     #$F6                    // 8A24
        dex                             // 8A26
        bne     l8A2F                   // 8A27
l8A29:
        sta     CRAM+$0328              // 8A29 saved STOP vector
        sty     CRAM+$0329              // 8A2C
l8A2F:
        ldx     #$07                    // 8A2F
l8A31:
        lda     bank0.io2_signature+ULTIMAX,x// 8A31 "ACTREP40" of bank 0 (ultimax, $DE00=$23)
        sta     cram_io2+$F8,x          // 8A34
        dex                             // 8A37
        bpl     l8A31                   // 8A38
        pla                             // 8A3A
        sta     cram_cfg                // 8A3B
        sta     $08EB                   // 8A3E
        sta     AR_CTRL                 // 8A41
        rts                             // 8A44
e8A45:
        php                             // 8A45
        bcc     l8A58                   // 8A46
        lda     $0331                   // 8A48
        cmp     #>(io2_load+IO2)        // 8A4B
        bne     l8A6B                   // 8A4D
        lda     $0330                   // 8A4F
        sec                             // 8A52
        sbc     #<(io2_load+IO2)        // 8A53
        jmp     l8A5E                   // 8A55
l8A58:
        lda     $0332                   // 8A58
        sec                             // 8A5B
        sbc     #<(io2_save+IO2)        // 8A5C
l8A5E:
        clc                             // 8A5E
        adc     #$05                    // 8A5F
        cmp     #$0A                    // 8A61
        bcs     l8A6B                   // 8A63
        cmp     #$06                    // 8A65
        bcc     l8A6B                   // 8A67
        sta     $BA                     // 8A69
l8A6B:
        lda     $BA                     // 8A6B
        cmp     #$08                    // 8A6D
        bcs     l8A78                   // 8A6F
        jsr     set_device              // 8A71
        plp                             // 8A74
        jmp     l9F71+$4000             // 8A75
l8A78:
        plp                             // 8A78
        lda     $95                     // 8A79
        pha                             // 8A7B
        lda     $93                     // 8A7C
        bcc     l8AA4                   // 8A7E
        jsr     bank_call+2             // 8A80
        .word   bank2.jt_load           // 8A83 -> bank 2: jt_load
        php                             // 8A85
        lda     $90                     // 8A86
        cmp     #$FF                    // 8A88
        beq     l8A90                   // 8A8A
        plp                             // 8A8C
        jmp     l9F62+$4000             // 8A8D
l8A90:
        plp                             // 8A90
        jsr     UNTLK                   // 8A91
        jsr     k_closeser              // 8A94
        pla                             // 8A97
        tax                             // 8A98
        lda     #$F4                    // 8A99
        pha                             // 8A9B
        lda     #$A6                    // 8A9C
        pha                             // 8A9E
        txa                             // 8A9F
        pha                             // 8AA0
        jmp     l9F62+$4000             // 8AA1
l8AA4:
        jsr     bank_call+2             // 8AA4
        .word   bank2.jt_save           // 8AA7 -> bank 2: jt_save
        jmp     l9F62+$4000             // 8AA9
tape_save_main:
        sei                             // 8AAC
        jsr     k_ptr_start             // 8AAD
l8AB0:
        lda     $0315                   // 8AB0
        cmp     #$FC                    // 8AB3
        bcc     l8ABA                   // 8AB5
        jmp     l8BC0                   // 8AB7
l8ABA:
        lda     #$07                    // 8ABA
        sta     CIA2_TBLO               // 8ABC
        ldx     #$01                    // 8ABF
l8AC1:
        jsr     s8B3B                   // 8AC1
        rol     $BD                     // 8AC4
        lda     $BD                     // 8AC6
        cmp     #$02                    // 8AC8
        bne     l8AC1                   // 8ACA
        ldy     #$09                    // 8ACC
l8ACE:
        jsr     s8B2D                   // 8ACE
        cmp     #$02                    // 8AD1
        beq     l8ACE                   // 8AD3
l8AD5:
        cpy     $BD                     // 8AD5
        bne     l8AC1                   // 8AD7
        jsr     s8B2D                   // 8AD9
        dey                             // 8ADC
        bne     l8AD5                   // 8ADD
        sta     $AB                     // 8ADF
        sty     $90                     // 8AE1
l8AE3:
        jsr     s8B2D                   // 8AE3
        cpy     $93                     // 8AE6
        beq     l8AF2                   // 8AE8
        eor     ($AC),y                 // 8AEA
        beq     l8AF8                   // 8AEC
        lda     #$30                    // 8AEE
        bne     l8AF6                   // 8AF0
l8AF2:
        sta     ($AC),y                 // 8AF2
        eor     $90                     // 8AF4
l8AF6:
        sta     $90                     // 8AF6
l8AF8:
        jsr     $FCDB                   // 8AF8
        jsr     $FCD1                   // 8AFB
        bcc     l8AE3                   // 8AFE
        jsr     s8B2D                   // 8B00
        ldx     $93                     // 8B03
        bne     l8B0F                   // 8B05
        eor     $90                     // 8B07
        beq     l8B0D                   // 8B09
        lda     #$FF                    // 8B0B
l8B0D:
        sta     $90                     // 8B0D
l8B0F:
        lda     $AF                     // 8B0F
        cmp     #$03                    // 8B11
        bne     l8B2A                   // 8B13
        cpy     $AB                     // 8B15
        beq     l8AB0                   // 8B17
        sty     $90                     // 8B19
l8B1B:
        ldx     #$04                    // 8B1B
l8B1D:
        lda     $033B,x                 // 8B1D
        sta     $033C,x                 // 8B20
        dex                             // 8B23
        bne     l8B1D                   // 8B24
        inx                             // 8B26
        stx     $033C                   // 8B27
l8B2A:
        jmp     l8C08                   // 8B2A
s8B2D:
        lda     #$01                    // 8B2D
        sta     $BD                     // 8B2F
l8B31:
        jsr     s8B3B                   // 8B31
        rol     $BD                     // 8B34
        bcc     l8B31                   // 8B36
        lda     $BD                     // 8B38
        rts                             // 8B3A
s8B3B:
        lda     #$10                    // 8B3B
l8B3D:
        bit     CIA1_ICR                // 8B3D
        beq     l8B3D                   // 8B40
        lda     CIA2_ICR                // 8B42
        stx     CIA2_TBHI               // 8B45
        pha                             // 8B48
        lda     #$19                    // 8B49
        sta     CIA2_CRB                // 8B4B
        pla                             // 8B4E
        sta     SID_VOL                 // 8B4F
        sta     VIC_BORDER              // 8B52
        lsr                             // 8B55
        lsr                             // 8B56
        rts                             // 8B57
e8B58:
        sta     $01                     // 8B58
        lda     ($AC),y                 // 8B5A
        ldy     #$0F                    // 8B5C
        sty     $01                     // 8B5E
        jmp     s8B73                   // 8B60
s8B63:
        dex                             // 8B63
        bne     s8B63                   // 8B64
        bcc     l8B6D                   // 8B66
        ldx     #$0B                    // 8B68
l8B6A:
        dex                             // 8B6A
        bne     l8B6A                   // 8B6B
l8B6D:
        sta     $01                     // 8B6D
        sta     SID_VOL                 // 8B6F
        rts                             // 8B72
s8B73:
        sta     $BD                     // 8B73
        eor     $D7                     // 8B75
        sta     $D7                     // 8B77
        lda     #$08                    // 8B79
        sta     $A3                     // 8B7B
l8B7D:
        asl     $BD                     // 8B7D
        lda     $01                     // 8B7F
        and     #$F7                    // 8B81
        jsr     s8B63                   // 8B83
        ldx     #$11                    // 8B86
        nop                             // 8B88
        ora     #$08                    // 8B89
        jsr     s8B63                   // 8B8B
        rol                             // 8B8E
        sta     VIC_BORDER              // 8B8F
        ldx     #$0E                    // 8B92
        dec     $A3                     // 8B94
        bne     l8B7D                   // 8B96
        rts                             // 8B98
s8B99:
        sta     $AB                     // 8B99
        ldy     #$00                    // 8B9B
l8B9D:
        lda     #$02                    // 8B9D
        jsr     s8B73                   // 8B9F
        ldx     #$07                    // 8BA2
        dey                             // 8BA4
        cpy     #$09                    // 8BA5
        bne     l8B9D                   // 8BA7
        ldx     #$05                    // 8BA9
        dec     $AB                     // 8BAB
        bne     l8B9D                   // 8BAD
l8BAF:
        tya                             // 8BAF
        jsr     s8B73                   // 8BB0
        ldx     #$07                    // 8BB3
        dey                             // 8BB5
        bne     l8BAF                   // 8BB6
        dex                             // 8BB8
        dex                             // 8BB9
        rts                             // 8BBA
e8BBB:
        nop                             // 8BBB
        nop                             // 8BBC
        nop                             // 8BBD
        nop                             // 8BBE
        nop                             // 8BBF
l8BC0:
        ldx     #$0B                    // 8BC0
l8BC2:
        lda     e8B58-1,x               // 8BC2
        sta     $0100,x                 // 8BC5
        dex                             // 8BC8
        bne     l8BC2                   // 8BC9
        lda     $AB                     // 8BCB
        cmp     #$69                    // 8BCD
        bne     l8BF1                   // 8BCF
        ldy     #$00                    // 8BD1
l8BD3:
        lda     $033D,y                 // 8BD3
        sta     $033C,y                 // 8BD6
        iny                             // 8BD9
        cpy     #$04                    // 8BDA
        bne     l8BD3                   // 8BDC
        lda     #$05                    // 8BDE
        jsr     s8B99                   // 8BE0
        lda     #$01                    // 8BE3
        jsr     s8B73                   // 8BE5
        jsr     s9D00                   // 8BE8
        jsr     s8B73                   // 8BEB
        jmp     l8B1B                   // 8BEE
l8BF1:
        lda     #$02                    // 8BF1
        jsr     s8B99                   // 8BF3
        tya                             // 8BF6
        jsr     s8B73                   // 8BF7
        jsr     s9D00                   // 8BFA
l8BFD:
        lda     $D7                     // 8BFD
        jsr     s8B73                   // 8BFF
        ldx     #$07                    // 8C02
        dey                             // 8C04
        bne     l8BFD                   // 8C05
        nop                             // 8C07
l8C08:
        jsr     k_ptr_start             // 8C08
        jmp     $FC93                   // 8C0B
        .byte   $EA,$EA,$EA             // 8C0E
tape_save:
        lda     $BA                     // 8C11
        jsr     s8409                   // 8C13
        jsr     $F838                   // 8C16
        bcs     l8C25                   // 8C19
        jsr     bank_call+1             // 8C1B
        .word   x8C26                   // 8C1E
        jsr     bank_call+1             // 8C20
        .word   $F67A                   // 8C23
l8C25:
        rts                             // 8C25
x8C26:
        lda     $C2                     // 8C26
        pha                             // 8C28
        lda     $C1                     // 8C29
        pha                             // 8C2B
        lda     $AF                     // 8C2C
        pha                             // 8C2E
        lda     $AE                     // 8C2F
        pha                             // 8C31
        sec                             // 8C32
        sbc     $C1                     // 8C33
        ldx     $C3                     // 8C35
        stx     $C1                     // 8C37
        tax                             // 8C39
        lda     $AF                     // 8C3A
        sbc     $C2                     // 8C3C
        ldy     $C4                     // 8C3E
        sty     $C2                     // 8C40
        tay                             // 8C42
        txa                             // 8C43
        clc                             // 8C44
        adc     $C1                     // 8C45
        sta     $AE                     // 8C47
        tya                             // 8C49
        adc     $C2                     // 8C4A
        sta     $AF                     // 8C4C
        ldx     #$03                    // 8C4E
        lda     $B9                     // 8C50
        and     #$01                    // 8C52
        bne     l8C58                   // 8C54
        ldx     #$01                    // 8C56
l8C58:
        stx     $9E                     // 8C58
        jmp     $F77D                   // 8C5A
