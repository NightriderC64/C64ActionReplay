.filenamespace bank0
//----------------------------------------------------------------------------
// File name input, load/save through tape or disk, BAD KERNAL check
//----------------------------------------------------------------------------
// ROM $99B1-$9BC1

e99B1:
        lda     #$00                    // 99B1
        sta     $C6                     // 99B3
        sta     $C1                     // 99B5
        lda     #$09                    // 99B7
        sta     $C2                     // 99B9
        sta     $AF                     // 99BB
        lda     #$40                    // 99BD
        sta     $AE                     // 99BF
        rts                             // 99C1
e99C2:
        jsr     s9D79                   // 99C2
        lda     $BA                     // 99C5
        jsr     s9CAC                   // 99C7
        jsr     input_filename          // 99CA
        lda     #$80                    // 99CD
        sta     $9D                     // 99CF
        asl                             // 99D1
        sta     $B9                     // 99D2
        sta     VIC_SPREN               // 99D4
        sta     CIA1_CRA                // 99D7
        jsr     k_ptr_start             // 99DA
        lda     $BA                     // 99DD
        cmp     #$07                    // 99DF
l99E1:
        rts                             // 99E1
        jsr     e99C2                   // 99E2
        jsr     e99FC                   // 99E5
l99E8:
        jsr     k_ioinit                // 99E8
        jsr     l97EC                   // 99EB
        jsr     s9AB1                   // 99EE
        lda     #$FE                    // 99F1
        sta     VIC_SPREN               // 99F3
        jsr     press_key               // 99F6
        jmp     l9701                   // 99F9
e99FC:
        beq     l9A07                   // 99FC
        ldx     #$40                    // 99FE
        ldy     #$09                    // 9A00
        lda     #$C1                    // 9A02
        jmp     SAVE                    // 9A04
l9A07:
        jsr     s9A38                   // 9A07
        bcs     l99E1                   // 9A0A
        lda     #$07                    // 9A0C
        jmp     l9492                   // 9A0E
e9A11:
        jsr     e99C2                   // 9A11
        jsr     s9A1A                   // 9A14
        jmp     l99E8                   // 9A17
s9A1A:
        php                             // 9A1A
        ldx     #$00                    // 9A1B
        ldy     #$09                    // 9A1D
        plp                             // 9A1F
        beq     l9A27                   // 9A20
        lda     #$00                    // 9A22
        jmp     LOAD                    // 9A24
l9A27:
        jsr     $F817                   // 9A27
        bcs     l9A37                   // 9A2A
        ldx     #$00                    // 9A2C
        ldy     #$09                    // 9A2E
        lda     #$07                    // 9A30
        jsr     bank_call+3             // 9A32
        .word   bank3.jt_tape_load      // 9A35 -> bank 3: jt_tape_load
l9A37:
        rts                             // 9A37
s9A38:
        jsr     k_ptr_start             // 9A38
        lda     $BA                     // 9A3B
        cmp     #$08                    // 9A3D
        bcs     l9A61                   // 9A3F
        jsr     s9A48                   // 9A41
        cli                             // 9A44
        jmp     $F838                   // 9A45
s9A48:
        lda     $F86C                   // 9A48
        cmp     #$38                    // 9A4B
        beq     l9AA6                   // 9A4D
        jsr     print_inline_y          // 9A4F
        .byte   $0D                     // 9A52
        .text   "BAD KERNAL"            // 9A53
        .byte   $00                     // 9A5D
        jmp     l9168                   // 9A5E
l9A61:
        stx     $C3                     // 9A61
        sty     $C4                     // 9A63
        lda     #$61                    // 9A65
        sta     $B9                     // 9A67
        jsr     s9AA7                   // 9A69
        lda     $BA                     // 9A6C
        jsr     LISTEN                  // 9A6E
        lda     $B9                     // 9A71
        jsr     SECOND                  // 9A73
        lda     $C3                     // 9A76
        jsr     CIOUT                   // 9A78
        lda     $C4                     // 9A7B
        jmp     CIOUT                   // 9A7D
s9A80:
        lda     #$60                    // 9A80
        sta     $B9                     // 9A82
        jsr     k_openser               // 9A84
        lda     $BA                     // 9A87
        jsr     TALK                    // 9A89
        lda     $B9                     // 9A8C
        jsr     TKSA                    // 9A8E
        jsr     ACPTR                   // 9A91
        sta     $AE                     // 9A94
        lda     $90                     // 9A96
        lsr                             // 9A98
        lsr                             // 9A99
        bcs     l9AA6                   // 9A9A
        jsr     ACPTR                   // 9A9C
        sta     $AF                     // 9A9F
        lda     #$00                    // 9AA1
        sta     $90                     // 9AA3
        clc                             // 9AA5
l9AA6:
        rts                             // 9AA6
s9AA7:
        jsr     s9AAD                   // 9AA7
        bcs     s9AB1                   // 9AAA
        rts                             // 9AAC
s9AAD:
        jsr     k_openser               // 9AAD
        rts                             // 9AB0
s9AB1:
        jsr     s9D0C                   // 9AB1
        lda     $BA                     // 9AB4
        cmp     #$08                    // 9AB6
        bcc     l9ABF                   // 9AB8
        jsr     bank_call+2             // 9ABA
        .word   bank2.jt_status         // 9ABD -> bank 2: jt_status
l9ABF:
        rts                             // 9ABF

