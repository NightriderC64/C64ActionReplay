.filenamespace bank0
//----------------------------------------------------------------------------
// BASIC stub and start code saved with a backup (runs at $0801)
//----------------------------------------------------------------------------
// 10 SYS2061: code at $080D unpacks and restarts the frozen program.
// ROM $8F00-$8FF0


// 10 SYS2061
backup_basic:
        .byte   $00,$0B,$08,$0A,$00,$9E,$32,$30// 8F00
        .byte   $36,$31,$00,$00,$00     // 8F08
e8F0D:
        sei                             // 8F0D
        lda     #$7F                    // 8F0E
        sta     CIA2_ICR                // 8F10
        lda     #$34                    // 8F13
        sta     $01                     // 8F15
        ldx     #$0C                    // 8F17
        ldy     #$AA                    // 8F19
l8F1B:
        lda     $AA50,y                 // 8F1B
        sta     $FFAA,y                 // 8F1E
        dey                             // 8F21
        cpy     #$FF                    // 8F22
        bne     l8F1B                   // 8F24
        dec     $0820                   // 8F26
        dec     $081D                   // 8F29
        cpx     $081D                   // 8F2C
        bne     l8F1B                   // 8F2F
        inc     $01                     // 8F31
        ldx     #$E0                    // 8F33
        txs                             // 8F35
        iny                             // 8F36
l8F37:
        lda     $0A00,y                 // 8F37
        sta     $0100,y                 // 8F3A
        lda     $0B00,y                 // 8F3D
        sta     $D800,y                 // 8F40
        lsr                             // 8F43
        lsr                             // 8F44
        lsr                             // 8F45
        lsr                             // 8F46
        sta     $DA00,y                 // 8F47
        iny                             // 8F4A
        bne     l8F37                   // 8F4B
        inc     $083F                   // 8F4D
        inc     $0842                   // 8F50
        inc     $0849                   // 8F53
        dec     $0839                   // 8F56
        dec     $083C                   // 8F59
        bpl     l8F37                   // 8F5C
        ldx     #$0E                    // 8F5E
l8F60:
        lda     #$80                    // 8F60
        sta     $D402,x                 // 8F62
        sta     $D403,x                 // 8F65
        lda     #$21                    // 8F68
        sta     $D404,x                 // 8F6A
        lda     #$08                    // 8F6D
        sta     $D405,x                 // 8F6F
        lda     #$80                    // 8F72
        sta     $D406,x                 // 8F74
        txa                             // 8F77
        sec                             // 8F78
        sbc     #$07                    // 8F79
        tax                             // 8F7B
        bpl     l8F60                   // 8F7C
        ldy     #$0F                    // 8F7E
        lda     #$00                    // 8F80
        asl                             // 8F82
        bcc     l8F9C                   // 8F83
        ldx     #$FF                    // 8F85
        stx     $D40E                   // 8F87
        stx     $D40F                   // 8F8A
        sta     $D413                   // 8F8D
        ldx     #$F0                    // 8F90
        stx     $D414                   // 8F92
        ldx     #$81                    // 8F95
        stx     $D412                   // 8F97
        ldy     #$8F                    // 8F9A
l8F9C:
        sty     SID_VOL                 // 8F9C
        ldy     #$02                    // 8F9F
        lda     #$FF                    // 8FA1
l8FA3:
        sta     CIA1_PRB,y              // 8FA3
        sta     CIA2_PRB,y              // 8FA6
        dey                             // 8FA9
        bne     l8FA3                   // 8FAA
l8FAC:
        cpy     #$10                    // 8FAC
        bcs     l8FBC                   // 8FAE
        lda     $0D30,y                 // 8FB0
        sta     CIA1_PRA,y              // 8FB3
        lda     $0D40,y                 // 8FB6
        sta     CIA2_PRA,y              // 8FB9
l8FBC:
        lda     $0D00,y                 // 8FBC
        sta     $D000,y                 // 8FBF
        iny                             // 8FC2
        cpy     #$2F                    // 8FC3
        bne     l8FAC                   // 8FC5
        lda     $0330                   // 8FC7
        sta     $C3                     // 8FCA
        lda     $0331                   // 8FCC
        sta     $C8                     // 8FCF
        lda     #$20                    // 8FD1
        ldx     #$06                    // 8FD3
        sta     AR_CTRL                 // 8FD5
        sta     $DFFE                   // 8FD8
        stx     AR_CTRL                 // 8FDB
        lda     CIA1_ICR                // 8FDE
        lda     CIA2_ICR                // 8FE1
        dec     $01                     // 8FE4
        ldy     #$00                    // 8FE6
        jmp.abs $008E                   // 8FE8
s8FEB:
        jsr     s9D79                   // 8FEB
        jmp     print_inline_y          // 8FEE
