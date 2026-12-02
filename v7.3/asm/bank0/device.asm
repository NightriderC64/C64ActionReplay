.filenamespace bank0
//----------------------------------------------------------------------------
// Device prompt (slow tape, turbo tape, disk 8/9)
//----------------------------------------------------------------------------
// ROM $9CAC-$9DE7

s9CAC:
        sta     $BA                     // 9CAC
        bne     l9CD1                   // 9CAE
        lda     #$00                    // 9CB0
        sta     $90                     // 9CB2
        lda     #$08                    // 9CB4
        jsr     LISTEN                  // 9CB6
        lda     #$FF                    // 9CB9
        jsr     SECOND                  // 9CBB
        lda     $90                     // 9CBE
        php                             // 9CC0
        jsr     UNLSN                   // 9CC1
        plp                             // 9CC4
        bmi     l9CCA                   // 9CC5
        lda     #$08                    // 9CC7
.label l9CCA = * + 1
        bit     $01A9                   // 9CC9
        sta     $BA                     // 9CCC
        sta     $0877                   // 9CCE
l9CD1:
        jsr     s9D8B                   // 9CD1
        jsr     print_inline_y          // 9CD4
        .text   "   A - CONTINUE"       // 9CD7
        .byte   $0D,$01,$11             // 9CE6
        .text   "B - CHANGE DEVICE"     // 9CE9
        .byte   $0D,$00                 // 9CFA
        jsr     s9DB9                   // 9CFC
        beq     l9D09                   // 9CFF
        jsr     s9D11                   // 9D01
        sta     $0877                   // 9D04
        sta     $BA                     // 9D07
l9D09:
        jsr     s9D8B                   // 9D09
s9D0C:
        lda     #$0D                    // 9D0C
        jmp     CHROUT                  // 9D0E
s9D11:
        jsr     s8FEB                   // 9D11
device_text:
        .text   "DEVICE PLEASE:     1 - SLOW TAPE"// 9D14
        .byte   $0D,$01,$13             // 9D34
        .text   "7 - TURBO TAPE"        // 9D37
        .byte   $0D,$01,$13             // 9D45
        .text   "8 - DISK"              // 9D48
        .byte   $0D,$01,$13             // 9D50
        .text   "9 - DISK"              // 9D53
        .byte   $00                     // 9D5B

// 1 slow tape, 7 turbo tape, 8/9 disk
ask_device:
        jsr     wait_key                // 9D5C
        ldx     #$04                    // 9D5F
l9D61:
        cmp     l9D6B+2,x               // 9D61
        beq     l9D6B                   // 9D64
        dex                             // 9D66
        bne     l9D61                   // 9D67
        beq     ask_device              // 9D69
l9D6B:
        and     #$0F                    // 9D6B
        rts                             // 9D6D
        .text   "1789"                  // 9D6E
s9D72:
        sta     $0300                   // 9D72
        sty     $0301                   // 9D75
        rts                             // 9D78
s9D79:
        ldx     #$0F                    // 9D79
l9D7B:
        jsr     $E9FF                   // 9D7B
        inx                             // 9D7E
        cpx     #$19                    // 9D7F
        bne     l9D7B                   // 9D81
        ldx     #$0F                    // 9D83
        ldy     #$00                    // 9D85
s9D87:
        clc                             // 9D87
        jmp     PLOT                    // 9D88
s9D8B:
        jsr     s8FEB                   // 9D8B
        bvc     l9DE2                   // 9D8E
        eor     $50                     // 9D90
        eor     ($52,x)                 // 9D92
        eor     $20                     // 9D94
        brk                             // 9D96
e9D97:
        lda     $BA                     // 9D97
        cmp     #$08                    // 9D99
        bcc     l9DA9                   // 9D9B
        jsr     print_inline_y          // 9D9D
        .text   "DISK "                 // 9DA0
        .byte   $00                     // 9DA5
        jmp     l9DB2                   // 9DA6
l9DA9:
        jsr     print_inline_y          // 9DA9
        .text   "TAPE "                 // 9DAC
        .byte   $00                     // 9DB1
l9DB2:
        lda     $BA                     // 9DB2
        ora     #$30                    // 9DB4
        jmp     CHROUT                  // 9DB6
s9DB9:
        ldx     #$42                    // 9DB9
s9DBB:
        inx                             // 9DBB
        stx     $3F                     // 9DBC
l9DBE:
        jsr     wait_key                // 9DBE
        cmp     #$41                    // 9DC1
        bcc     l9DBE                   // 9DC3
        cmp     $3F                     // 9DC5
        bcs     l9DBE                   // 9DC7
        sbc     #$40                    // 9DC9
        tax                             // 9DCB
        stx     $3F                     // 9DCC
        rts                             // 9DCE
l9DCF:
        lda     #$01                    // 9DCF
        ldy     #$00                    // 9DD1
l9DD3:
        sta     $D800,y                 // 9DD3
        sta     $D900,y                 // 9DD6
        sta     $DA00,y                 // 9DD9
        sta     $DAE8,y                 // 9DDC
        iny                             // 9DDF
        bne     l9DD3                   // 9DE0
l9DE2:
        lda     #$1B                    // 9DE2
        sta     VIC_CR1                 // 9DE4
        rts                             // 9DE7
