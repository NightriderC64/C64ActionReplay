.filenamespace bank0
//----------------------------------------------------------------------------
// Memory and screen copy / pack routines
//----------------------------------------------------------------------------
// Not analysed in detail yet.
// ROM $88F6-$8C36

e88F6:
        lda     io2_cfg_tab+4+IO2       // 88F6
        sta     AR_CTRL                 // 88F9
        stx     $0118                   // 88FC
        inx                             // 88FF
        inx                             // 8900
        stx     $0120                   // 8901
        ldx     #$02                    // 8904
l8906:
        lda     cram_color,y            // 8906
        pha                             // 8909
        and     #$0F                    // 890A
        sta     $D800,y                 // 890C
        pla                             // 890F
        lsr                             // 8910
        lsr                             // 8911
        lsr                             // 8912
        lsr                             // 8913
        sta     $DA00,y                 // 8914
        iny                             // 8917
        bne     l8906                   // 8918
        inc     $0118                   // 891A
        inc     $0120                   // 891D
        inc     $0112                   // 8920
        dex                             // 8923
        bne     l8906                   // 8924
        jmp     l9FB7                   // 8926
e8929:
        jsr     s9F94                   // 8929
        ldy     #$00                    // 892C
        ldx     #$02                    // 892E
l8930:
        lda     $DA00,y                 // 8930
        asl                             // 8933
        asl                             // 8934
        asl                             // 8935
        asl                             // 8936
        sta     $0117                   // 8937
        lda     $D800,y                 // 893A
        and     #$0F                    // 893D
        ora     #$FF                    // 893F
        sta     cram_color,y            // 8941
        iny                             // 8944
        bne     l8930                   // 8945
        inc     $0109                   // 8947
        inc     $0113                   // 894A
        inc     $011A                   // 894D
        dex                             // 8950
        bne     l8930                   // 8951
        jmp     l9FB7                   // 8953
e8956:
        ldx     #$00                    // 8956
        stx     $91                     // 8958
        dex                             // 895A
        stx     $8F                     // 895B
        dex                             // 895D
        lda     #<e8AC6                 // 895E
        ldy     #>e8AC6                 // 8960
        jsr     s882B                   // 8962
        ldx     #$00                    // 8965
        stx     $DC                     // 8967
        lda     #$02                    // 8969
        sta     $DD                     // 896B
l896D:
        lda     backup_basic,x          // 896D
        sta     $0800,x                 // 8970
        lda     $00,x                   // 8973
        sta     $0900,x                 // 8975
        dex                             // 8978
        bne     l896D                   // 8979
        lda     io2_cfg_tab+7+IO2       // 897B
        sta     $08D4                   // 897E
        lda     #>cram_color            // 8981
        ldy     #$0B                    // 8983
        jsr     s8888                   // 8985
        lda     #>(CRAM+$0100)          // 8988
        ldy     #$0A                    // 898A
        jsr     s8885                   // 898C
        ldx     #$7A                    // 898F
l8991:
        lda     e8A55,x                 // 8991
        sta     $0960,x                 // 8994
        dex                             // 8997
        bpl     l8991                   // 8998
        lda     $90                     // 899A
        sta     $0961                   // 899C
        lda     $91                     // 899F
        sta     $0962                   // 89A1
        lda     #<l89C0                 // 89A4
        ldy     #>l89C0                 // 89A6
        jsr     s882B                   // 89A8
        ldx     #$01                    // 89AB
        ldy     #$08                    // 89AD
        stx     $AC                     // 89AF
        sty     $AD                     // 89B1
        ldx     $8E                     // 89B3
        ldy     $8F                     // 89B5
        stx     $AE                     // 89B7
        sty     $AF                     // 89B9
        jsr     bank_call+3             // 89BB
        .word   bank3.jt_backup         // 89BE -> bank 3: jt_backup
l89C0:
        inc     $01                     // 89C0
        lda     #$50                    // 89C2
        sta     $8E                     // 89C4
        lda     #$0D                    // 89C6
        sta     $8F                     // 89C8
l89CA:
        lda     ($90),y                 // 89CA
        sta     ($8E),y                 // 89CC
        inc     $8E                     // 89CE
        bne     l89D4                   // 89D0
        inc     $8F                     // 89D2
