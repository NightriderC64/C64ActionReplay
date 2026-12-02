.filenamespace bank0
//----------------------------------------------------------------------------
// S PICTURE SAVE
//----------------------------------------------------------------------------
// Formats: Blazing Paddles, Koala, Advanced Art Studio, Artist 64, Vidcom 64, Image System.
// ROM $933E-$95EF


// S: PICTURE SAVE
menu_picture_save:
        lda     $0875                   // 933E
        cmp     #$03                    // 9341
        beq     l935E                   // 9343
        jsr     print_inline_y          // 9345
        .text   "WRONG GRAPHIC MODE"    // 9348
        .byte   $00                     // 935A
        jmp     l9168                   // 935B
l935E:
        jsr     print_inline_y          // 935E
        .byte   $0D                     // 9361
        .text   "FORMAT PLEASE: A - BLAZ.PADDLES"// 9362
        .byte   $0D,$01,$0F             // 9381
        .text   "B*KOALA"               // 9384
        .byte   $0D,$01,$0F             // 938B
        .text   "C*ADV.ART STUDIO"      // 938E
        .byte   $0D,$01,$0F             // 939E
        .text   "D*ARTIST 64"           // 93A1
        .byte   $0D,$01,$0F             // 93AC
        .text   "E*VIDCOM 64"           // 93AF
        .byte   $0D,$01,$0F             // 93BA
        .text   "F*IMAGE SYSTEM"        // 93BD
        .byte   $0D,$00                 // 93CB
        ldx     #$46                    // 93CD
        jsr     s9DBB                   // 93CF
        sta     $3E                     // 93D2
        asl                             // 93D4
        tax                             // 93D5
        lda     pic_formats,x           // 93D6
        sta     $A9                     // 93D9
        lda     pic_formats+1,x         // 93DB
        sta     $AA                     // 93DE
        ldy     #$1C                    // 93E0
l93E2:
        lda     ($A9),y                 // 93E2
        sta     $0840,y                 // 93E4
        dey                             // 93E7
        bpl     l93E2                   // 93E8
        jsr     s9CA9                   // 93EA
        lda     $BA                     // 93ED
        cmp     #$08                    // 93EF
        ror     $BD                     // 93F1
        jsr     s9507                   // 93F3
        ldx     $084F                   // 93F6
        ldy     $0850                   // 93F9
        jsr     s9A38                   // 93FC
        bcs     l9412                   // 93FF
        jsr     k_msg_saving            // 9401
        lda     #$0B                    // 9404
        sta     VIC_CR1                 // 9406
        jsr     s881F                   // 9409
        jsr     s94C9                   // 940C
        jsr     s9418                   // 940F
l9412:
        jsr     s9AB1                   // 9412
        jmp     l9168                   // 9415
s9418:
        lda     #$40                    // 9418
        cmp     $0871                   // 941A
        bcc     l9420                   // 941D
        lsr                             // 941F
l9420:
        sta     $C2                     // 9420
        sta     $AF                     // 9422
        ldx     #$00                    // 9424
        stx     $C1                     // 9426
        stx     $AE                     // 9428
l942A:
        txa                             // 942A
        asl                             // 942B
        tay                             // 942C
        lda     #$00                    // 942D
        sta     $8E                     // 942F
        lda     $0840,x                 // 9431
        jsr     s94ED                   // 9434
        sta     $8F                     // 9437
        lda     $0845,y                 // 9439
        sta     $8C                     // 943C
        lda     $0846,y                 // 943E
        sta     $8D                     // 9441
        jsr     s9499                   // 9443
        inx                             // 9446
        cpx     #$03                    // 9447
        bne     l942A                   // 9449
        jsr     l9DCF                   // 944B
        bit     $BD                     // 944E
        bpl     l9455                   // 9450
        jmp     $F63F                   // 9452
l9455:
        lda     $3E                     // 9455
        beq     l946B                   // 9457
        ldx     $084F                   // 9459
        ldy     $0850                   // 945C
        stx     $C3                     // 945F
        sty     $C4                     // 9461
        jsr     bank_call+1             // 9463
        .word   bank1.jt_tape_save      // 9466 -> bank 1: jt_tape_save
        jmp     e8009                   // 9468
l946B:
        lda     $C2                     // 946B
        clc                             // 946D
        adc     #$20                    // 946E
        ldx     #$00                    // 9470
        jsr     s9484                   // 9472
        lda     $3F                     // 9475
        sta     $C2                     // 9477
        clc                             // 9479
        adc     #$08                    // 947A
        ldx     #$FF                    // 947C
        jsr     s9484                   // 947E
        jmp     e8009                   // 9481
s9484:
        sta     $AF                     // 9484
        sta     $3F                     // 9486
        lda     #$00                    // 9488
        sta     $AE                     // 948A
        sta     $C1                     // 948C
        jsr     k_ptr_start             // 948E
        txa                             // 9491
l9492:
        sei                             // 9492
        jsr     bank_call+3             // 9493
        .word   bank3.jt_tape_save      // 9496 -> bank 3: jt_tape_save
        rts                             // 9498
s9499:
        ldy     #$00                    // 9499
        jsr     $02B3                   // 949B
        jsr     s94B9                   // 949E
        inc     $8E                     // 94A1
        bne     l94A7                   // 94A3
        inc     $8F                     // 94A5
