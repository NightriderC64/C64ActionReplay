.filenamespace bank0
//----------------------------------------------------------------------------
// T MODIFY TEXT
//----------------------------------------------------------------------------
// ROM $9BC2-$9CAB


// T: MODIFY TEXT
menu_modify_text:
        ldx     #$3C                    // 9BC2
        ldy     #$03                    // 9BC4
        stx     $B5                     // 9BC6
        sty     $B6                     // 9BC8
        ldy     #$28                    // 9BCA
        lda     #$20                    // 9BCC
l9BCE:
        sta     ($B5),y                 // 9BCE
        dey                             // 9BD0
        bpl     l9BCE                   // 9BD1
        jsr     print_inline_y          // 9BD3
        .text   "OLD TEXT IS: "         // 9BD6
        .byte   $00                     // 9BE3
        jsr     s9C82                   // 9BE4
l9BE7:
        lda     ($BB),y                 // 9BE7
        sta     ($B5),y                 // 9BE9
        iny                             // 9BEB
        cpy     $B7                     // 9BEC
        bne     l9BE7                   // 9BEE
        sty     $B8                     // 9BF0
        jsr     print_inline_y          // 9BF2
        .byte   $0D                     // 9BF5
        .text   "NEW TEXT IS: "         // 9BF6
        .byte   $00                     // 9C03
        jsr     s9C82                   // 9C04
l9C07:
        lda     ($BB),y                 // 9C07
        sta     $0350,y                 // 9C09
        iny                             // 9C0C
        cpy     $B7                     // 9C0D
        bne     l9C07                   // 9C0F
        jsr     s8816                   // 9C11
        lda     #$00                    // 9C14
        sta     $8D                     // 9C16
        lda     #$25                    // 9C18
        ldy     #$9C                    // 9C1A
        jsr     s882B                   // 9C1C
        jsr     s88BD                   // 9C1F
        jmp     l908C                   // 9C22
e9C25:
        inc     $01                     // 9C25
        lda     #$40                    // 9C27
l9C29:
        sta     $BE                     // 9C29
        ldy     #$27                    // 9C2B
l9C2D:
        lda     ($B5),y                 // 9C2D
        and     #$3F                    // 9C2F
        cmp     #$20                    // 9C31
        beq     l9C3B                   // 9C33
        cmp     #$3F                    // 9C35
        beq     l9C3B                   // 9C37
        ora     $BE                     // 9C39
l9C3B:
        sta     ($B5),y                 // 9C3B
        dey                             // 9C3D
        bpl     l9C2D                   // 9C3E
        sty     $8E                     // 9C40
        ldy     #$03                    // 9C42
        sty     $8F                     // 9C44
l9C46:
        inc     $8E                     // 9C46
        bne     l9C4E                   // 9C48
        inc     $8F                     // 9C4A
        beq     l9C79                   // 9C4C
l9C4E:
        ldy     #$00                    // 9C4E
l9C50:
        lda     ($B5),y                 // 9C50
        cmp     #$3F                    // 9C52
        beq     l9C64                   // 9C54
        lda     ($8E),y                 // 9C56
        and     #$7F                    // 9C58
        bit     $BE                     // 9C5A
        bvs     l9C60                   // 9C5C
        and     #$3F                    // 9C5E
l9C60:
        cmp     ($B5),y                 // 9C60
        bne     l9C46                   // 9C62
l9C64:
        iny                             // 9C64
        cpy     $B8                     // 9C65
        bne     l9C50                   // 9C67
        inc     $8D                     // 9C69
        ldy     #$00                    // 9C6B
l9C6D:
        lda     $0350,y                 // 9C6D
        sta     ($8E),y                 // 9C70
        iny                             // 9C72
        cpy     $B8                     // 9C73
        bne     l9C6D                   // 9C75
        beq     l9C46                   // 9C77
l9C79:
        lda     #$00                    // 9C79
        cmp     $BE                     // 9C7B
        bne     l9C29                   // 9C7D
        dec     $01                     // 9C7F
        rts                             // 9C81
s9C82:
        ldx     #$0D                    // 9C82
        ldy     #$20                    // 9C84
        jsr     s9ADA                   // 9C86
        beq     l9C8E                   // 9C89
        ldy     #$00                    // 9C8B
        rts                             // 9C8D
l9C8E:
        jmp     ($0334)                 // 9C8E
s9C91:
        sta     $0334                   // 9C91
        sty     $0335                   // 9C94
        rts                             // 9C97
s9C98:
        pha                             // 9C98
        lda     $8F                     // 9C99
        bne     l9CA5                   // 9C9B
        lda     #$08                    // 9C9D
        sta     $8F                     // 9C9F
        pla                             // 9CA1
        sta     ($8E),y                 // 9CA2
        rts                             // 9CA4
l9CA5:
        pla                             // 9CA5
        jmp     $02A7                   // 9CA6
s9CA9:
        lda     $0877                   // 9CA9