l89D4:
        inc     $90                     // 89D4
        bne     l89CA                   // 89D6
        inc     $91                     // 89D8
        bne     l89CA                   // 89DA
        lda     $8E                     // 89DC
        sec                             // 89DE
        sbc     #$51                    // 89DF
        sta     $081A                   // 89E1
        eor     #$FF                    // 89E4
        sta     $081F                   // 89E6
        lda     $8F                     // 89E9
        sbc     #$00                    // 89EB
        sta     $081D                   // 89ED
        dec     $01                     // 89F0
        jsr     s9F94                   // 89F2
        ldx     #$4F                    // 89F5
l89F7:
        lda     cram_page_9E+$90,x      // 89F7
        sta     $0D00,x                 // 89FA
        dex                             // 89FD
        bpl     l89F7                   // 89FE
        lda     cram_page_9E+$EC        // 8A00
        asl                             // 8A03
        ror     $0881                   // 8A04
        lda     cram_page_9E+$6C        // 8A07
        sta     $0834                   // 8A0A
        lda     #$35                    // 8A0D
        sta     $0901                   // 8A0F
        lda     cram_page_9E+$E8        // 8A12
        ora     #$03                    // 8A15
        sta     $0900                   // 8A17
        lda     cram_page_9E+$EE        // 8A1A
        tax                             // 8A1D
        lda     cram_page_9E+$EE+1      // 8A1E
        tay                             // 8A21
        ora     cram_page_9E+$EE        // 8A22
        beq     l8A41                   // 8A25
        stx     $09C5                   // 8A27
        sty     $09C6                   // 8A2A
        inx                             // 8A2D
        bne     l8A31                   // 8A2E
        iny                             // 8A30
l8A31:
        stx     $09CA                   // 8A31
        sty     $09CB                   // 8A34
        ldx     #$08                    // 8A37
        lda     #$EA                    // 8A39
l8A3B:
        sta     $08D5,x                 // 8A3B
        dex                             // 8A3E
        bpl     l8A3B                   // 8A3F
l8A41:
        lda     cram_page_9E+$EC        // 8A41
        ldx     #$8D                    // 8A44
        asl                             // 8A46
        bmi     l8A4C                   // 8A47
        stx     $09B2                   // 8A49
l8A4C:
        asl                             // 8A4C
        bmi     l8A52                   // 8A4D
        stx     $09B8                   // 8A4F
l8A52:
        jmp     l9FB7                   // 8A52
e8A55:
        lda     $FFFF                   // 8A55
        inc     $61                     // 8A58
        bne     l8A5E                   // 8A5A
        inc     $62                     // 8A5C
l8A5E:
        rts                             // 8A5E
e8A5F:
        jsr.abs $0060                   // 8A5F
        tax                             // 8A62
        jsr.abs $0060                   // 8A63
l8A66:
        sta     ($DC),y                 // 8A66
        iny                             // 8A68
        beq     l8A97                   // 8A69
        dex                             // 8A6B
        bne     l8A66                   // 8A6C
        beq     l8A75                   // 8A6E
l8A70:
        jsr.abs $0060                   // 8A70
        sta     $84                     // 8A73
l8A75:
        jsr.abs $0060                   // 8A75
        cmp     #$FF                    // 8A78
        beq     e8A5F                   // 8A7A
        sta     ($DC),y                 // 8A7C
        iny                             // 8A7E
        bne     l8A75                   // 8A7F
        beq     l8A97                   // 8A81
l8A83:
        asl     $DF                     // 8A83
        bcc     l8A8B                   // 8A85
        rol     $DF                     // 8A87
        dec     $97                     // 8A89
l8A8B:
        lsr     $FF                     // 8A8B
        bcc     l8A70                   // 8A8D
l8A8F:
        jsr.abs $0060                   // 8A8F
        sta     ($DC),y                 // 8A92
        iny                             // 8A94
        bne     l8A8F                   // 8A95
l8A97:
        inc     $DD                     // 8A97
        bne     l8A83                   // 8A99
        inc     $01                     // 8A9B
l8A9D:
        lda     VIC_RASTER              // 8A9D
        cmp     #$80                    // 8AA0
        bne     l8A9D                   // 8AA2
        lda     $DC08                   // 8AA4
        lda     $DC08                   // 8AA7
        lda     $DD08                   // 8AAA
        lda     $DD08                   // 8AAD
        nop                             // 8AB0
        nop                             // 8AB1
        nop                             // 8AB2
        nop                             // 8AB3
        nop                             // 8AB4
        dec     $01                     // 8AB5
        lda     #$FF                    // 8AB7
        sta.abs $0060                   // 8AB9
        lda     #$FF                    // 8ABC
        sta.abs $0060                   // 8ABE
        ldx     #$0A                    // 8AC1
        jmp.abs $0011                   // 8AC3