l94A7:
        cpy     $8C                     // 94A7
        bne     l94B0                   // 94A9
        dec     $8D                     // 94AB
        inc     VIC_BORDER              // 94AD
l94B0:
        dec     $8C                     // 94B0
        lda     $8D                     // 94B2
        ora     $8C                     // 94B4
        bne     s9499                   // 94B6
        rts                             // 94B8
s94B9:
        bit     $BD                     // 94B9
        bpl     l94C0                   // 94BB
        jmp     CIOUT                   // 94BD
l94C0:
        sta     ($AE),y                 // 94C0
        inc     $AE                     // 94C2
        bne     l94C8                   // 94C4
        inc     $AF                     // 94C6
l94C8:
        rts                             // 94C8
s94C9:
        ldx     #$00                    // 94C9
        stx     $8E                     // 94CB
        inx                             // 94CD
l94CE:
        txa                             // 94CE
        asl                             // 94CF
        tay                             // 94D0
        lda     $0843,x                 // 94D1
        jsr     s94ED                   // 94D4
        clc                             // 94D7
        adc     $084C,y                 // 94D8
        bcs     l94E9                   // 94DB
        sta     $8F                     // 94DD
        lda     $084B,y                 // 94DF
        tay                             // 94E2
        lda     $08B0,x                 // 94E3
        jsr     $02A7                   // 94E6
l94E9:
        dex                             // 94E9
        bpl     l94CE                   // 94EA
        rts                             // 94EC
s94ED:
        cmp     #$02                    // 94ED
        bne     l94F9                   // 94EF
        lda     #$37                    // 94F1
        sta     $02D3                   // 94F3
        lda     #$D8                    // 94F6
        rts                             // 94F8
l94F9:
        stx     $02                     // 94F9
        tax                             // 94FB
        lda     #$34                    // 94FC
        sta     $02D3                   // 94FE
        lda     $0872,x                 // 9501
        ldx     $02                     // 9504
        rts                             // 9506
s9507:
        jsr     input_filename          // 9507
        bit     $BD                     // 950A
        bmi     l9512                   // 950C
        ldx     $3F                     // 950E
        beq     l9549                   // 9510
l9512:
        ldx     $0852                   // 9512
        beq     l952B                   // 9515
l9517:
        lda     $B7                     // 9517
        cmp     #$10                    // 9519
        bcs     l951F                   // 951B
        inc     $B7                     // 951D
l951F:
        dec     $BB                     // 951F
        ldy     #$00                    // 9521
        lda     $0852,x                 // 9523
        sta     ($BB),y                 // 9526
        dex                             // 9528
        bne     l9517                   // 9529
l952B:
        ldy     $B7                     // 952B
l952D:
        cpy     $0851                   // 952D
        bcs     l953B                   // 9530
        lda     #$20                    // 9532
        sta     ($BB),y                 // 9534
        iny                             // 9536
        sty     $B7                     // 9537
        bne     l952D                   // 9539
l953B:
        ldx     $0858                   // 953B
        beq     l9549                   // 953E
l9540:
        dey                             // 9540
        lda     $0858,x                 // 9541
        sta     ($BB),y                 // 9544
        dex                             // 9546
        bne     l9540                   // 9547
l9549:
        rts                             // 9549
pic_formats:
        .word   pic_fmt0                // 954A
        .word   pic_fmt0+$19            // 954C
        .word   pic_fmt0+$32            // 954E
        .word   pic_fmt0+$4F            // 9550
        .word   pic_fmt0+$68            // 9552
        .word   pic_fmt0+$81            // 9554
pic_fmt0:
        .word   $0001                   // 9556
        .byte   $02,$01,$01,$00,$20,$00,$04,$00// 9558
        .byte   $04,$7F,$1F,$80,$1F,$00,$A0,$00// 9560
        .byte   $03,$50,$49,$2E,$20,$20,$00,$01// 9568
        .byte   $00,$02,$02,$02,$40,$1F,$E8,$03// 9570
        .byte   $E9,$03,$FF,$FF,$E8,$03,$00,$60// 9578
        .byte   $0F,$05,$81,$50,$49,$43,$20,$00// 9580
        .byte   $01,$00,$02,$00,$00,$40,$1F,$F8// 9588
        .byte   $03,$E8,$03,$E8,$03,$E9,$03,$00// 9590
        .byte   $20,$10,$00,$20,$20,$20,$20,$20// 9598
        .byte   $04,$4D,$50,$49,$43,$01,$00,$02// 95A0
        .byte   $02,$02,$00,$20,$00,$04,$00,$04// 95A8
        .byte   $FE,$03,$FF,$03,$00,$40,$00,$02// 95B0
        .byte   $50,$2D,$20,$20,$20,$00,$02,$00// 95B8
        .byte   $01,$01,$01,$00,$04,$00,$04,$40// 95C0
        .byte   $1F,$FF,$FF,$FF,$FF,$00,$58,$00// 95C8
        .byte   $02,$42,$2E,$20,$20,$20,$00,$02// 95D0
        .byte   $01,$00,$00,$00,$00,$04,$00,$20// 95D8
        .byte   $E8,$03,$FF,$FF,$FF,$FF,$00,$3C// 95E0
        .byte   $00,$03,$4D,$53,$2E,$20,$20,$00// 95E8
