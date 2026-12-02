.filenamespace bank2
//----------------------------------------------------------------------------
// File name preparation, sector copy routine (runs at $013F)
//----------------------------------------------------------------------------
// ROM $8A72-$8B32


// copy the file name to $0100 (padded with $A0), '*' handling
prep_name:
        jsr     find_colon              // 8A72
        ldx     #$00                    // 8A75
l8A77:
        iny                             // 8A77
        cpy     $B7                     // 8A78
        bcs     l8A91                   // 8A7A
        jsr     io2_name_byte+$4000     // 8A7C
        cmp     #$2C                    // 8A7F
        beq     l8A87                   // 8A81
        cmp     #$3D                    // 8A83
        bne     l8A89                   // 8A85
l8A87:
        lda     #$A0                    // 8A87
l8A89:
        sta     $0100,x                 // 8A89
        inx                             // 8A8C
        cpx     #$15                    // 8A8D
        bcc     l8A77                   // 8A8F
l8A91:
        lda     #$A0                    // 8A91
        sta     $0100,x                 // 8A93
        cpx     #$03                    // 8A96
        bcc     seccopy_install         // 8A98
        lda     $0101                   // 8A9A
        cmp     #$2A                    // 8A9D
        bne     seccopy_install         // 8A9F
        lda     #$3F                    // 8AA1
        cmp     $0100                   // 8AA3
        bne     seccopy_install         // 8AA6
        sta     $0101                   // 8AA8

// copy seccopy_code to $013F
seccopy_install:
        ldx     #$7F                    // 8AAB
l8AAD:
        lda     seccopy_code,x          // 8AAD
        sta     $013F,x                 // 8AB0
        dex                             // 8AB3
        bpl     l8AAD                   // 8AB4
        lda     $93                     // 8AB6
        beq     l8AC4                   // 8AB8
        lda     #$D0                    // 8ABA
        sta     $0181                   // 8ABC
        lda     #$09                    // 8ABF
        sta     $0182                   // 8AC1
l8AC4:
        rts                             // 8AC4

// Y = position of ':' in the name, $FF if none
find_colon:
        lda     #$3A                    // 8AC5

// Y = position of A in the name
find_char:
        sta     $24                     // 8AC7
        ldy     #$00                    // 8AC9
l8ACB:
        cpy     $B7                     // 8ACB
        bcs     l8AD9                   // 8ACD
        jsr     io2_name_byte+$4000     // 8ACF
        cmp     $24                     // 8AD2
        beq     l8ADB                   // 8AD4
        iny                             // 8AD6
        bne     l8ACB                   // 8AD7
l8AD9:
        ldy     #$FF                    // 8AD9
l8ADB:
        rts                             // 8ADB
seccopy_code:
        lda     #$23                    // 8ADC
        sta     AR_CTRL                 // 8ADE
l8AE1:
        lda     $0200,y                 // 8AE1
        sta     ($0F),y                 // 8AE4
        iny                             // 8AE6
        bne     l8AE1                   // 8AE7
        beq     l8AFB                   // 8AE9
        lda     #$20                    // 8AEB
        sta     AR_CTRL                 // 8AED
l8AF0:
        lda     ($0F),y                 // 8AF0
        inc     $01                     // 8AF2
        sta     ($AE),y                 // 8AF4
        dec     $01                     // 8AF6
        iny                             // 8AF8
        bne     l8AF0                   // 8AF9
l8AFB:
        lda     #$10                    // 8AFB
        sta     AR_CTRL                 // 8AFD
        tya                             // 8B00
        rts                             // 8B01
        .byte   $A9,$20,$8D,$00,$DE,$B1,$0F,$91// 8B02
        .byte   $AE,$C8,$D0,$F9,$F0,$EB,$A2,$10// 8B0A
        .byte   $A9,$20,$8D,$00,$DE,$B1,$0F,$8E// 8B12
        .byte   $00,$DE,$E6,$01,$91,$AE,$C6,$01// 8B1A
        .byte   $C8,$C0,$00,$D0,$EB,$F0,$D2,$51// 8B22
        .byte   $AE,$F0,$F3,$A9,$30,$85,$90,$D0// 8B2A
        .byte   $ED                     // 8B32
