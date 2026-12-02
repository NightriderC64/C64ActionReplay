.filenamespace bank0
//----------------------------------------------------------------------------
// Freeze: save zero page, stack, CPU, CIA and VIC state
//----------------------------------------------------------------------------
// ROM $8C37-$8E9F

freeze_save:
        ldx     #$00                    // 8C37
l8C39:
        lda     $00,x                   // 8C39
        sta     CRAM,x                  // 8C3B zero page -> cart RAM
        lda     $0100,x                 // 8C3E
        sta     CRAM+$0100,x            // 8C41
        cpx     #$F7                    // 8C44
        bcs     l8C4E                   // 8C46
        lda     io2_signature+ULTIMAX,x // 8C48 ROM I/O-2 page (ultimax) -> cart RAM
        sta     cram_io2,x              // 8C4B
l8C4E:
        cpx     #$02                    // 8C4E
        bcc     l8C56                   // 8C50
        lda     #$00                    // 8C52
        sta     $00,x                   // 8C54
l8C56:
        inx                             // 8C56
        bne     l8C39                   // 8C57
        pla                             // 8C59
        sta     $EC                     // 8C5A
        pla                             // 8C5C
        sta     $E7                     // 8C5D
        pla                             // 8C5F
        sta     $E8                     // 8C60
        pla                             // 8C62
        sta     $E5                     // 8C63
        pla                             // 8C65
        sta     $E4                     // 8C66
        pla                             // 8C68
        sta     $CF                     // 8C69
        pla                             // 8C6B
        sta     $CE                     // 8C6C
        pla                             // 8C6E
        sta     $DF                     // 8C6F
        pla                             // 8C71
        sta     $DE                     // 8C72
        tsx                             // 8C74
        stx     $6C                     // 8C75
        pla                             // 8C77
        sta     $E3                     // 8C78
        pla                             // 8C7A
        sta     $E2                     // 8C7B
        pla                             // 8C7D
        sta     $E1                     // 8C7E
        pla                             // 8C80
        sta     $E0                     // 8C81
        tsx                             // 8C83
        stx     $E6                     // 8C84
        ldx     #$FB                    // 8C86
        txs                             // 8C88
        ldy     io2_cfg_tab+7+ULTIMAX   // 8C89
        ldx     #$07                    // 8C8C
l8C8E:
        lda     cram_io2+$F8,x          // 8C8E
        cmp     io2_signature+ULTIMAX,x // 8C91
        bne     l8CA1                   // 8C94
        dex                             // 8C96
        bpl     l8C8E                   // 8C97
        ldy     cram_cfg                // 8C99
        bne     l8CA1                   // 8C9C
        ldy     #$0A                    // 8C9E
        nop                             // 8CA0
l8CA1:
        lda     $0331                   // 8CA1
        ora     $0333                   // 8CA4
        cmp     #>(bank1.io2_load+IO2)  // 8CA7 LOAD/SAVE vectors in I/O-2?
        bne     l8CAD                   // 8CA9
        bit     $0A                     // 8CAB
l8CAD:
        sty     $EB                     // 8CAD
        lda     #>(e8CBF-1)             // 8CAF
        pha                             // 8CB1
        lda     #<(e8CBF-1)             // 8CB2
        pha                             // 8CB4
        lda     #$02                    // 8CB5
        ldy     #>(CRAM+$0200)          // 8CB7 $0200-$09FF <-> CRAM
        ldx     #$08                    // 8CB9
        jmp     io2_copy_write          // 8CBB
        .byte   $EA                     // 8CBE
e8CBF:
        ldx     #<nmi_cia2              // 8CBF
        ldy     #>nmi_cia2              // 8CC1
        stx     $0318                   // 8CC3
        sty     $0319                   // 8CC6
        ldx     #$2F                    // 8CC9
