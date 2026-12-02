.filenamespace bank0
//----------------------------------------------------------------------------
// F1 BACKUP / F3 RESTART entries and the restart sequence
//----------------------------------------------------------------------------
// ROM $8384-$848C


// F1 BACKUP (and F5)
menu_backup:
        jsr     menu_screen_init        // 8384
        lda     #$80                    // 8387
        sei                             // 8389
        bne     l839D                   // 838A

// F3 RESTART
menu_restart:
        cli                             // 838C
l838D:
        bit     $C5                     // 838D
        bvc     l838D                   // 838F
        sei                             // 8391
        jsr     s881F                   // 8392
        jsr     menu_screen_init        // 8395
        jsr     s84DE                   // 8398
        lda     #$00                    // 839B
l839D:
        sta     $08F3                   // 839D
        ldx     #$1F                    // 83A0
l83A2:
        lda     $08E0,x                 // 83A2
        sta     $E0,x                   // 83A5
        dex                             // 83A7
        bpl     l83A2                   // 83A8
        lda     $086C                   // 83AA
        sta     $ED                     // 83AD
        sec                             // 83AF
        sbc     #$13                    // 83B0
        bcs     l83B6                   // 83B2
        lda     #$EB                    // 83B4
l83B6:
        sta     $E9                     // 83B6
        ldy     $0872                   // 83B8
        cpy     #$D0                    // 83BB
        bcc     l83C5                   // 83BD
        cpy     #$E0                    // 83BF
        bcs     l83C5                   // 83C1
        ldy     #$FD                    // 83C3
l83C5:
        sty     $F8                     // 83C5
        ldx     #$00                    // 83C7
        lda     #$40                    // 83C9
        sta     $2B                     // 83CB
        sty     $2C                     // 83CD
        sec                             // 83CF
        adc     #$3E                    // 83D0
        sta     $3B                     // 83D2
        sty     $3C                     // 83D4
        sec                             // 83D6
        adc     #$38                    // 83D7
l83D9:
        sta     $02,x                   // 83D9
        sty     $03,x                   // 83DB
        clc                             // 83DD
        adc     #$20                    // 83DE
        bcc     l83E3                   // 83E0
        iny                             // 83E2
l83E3:
        inx                             // 83E3
        inx                             // 83E4
        cpx     #$0E                    // 83E5
        bne     l83D9                   // 83E7
        lda     #$20                    // 83E9
        sta     $0C                     // 83EB
        sta     $0D                     // 83ED
        sta     $0E                     // 83EF
        sta     $0F                     // 83F1
        sta     $10                     // 83F3
        sta     $3D                     // 83F5
        sta     $3E                     // 83F7
        jsr     e8033                   // 83F9
        lda     #<e81D6                 // 83FC
        ldy     #>e81D6                 // 83FE
        jsr     s882B                   // 8400
        lda     #<e8274                 // 8403
        ldy     #>e8274                 // 8405
        ldx     io2_cfg_tab+4+IO2       // 8407
        jsr     s882B                   // 840A
        lda     #<(e8329+1)             // 840D enters the SBC operand ($78 = SEI)
        ldy     #>(e8329+1)             // 840F
        jsr     s882B                   // 8411
        ldx     #$70                    // 8414
l8416:
        lda     e8424,x                 // 8416
        sta     $60,x                   // 8419
        dex                             // 841B
        bpl     l8416                   // 841C
        lda     io2_cfg_tab+6+IO2       // 841E
        jmp.abs $0060                   // 8421
e8424:
        sei                             // 8424
        sta     AR_CTRL                 // 8425
        ldx     #$25                    // 8428
l842A:
        lda     CRAM+$3A,x              // 842A saved zero page
        sta     $3A,x                   // 842D
        dex                             // 842F
        bne     l842A                   // 8430
l8432:
        lda     CRAM+$0100,x            // 8432 saved stack
        sta     $0100,x                 // 8435
        dex                             // 8438
        bne     l8432                   // 8439
        ldx     $ED                     // 843B
        txs                             // 843D
        pla                             // 843E
        pla                             // 843F
        pla                             // 8440
        pla                             // 8441
        ldx     #$00                    // 8442
l8444:
        lda     $E0,x                   // 8444
        pha                             // 8446
        inx                             // 8447
        cpx     #$04                    // 8448
        bne     l8444                   // 844A
        bit     $F3                     // 844C
        bmi     l8476                   // 844E
        lda     $DC08                   // 8450
        asl     $EC                     // 8453
        bmi     l845A                   // 8455
        sta     $DC08                   // 8457
l845A:
        lda     $DD08                   // 845A
        asl     $EC                     // 845D
        bmi     l8464                   // 845F
        sta     $DD08                   // 8461
l8464:
        lda     $E8                     // 8464
        sta     $00                     // 8466
        lda     $EB                     // 8468
        sta     AR_CTRL                 // 846A
        lda     #$34                    // 846D
        sta     $01                     // 846F
        ldx     #$0A                    // 8471
        jmp.abs $0011                   // 8473
l8476:
        ldx     #$00                    // 8476
l8478:
        lda     $0100,x                 // 8478
        sta     CRAM+$0100,x            // 847B
        inx                             // 847E
        bne     l8478                   // 847F
        lda     SCREEN                  // 8481
        sta     AR_CTRL                 // 8484
        ldx     #$FB                    // 8487
        txs                             // 8489
        jmp     e8956                   // 848A