e8AC6:
        sei                             // 8AC6
        stx     $92                     // 8AC7
        lda     #$7B                    // 8AC9
        sta     VIC_CR1                 // 8ACB
        inc     $01                     // 8ACE
        lda     #$80                    // 8AD0
        sta     $DF                     // 8AD2
        asl                             // 8AD4
        tay                             // 8AD5
        sty     $8E                     // 8AD6
        sty     $90                     // 8AD8
        lda     #$00                    // 8ADA
l8ADC:
        clc                             // 8ADC
        adc     #$01                    // 8ADD
        beq     l8B32                   // 8ADF
        dec     $01                     // 8AE1
        inc     VIC_BORDER              // 8AE3
        inc     $01                     // 8AE6
        ldy     #$00                    // 8AE8
l8AEA:
        cmp     ($8E),y                 // 8AEA
        beq     l8ADC                   // 8AEC
        iny                             // 8AEE
        bne     l8AEA                   // 8AEF
        sta     $94                     // 8AF1
        sty     $93                     // 8AF3
        dey                             // 8AF5
l8AF6:
        jsr     $0196                   // 8AF6
l8AF9:
        inx                             // 8AF9
        dey                             // 8AFA
        cpy     #$FF                    // 8AFB
        beq     l8B03                   // 8AFD
        cmp     ($8E),y                 // 8AFF
        beq     l8AF9                   // 8B01
l8B03:
        cpx     #$00                    // 8B03
        beq     l8B17                   // 8B05
        cpx     #$04                    // 8B07
        bcs     l8B17                   // 8B09
        stx     $95                     // 8B0B
l8B0D:
        dec     $95                     // 8B0D
        beq     l8B22                   // 8B0F
        jsr     $0198                   // 8B11
        clc                             // 8B14
        bcc     l8B0D                   // 8B15
l8B17:
        ror     $93                     // 8B17
        txa                             // 8B19
        jsr     $0198                   // 8B1A
        lda     $94                     // 8B1D
        jsr     $0198                   // 8B1F
l8B22:
        cpy     #$FF                    // 8B22
        bne     l8AF6                   // 8B24
        lda     $93                     // 8B26
        beq     l8B3C                   // 8B28
        lda     $94                     // 8B2A
        jsr     $0198                   // 8B2C
        clc                             // 8B2F
        bcc     l8B3D                   // 8B30
l8B32:
        ldy     #$FF                    // 8B32
l8B34:
        jsr     $0196                   // 8B34
        dey                             // 8B37
        cpy     #$FF                    // 8B38
        bne     l8B34                   // 8B3A
l8B3C:
        sec                             // 8B3C
l8B3D:
        rol     $E0                     // 8B3D
        lsr     $DF                     // 8B3F
        bcc     l8B48                   // 8B41
        ror     $DF                     // 8B43
        inc     $0178                   // 8B45
l8B48:
        dec     $8F                     // 8B48
        dec     $92                     // 8B4A
        beq     l8B51                   // 8B4C
        jmp     $0114                   // 8B4E
l8B51:
        dec     $01                     // 8B51
        lda     #$50                    // 8B53
        cmp     $90                     // 8B55
        lda     #$0D                    // 8B57
        sbc     $91                     // 8B59
        rts                             // 8B5B
e8B5C:
        lda     ($8E),y                 // 8B5C
        ldx     #$00                    // 8B5E
        cpx     $90                     // 8B60
        bne     l8B66                   // 8B62
        dec     $91                     // 8B64
l8B66:
        dec     $90                     // 8B66
        sta     ($90,x)                 // 8B68
        rts                             // 8B6A
freeze_irq:
e8B6B:
        sei                             // 8B6B
        pha                             // 8B6C
        lda     #$7F                    // 8B6D
        sta     CIA2_ICR                // 8B6F
        bne     l8B76                   // 8B72
freeze_nmi:
        sei                             // 8B74
        pha                             // 8B75