l8CCB:
        lda     $CFFF,x                 // 8CCB
        sta     $8F,x                   // 8CCE
        dex                             // 8CD0
        bne     l8CCB                   // 8CD1
        lda     $AA                     // 8CD3
        sta     $8C                     // 8CD5
        stx     VIC_IRQEN               // 8CD7
        stx     $A1                     // 8CDA
        stx     $A2                     // 8CDC
l8CDE:
        ldy     #$00                    // 8CDE
        lda     VIC_IRQ                 // 8CE0
        sta     VIC_IRQ                 // 8CE3
l8CE6:
        lda     VIC_IRQ                 // 8CE6
        lsr                             // 8CE9
        bcs     l8CFF                   // 8CEA
        dex                             // 8CEC
        bne     l8CE6                   // 8CED
        dey                             // 8CEF
        bne     l8CE6                   // 8CF0
        lda     VIC_CR1                 // 8CF2
        and     #$7F                    // 8CF5
        sta     VIC_CR1                 // 8CF7
        sec                             // 8CFA
        ror     $A1                     // 8CFB
        bne     l8CDE                   // 8CFD
l8CFF:
        ldx     VIC_RASTER              // 8CFF
        lda     VIC_CR1                 // 8D02
        ora     $A1                     // 8D05
        sta     $A1                     // 8D07
        stx     $A2                     // 8D09
        ldx     #$0C                    // 8D0B
l8D0D:
        lda     CIA1_PRA,x              // 8D0D
        sta     $C0,x                   // 8D10
        lda     CIA2_PRA,x              // 8D12
        sta     $D0,x                   // 8D15
        dex                             // 8D17
        bpl     l8D0D                   // 8D18
        lda     $DC0B                   // 8D1A
        lda     $DD0B                   // 8D1D
        stx     CIA1_DDRB               // 8D20
        lda     CIA1_PRB                // 8D23
        sta     $C1                     // 8D26
        stx     CIA2_DDRB               // 8D28
        lda     CIA2_PRB                // 8D2B
        sta     $D1                     // 8D2E
        jsr     s8DF0                   // 8D30
        sei                             // 8D33
        lda     #$10                    // 8D34
        sta     CIA1_CRA                // 8D36
        sta     CIA1_CRB                // 8D39
        sta     CIA2_CRA                // 8D3C
        sta     CIA2_CRB                // 8D3F
        ldx     #$03                    // 8D42
l8D44:
        lda     $C4,x                   // 8D44
        sta     $37,x                   // 8D46
        lda     CIA1_TALO,x             // 8D48
        sta     $C4,x                   // 8D4B
        lda     $D4,x                   // 8D4D
        sta     $33,x                   // 8D4F
        lda     CIA2_TALO,x             // 8D51
        sta     $D4,x                   // 8D54
        dex                             // 8D56
        bpl     l8D44                   // 8D57
        ldx     #$02                    // 8D59
        ldy     #$01                    // 8D5B
l8D5D:
        lda     #$80                    // 8D5D
        sta     CIA1_TALO,x             // 8D5F
        lda     #$00                    // 8D62
        sta     CIA1_TAHI,x             // 8D64
        lda     CIA1_ICR                // 8D67
        lda     #$19                    // 8D6A
        sta     CIA1_CRA,y              // 8D6C
l8D6F:
        lda     CIA1_ICR                // 8D6F
        bpl     l8D7A                   // 8D72
        and     #$83                    // 8D74
        ora     $CD                     // 8D76
        sta     $CD                     // 8D78
l8D7A:
        dec     $FF                     // 8D7A
        bne     l8D6F                   // 8D7C
        lda     #$08                    // 8D7E
        sta     CIA1_CRA,y              // 8D80
        dex                             // 8D83
        dex                             // 8D84
        dey                             // 8D85
        bpl     l8D5D                   // 8D86
        ldx     #$02                    // 8D88
        ldy     #$01                    // 8D8A