// FILENAME PLEASE:
input_filename:
        jsr     print_inline_y          // 9AC0
        .byte   $0D                     // 9AC3
        .text   "FILENAME PLEASE: "     // 9AC4
        .byte   $00                     // 9AD5
s9AD6:
        ldx     #$11                    // 9AD6
        ldy     #$1F                    // 9AD8
s9ADA:
        stx     $22                     // 9ADA
        sty     $23                     // 9ADC
        jsr     $EA24                   // 9ADE
        lda     $0286                   // 9AE1
l9AE4:
        sta     ($F3),y                 // 9AE4
        dey                             // 9AE6
        cpy     $22                     // 9AE7
        bcs     l9AE4                   // 9AE9
        ldx     #$08                    // 9AEB
        ldy     #$02                    // 9AED
        jsr     SETNAM                  // 9AEF
        stx     $7A                     // 9AF2
        sty     $7B                     // 9AF4
        ldy     #$0F                    // 9AF6
        lda     #$20                    // 9AF8
l9AFA:
        sta     ($BB),y                 // 9AFA
        dey                             // 9AFC
        bpl     l9AFA                   // 9AFD
l9AFF:
        cli                             // 9AFF
        jsr     GETIN                   // 9B00
        sta     $CC                     // 9B03
        beq     l9AFF                   // 9B05
        sei                             // 9B07
        pha                             // 9B08
        lda     $CF                     // 9B09
        beq     l9B1A                   // 9B0B
        lda     $CE                     // 9B0D
        ldy     $D3                     // 9B0F
        sta     ($D1),y                 // 9B11
        ldy     #$00                    // 9B13
        sty     $CF                     // 9B15
        iny                             // 9B17
        sty     $CD                     // 9B18
l9B1A:
        pla                             // 9B1A
        cmp     #$0D                    // 9B1B
        beq     l9B86                   // 9B1D
        ldy     $D3                     // 9B1F
        cmp     #$1D                    // 9B21
        bne     l9B2D                   // 9B23
        cpy     $23                     // 9B25
        bcs     l9AFF                   // 9B27
        inc     $D3                     // 9B29
        bne     l9AFF                   // 9B2B
l9B2D:
        cmp     #$9D                    // 9B2D
        bne     l9B39                   // 9B2F
        cpy     $22                     // 9B31
        beq     l9AFF                   // 9B33
        dec     $D3                     // 9B35
        bpl     l9AFF                   // 9B37
l9B39:
        cmp     #$94                    // 9B39
        bne     l9B54                   // 9B3B
        ldy     $23                     // 9B3D
        cpy     $D3                     // 9B3F
        beq     l9AFF                   // 9B41
l9B43:
        dey                             // 9B43
        lda     ($D1),y                 // 9B44
        iny                             // 9B46
        sta     ($D1),y                 // 9B47
        dey                             // 9B49
        cpy     $D3                     // 9B4A
        bne     l9B43                   // 9B4C
l9B4E:
        lda     #$20                    // 9B4E
        sta     ($D1),y                 // 9B50
        bne     l9AFF                   // 9B52
l9B54:
        cmp     #$14                    // 9B54
        bne     l9B6E                   // 9B56
        ldy     $D3                     // 9B58
        cpy     $22                     // 9B5A
        beq     l9B61                   // 9B5C
        dey                             // 9B5E
        sty     $D3                     // 9B5F
l9B61:
        iny                             // 9B61
        lda     ($D1),y                 // 9B62
        dey                             // 9B64
        sta     ($D1),y                 // 9B65
        iny                             // 9B67
        cpy     $23                     // 9B68
        bne     l9B61                   // 9B6A
        beq     l9B4E                   // 9B6C
l9B6E:
        cmp     #$60                    // 9B6E
        bcs     l9AFF                   // 9B70
        cmp     #$20                    // 9B72
        bcc     l9AFF                   // 9B74
        and     #$3F                    // 9B76
        ldy     $D3                     // 9B78
        sta     ($D1),y                 // 9B7A
        cpy     $23                     // 9B7C
        bcs     l9B83                   // 9B7E
        iny                             // 9B80
        sty     $D3                     // 9B81
l9B83:
        jmp     l9AFF                   // 9B83
l9B86:
        ldx     #$00                    // 9B86
        ldy     $22                     // 9B88
        dey                             // 9B8A
l9B8B:
        iny                             // 9B8B
        lda     ($D1),y                 // 9B8C
        and     #$3F                    // 9B8E
        beq     l9B9C                   // 9B90
        sta     $02                     // 9B92
        asl     $02                     // 9B94
        bit     $02                     // 9B96
        bvs     l9B9C                   // 9B98
        ora     #$40                    // 9B9A
l9B9C:
        sta     $0208,x                 // 9B9C
        inx                             // 9B9F
        cpy     $23                     // 9BA0
        bne     l9B8B                   // 9BA2
l9BA4:
        dex                             // 9BA4
        bmi     l9BB9                   // 9BA5
        lda     $0208,x                 // 9BA7
        cmp     #$22                    // 9BAA
        beq     l9BB3                   // 9BAC
        cmp     #$20                    // 9BAE
        beq     l9BA4                   // 9BB0
        inx                             // 9BB2
l9BB3:
        lda     #$00                    // 9BB3
        sta     $0208,x                 // 9BB5
        dex                             // 9BB8
l9BB9:
        inx                             // 9BB9
        stx     $B7                     // 9BBA
        jsr     s9D0C                   // 9BBC
        lda     $B7                     // 9BBF
        rts                             // 9BC1