l8B76:
        lda     CIA2_CRA                // 8B76
        pha                             // 8B79
        lda     CIA2_CRB                // 8B7A
        pha                             // 8B7D
        lda     #$7C                    // 8B7E
        sta     CIA2_ICR                // 8B80
        lda     #$00                    // 8B83
        sta     CIA2_CRA                // 8B85
        sta     CIA2_CRB                // 8B88
        lda     CIA1_CRA                // 8B8B
        pha                             // 8B8E
        lda     CIA1_CRB                // 8B8F
        pha                             // 8B92
        lda     #$00                    // 8B93
        sta     CIA1_CRA                // 8B95
        sta     CIA1_CRB                // 8B98
        lda     CIA2_ICR                // 8B9B
        cld                             // 8B9E
        txa                             // 8B9F
        pha                             // 8BA0
        tya                             // 8BA1
        pha                             // 8BA2
        lda     $00                     // 8BA3
        pha                             // 8BA5
        lda     #$2F                    // 8BA6
        sta     $00                     // 8BA8
        lda     $01                     // 8BAA
        ora     #$00                    // 8BAC
        pha                             // 8BAE
        lda     #$37                    // 8BAF
        sta     $01                     // 8BB1
        lda     $5F                     // 8BB3
        pha                             // 8BB5
        lda     #$00                    // 8BB6
        sta     $5F                     // 8BB8
        lda     $DC08                   // 8BBA
        pha                             // 8BBD
        lda     $DD08                   // 8BBE
        ldx     #$60                    // 8BC1
        ldy     #$00                    // 8BC3
l8BC5:
        dey                             // 8BC5
        bne     l8BC5                   // 8BC6
        dex                             // 8BC8
        bne     l8BC5                   // 8BC9
        cmp     $DD08                   // 8BCB
        beq     l8BD1                   // 8BCE
e8BD0:
        clc                             // 8BD0
l8BD1:
        ror     $5F                     // 8BD1
        pla                             // 8BD3
        cmp     $DC08                   // 8BD4
        beq     l8BDA                   // 8BD7
        clc                             // 8BD9
l8BDA:
        ror     $5F                     // 8BDA
        lda     $DC0B                   // 8BDC
        lda     $DD0B                   // 8BDF
        ldx     $D41B                   // 8BE2
l8BE5:
        iny                             // 8BE5
        cpx     $D41B                   // 8BE6
        sec                             // 8BE9
        bne     l8BF0                   // 8BEA
        tya                             // 8BEC
        bne     l8BE5                   // 8BED
        clc                             // 8BEF
l8BF0:
        ror     $5F                     // 8BF0
        ldx     $5F                     // 8BF2
        pla                             // 8BF4
        sta     $5F                     // 8BF5
        txa                             // 8BF7
        pha                             // 8BF8
        ldx     #$00                    // 8BF9
        stx     SID_VOL                 // 8BFB
l8BFE:
        dey                             // 8BFE
        bne     l8BFE                   // 8BFF
        dex                             // 8C01
        bne     l8BFE                   // 8C02
        lda     #>(e8C10+ULTIMAX)       // 8C04 RTS to e8C10+1, ultimax
        pha                             // 8C06
        lda     #<(e8C10+ULTIMAX)       // 8C07
        pha                             // 8C09
        lda     io2_cfg_tab+8+ULTIMAX   // 8C0A
        jmp     e8EB1+ULTIMAX           // 8C0D set $DE00, RTS
e8C10:
        nop                             // 8C10
        lda     #>(e8C1D+ULTIMAX)       // 8C11 RTS to e8C1D+1, ultimax
        pha                             // 8C13
        lda     #<(e8C1D+ULTIMAX)       // 8C14
        pha                             // 8C16
        lda     io2_cfg_tab+6+ULTIMAX   // 8C17
        jmp     e8EB1+ULTIMAX           // 8C1A
e8C1D:
        nop                             // 8C1D
        ldx     #$07                    // 8C1E
l8C20:
        lda     cram_io2,x              // 8C20
        cmp     io2_signature+ULTIMAX,x // 8C23 signature copy in cart RAM still there?
        bne     freeze_save             // 8C26
        dex                             // 8C28
        bpl     l8C20                   // 8C29
        lda     #>(e800C-1)             // 8C2B
        pha                             // 8C2D
        lda     #<(e800C-1)             // 8C2E
        pha                             // 8C30
        lda     io2_cfg_self+ULTIMAX    // 8C31
        jmp     e8EB1+ULTIMAX           // 8C34
