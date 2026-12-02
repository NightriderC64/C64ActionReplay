.filenamespace bank3
//----------------------------------------------------------------------------
// Nova transfer to disk
//----------------------------------------------------------------------------
// Reads files from tape (Nova turbo or standard kernal format) and saves them to disk
// through the SAVE vector (disk turbo on/off).
// ROM $8337-$8503

nova_transfer:
        jsr     nova_options            // 8337
l833A:
        jsr     nova_read_header        // 833A
        bcs     l835B                   // 833D
        lda     #$00                    // 833F
        sta     $C1                     // 8341
        ldx     #$08                    // 8343
        stx     $C2                     // 8345
        cpx     $BA                     // 8347
        bcc     l834D                   // 8349
        stx     $BA                     // 834B
l834D:
        jsr     jmp_save_vec            // 834D
        jmp     l833A                   // 8350

// JMP ($0332)
jmp_save_vec:
        jmp     ($0332)                 // 8353

// C=1: no more files
nova_read_header:
        jsr     $F817                   // 8356
        bcc     l835C                   // 8359
l835B:
        rts                             // 835B
l835C:
        ldx     #$41                    // 835C
        ldy     #$03                    // 835E
        jsr     SETNAM                  // 8360
        lda     $FB                     // 8363
        bne     nova_load               // 8365
        lda     #$00                    // 8367
        sta     $90                     // 8369
        sta     $93                     // 836B
        sta     $0A                     // 836D
        jsr     $F72C                   // 836F
        bcs     l835B                   // 8372
        ldx     #$00                    // 8374
        ldy     #$08                    // 8376
        stx     $C3                     // 8378
        sty     $C4                     // 837A
        stx     $90                     // 837C
        sec                             // 837E
        jsr     $F57D                   // 837F
        bcs     l835B                   // 8382
        ldy     #$01                    // 8384
        lda     ($B2),y                 // 8386
        sta     $C3                     // 8388
        iny                             // 838A
        lda     ($B2),y                 // 838B
        sta     $C4                     // 838D
        ldy     #$10                    // 838F
l8391:
        lda     $0340,y                 // 8391
        cmp     #$20                    // 8394
        bne     l839B                   // 8396
        dey                             // 8398
        bne     l8391                   // 8399
l839B:
        sty     $B7                     // 839B
        clc                             // 839D
        rts                             // 839E

// Nova turbo file: header $AA, name, then the data blocks
nova_load:
        sei                             // 839F
        lda     #$0B                    // 83A0
        sta     VIC_CR1                 // 83A2
        ldx     #$07                    // 83A5
        stx     $01                     // 83A7
        lda     #$00                    // 83A9
        sta     $C0                     // 83AB
        stx     $AF                     // 83AD
        inx                             // 83AF
        stx     $AD                     // 83B0
        sei                             // 83B2
        lda     #$F4                    // 83B3
        sta     CIA1_TALO               // 83B5
        lda     #$81                    // 83B8
        sta     CIA1_TAHI               // 83BA
        lda     #$05                    // 83BD
        ldy     #$00                    // 83BF
        sty     $A6                     // 83C1
        sty     $A5                     // 83C3
        sty     $AE                     // 83C5
        sty     $AC                     // 83C7
l83C9:
        jsr     nova_get_bits           // 83C9
        bpl     l83C9                   // 83CC
        jsr     nova_get_byte           // 83CE
        cmp     #$AA                    // 83D1
        bne     l83C9                   // 83D3
        jsr     nova_get_byte           // 83D5
        sta     $B7                     // 83D8
        beq     l83E6                   // 83DA
l83DC:
        jsr     nova_get_byte_sum       // 83DC
        sta     ($BB),y                 // 83DF
        iny                             // 83E1
        cpy     $B7                     // 83E2
        bne     l83DC                   // 83E4
l83E6:
        ldy     #$FA                    // 83E6
l83E8:
        jsr     nova_get_byte_sum       // 83E8
        sta     $FFC7,y                 // 83EB
        iny                             // 83EE
        bne     l83E8                   // 83EF