l8D8C:
        lda     #$80                    // 8D8C
        sta     CIA2_TALO,x             // 8D8E
        lda     #$00                    // 8D91
        sta     CIA2_TAHI,x             // 8D93
        lda     CIA2_ICR                // 8D96
        lda     #$19                    // 8D99
        sta     CIA2_CRA,y              // 8D9B
l8D9E:
        dec     $FF                     // 8D9E
        nop                             // 8DA0
        bne     l8D9E                   // 8DA1
        lda     #$08                    // 8DA3
        sta     CIA2_CRA,y              // 8DA5
        dex                             // 8DA8
        dex                             // 8DA9
        dey                             // 8DAA
        bpl     l8D8C                   // 8DAB
        ldx     #$7F                    // 8DAD
        stx     CIA2_ICR                // 8DAF
        stx     CIA1_ICR                // 8DB2
        lda     $CD                     // 8DB5
        bmi     l8DBB                   // 8DB7
        stx     $CD                     // 8DB9
l8DBB:
        lda     $DD                     // 8DBB
        bmi     l8DC1                   // 8DBD
        stx     $DD                     // 8DBF
l8DC1:
        lda     cart_vectors+2          // 8DC1
        sta     $7E                     // 8DC4
        lda     cart_vectors+3          // 8DC6
        sta     $7F                     // 8DC9
        lda     #$0A                    // 8DCB
        sta     $78                     // 8DCD
        jsr     l8DE9                   // 8DCF
        ldx     #$06                    // 8DD2
l8DD4:
        dec     $2C,x                   // 8DD4
        dex                             // 8DD6
        bne     l8DD4                   // 8DD7
        txa                             // 8DD9
        inx                             // 8DDA
        ldy     #$08                    // 8DDB
        jsr     e8015                   // 8DDD
        jsr     e804E                   // 8DE0
        jsr     s8876                   // 8DE3
        jmp     (cart_vectors+2)        // 8DE6
l8DE9:
        ldy     #$08                    // 8DE9
        ldx     #>cram_io2              // 8DEB
        jmp     l9FAE                   // 8DED
s8DF0:
        lda     $D0                     // 8DF0
        and     #$03                    // 8DF2
        sta     $70                     // 8DF4
        tax                             // 8DF6
        lda     l8E41+2,x               // 8DF7
        sta     $71                     // 8DFA
        lda     $A8                     // 8DFC
        tay                             // 8DFE
        and     #$0E                    // 8DFF
        asl                             // 8E01
        asl                             // 8E02
        ora     $71                     // 8E03
        sta     $74                     // 8E05
        tya                             // 8E07
        and     #$F0                    // 8E08
        lsr                             // 8E0A
        lsr                             // 8E0B
        ora     $71                     // 8E0C
        sta     $72                     // 8E0E
        tya                             // 8E10
        and     #$08                    // 8E11
        asl                             // 8E13
        asl                             // 8E14
        ora     $71                     // 8E15
        sta     $73                     // 8E17
        lda     $A6                     // 8E19
        and     #$10                    // 8E1B
        php                             // 8E1D
        ldx     #$00                    // 8E1E
        lda     $A1                     // 8E20
        tay                             // 8E22
        and     #$20                    // 8E23
        beq     l8E29                   // 8E25
        ldx     #$02                    // 8E27
l8E29:
        plp                             // 8E29
        beq     l8E2D                   // 8E2A
        inx                             // 8E2C
l8E2D:
        stx     $75                     // 8E2D
        tya                             // 8E2F
        and     #$40                    // 8E30
        sta     $76                     // 8E32
        rts                             // 8E34
nmi_cia2:
        pha                             // 8E35
        lda     CIA2_ICR                // 8E36
        bpl     l8E41                   // 8E39
        and     #$83                    // 8E3B
        ora     $DD                     // 8E3D
        sta     $DD                     // 8E3F
l8E41:
        pla                             // 8E41
        rti                             // 8E42
        .byte   $C0,$80,$40             // 8E43
        .fill   90, $00                 // 8E46