l83F1:
        jsr     nova_get_byte_sum       // 83F1
        cmp     $A5                     // 83F4
        bne     nova_load               // 83F6
        lda     $C6                     // 83F8
        beq     l8414                   // 83FA
        inc     $AF                     // 83FC
        dec     $C6                     // 83FE
        bne     l8408                   // 8400
        lda     $C5                     // 8402
        beq     l8414                   // 8404
        sta     $A6                     // 8406
l8408:
        jsr     nova_get_byte_sum       // 8408
        sta     ($AE),y                 // 840B
        iny                             // 840D
        cpy     $A6                     // 840E
        bne     l8408                   // 8410
        beq     l83F1                   // 8412
l8414:
        sty     $AE                     // 8414
l8416:
        dex                             // 8416
        bne     l8416                   // 8417
        dey                             // 8419
        bne     l8416                   // 841A
        jsr     IOINIT                  // 841C
        lda     #$37                    // 841F
        sta     $01                     // 8421
        sta     $C0                     // 8423
        inc     $C2                     // 8425
        cli                             // 8427
        lda     #$1B                    // 8428
        sta     VIC_CR1                 // 842A
        ldy     #$00                    // 842D
        sty     $C6                     // 842F
        lda     $C1                     // 8431
        sta     $C3                     // 8433
        lda     $C2                     // 8435
        sta     $C4                     // 8437
        clc                             // 8439
        rts                             // 843A

// byte with checksum update
nova_get_byte_sum:
        clc                             // 843B
        lda     $A5                     // 843C
        adc     $AA                     // 843E
        sta     $A5                     // 8440
nova_get_byte:
        lda     #$7F                    // 8442
nova_get_bits:
        pha                             // 8444
        inc     VIC_BORDER              // 8445
        ldx     #$11                    // 8448
        lda     #$10                    // 844A
l844C:
        bit     CIA1_ICR                // 844C
        beq     l844C                   // 844F
        lda     CIA1_TAHI               // 8451
        stx     CIA1_CRA                // 8454
        eor     #$80                    // 8457
        asl                             // 8459
        pla                             // 845A
        ror                             // 845B
        bcs     nova_get_bits           // 845C
        sta     $AA                     // 845E
        rts                             // 8460

// F1 disk turbo on/off, F3 file type Nova/slow, F5 start
nova_options:
        lda     #$B4                    // 8461
        ldy     #$84                    // 8463
        jsr     b_strout                // 8465
        lda     #$80                    // 8468
        sta     $9D                     // 846A
l846C:
        jsr     wait_key                // 846C
        cmp     #$85                    // 846F
        bne     l8482                   // 8471
        ldx     #$05                    // 8473
l8475:
        lda     $0438,x                 // 8475
        eor     #$80                    // 8478
        sta     $0438,x                 // 847A
        dex                             // 847D
        bpl     l8475                   // 847E
        bmi     l846C                   // 8480
l8482:
        cmp     #$86                    // 8482
        bne     l8495                   // 8484
        ldx     #$09                    // 8486
l8488:
        lda     $0488,x                 // 8488
        eor     #$80                    // 848B
        sta     $0488,x                 // 848D
        dex                             // 8490
        bpl     l8488                   // 8491
        bmi     l846C                   // 8493
l8495:
        cmp     #$87                    // 8495
        bne     l846C                   // 8497
        lda     #$80                    // 8499
        sta     $0333                   // 849B
        sta     $9D                     // 849E
        lda     #$2D                    // 84A0
        bit     $0438                   // 84A2
        bmi     l84A9                   // 84A5
        lda     #$18                    // 84A7
l84A9:
        sta     $0332                   // 84A9
        lda     $0488                   // 84AC
        and     #$80                    // 84AF
        sta     $FB                     // 84B1
        rts                             // 84B3
nova_text:
        .byte   $93,$11,$1D             // 84B4
        .text   "F1. DISK TURBO "       // 84B7
        .byte   $12,$4F,$4E,$20,$92,$4F,$46,$46// 84C6
        .byte   $0D,$0D                 // 84CE
        .text   " F3. FILE TYPE  "      // 84D0
        .byte   $12                     // 84E0
        .text   "NOVA "                 // 84E1
        .byte   $92                     // 84E6
        .text   "SLOW"                  // 84E7
        .byte   $0D,$0D                 // 84EB
        .text   " F5. START TRANSFER"   // 84ED
        .byte   $0D,$0D,$0D,$00         // 8500
