.filenamespace bank1
//----------------------------------------------------------------------------
// BASIC toolkit commands and the command parser
//----------------------------------------------------------------------------
// Commands are recognised in direct mode only (keyword table basic_keywords).
// / load, % load absolute, ^ load and run, \ save, @ DOS command / status, & ,
// $ directory, OLD, DELETE, LINESAVE, APPEND, COPY, BOOT, ZAP, BACKUP, ON, OFF.
// ROM $81E7-$85C3

cmd_linesave:
        jsr     get_filename            // 81E7
        jsr     s82BA                   // 81EA
        jsr     s8268                   // 81ED
        stx     $5F                     // 81F0
        sty     $60                     // 81F2
        lda     #$61                    // 81F4
        sta     $B9                     // 81F6
        lda     $BA                     // 81F8
        cmp     #$08                    // 81FA
        bcs     l8201                   // 81FC
        jmp     $F713                   // 81FE
l8201:
        lda     $B7                     // 8201
        bne     l8208                   // 8203
        jmp     $F710                   // 8205
l8208:
        jsr     s89D6                   // 8208
        bcc     l8210                   // 820B
        jmp     $E1D1                   // 820D
l8210:
        jsr     bank_call+5             // 8210
        .word   k_openser               // 8213 -> kernal (cartridge off): k_openser
        lda     $BA                     // 8215
        jsr     LISTEN                  // 8217
        lda     $B9                     // 821A
        jsr     SECOND                  // 821C
        ldx     $C1                     // 821F
        ldy     $C2                     // 8221
        jsr     SETNAM                  // 8223
        ldx     $2B                     // 8226
        ldy     $2C                     // 8228
        jsr     s831B                   // 822A
        ldy     #$00                    // 822D
l822F:
        jsr     s9F6A+$4000             // 822F
        jsr     CIOUT                   // 8232
        inc     $BB                     // 8235
        bne     l823B                   // 8237
        inc     $BC                     // 8239
l823B:
        lda     $BB                     // 823B
        cmp     $5F                     // 823D
        lda     $BC                     // 823F
        sbc     $60                     // 8241
        bcc     l822F                   // 8243
        ldx     #$00                    // 8245
        jsr     s831B                   // 8247
        jmp     k_closeser              // 824A
get_filename:
        jsr     s9312                   // 824D
        beq     l825B                   // 8250
        jsr     s82BA                   // 8252
        jsr     $B79E                   // 8255
        stx     $BA                     // 8258
        rts                             // 825A
l825B:
        ldx     $BA                     // 825B
        cpx     #$08                    // 825D
        bcs     l8263                   // 825F
        ldx     #$08                    // 8261
l8263:
        stx     $BA                     // 8263
        jmp.abs $0079                   // 8265
s8268:
        bcs     l82B7                   // 8268
        jsr     $A96B                   // 826A
        jsr     $A613                   // 826D
        ldx     $5F                     // 8270
        ldy     $60                     // 8272
        stx     $C1                     // 8274
        sty     $C2                     // 8276
        jsr.abs $0079                   // 8278
        cmp     #$2D                    // 827B
        bne     l82B7                   // 827D
        jsr.abs $0073                   // 827F
        bne     l8295                   // 8282
        lda     $2D                     // 8284
        sec                             // 8286
        sbc     #$02                    // 8287
        tax                             // 8289
        sta     $5F                     // 828A
        lda     $2E                     // 828C
        sbc     #$00                    // 828E
        tay                             // 8290
        sta     $60                     // 8291
        bne     l82AC                   // 8293
l8295:
        jsr     $A96B                   // 8295
        bne     l82B7                   // 8298
        jsr     $A613                   // 829A
        ldx     $5F                     // 829D
        ldy     $60                     // 829F
        bcc     l82AC                   // 82A1
        ldy     #$00                    // 82A3
        lda     ($5F),y                 // 82A5
        tax                             // 82A7
        iny                             // 82A8
        lda     ($5F),y                 // 82A9
        tay                             // 82AB
l82AC:
        lda     $C1                     // 82AC
        cmp     $5F                     // 82AE
        lda     $C2                     // 82B0
        sbc     $60                     // 82B2
        bcs     l82B7                   // 82B4
        rts                             // 82B6
l82B7:
        jmp     $AF08                   // 82B7
s82BA:
        lda     #$2C                    // 82BA
        ldy     #$00                    // 82BC
        cmp     ($7A),y                 // 82BE
        bne     l82B7                   // 82C0
        jmp.abs $0073                   // 82C2
cmd_delete:
        jsr     s8268                   // 82C5
        tya                             // 82C8
        ldy     #$01                    // 82C9
        sta     ($C1),y                 // 82CB
        txa                             // 82CD
        dey                             // 82CE
        sta     ($C1),y                 // 82CF
        sty     $0200                   // 82D1
        lda     $C1                     // 82D4
        sta     $5F                     // 82D6
        lda     $C2                     // 82D8
        sta     $60                     // 82DA
        lda     $0302                   // 82DC
        sta     $C1                     // 82DF
        lda     $0303                   // 82E1
        sta     $C2                     // 82E4
        lda     #<e82F4                 // 82E6
        sta     $0302                   // 82E8
        lda     #>e82F4                 // 82EB
        sta     $0303                   // 82ED
        sec                             // 82F0
        jmp     $A4A9                   // 82F1
e82F4:
        lda     $C2                     // 82F4
        sta     $0303                   // 82F6
        lda     $C1                     // 82F9
        sta     $0302                   // 82FB
cmd_old:
        lda     #$08                    // 82FE
        ldy     #$01                    // 8300
        sta     ($2B),y                 // 8302
        jsr     $A533                   // 8304
        lda     $22                     // 8307
        ldy     $23                     // 8309
        clc                             // 830B
        adc     #$02                    // 830C
        bcc     l8311                   // 830E
        iny                             // 8310
l8311:
        sta     $2D                     // 8311
        sty     $2E                     // 8313
        jsr     $A66F                   // 8315
        jmp     $E37B                   // 8318
s831B:
        txa                             // 831B
        jsr     CIOUT                   // 831C
        tya                             // 831F
        jmp     CIOUT                   // 8320
parse_name:
        jsr     s9312                   // 8323
        ldy     #$1F                    // 8326
l8328:
        lda     ($BB),y                 // 8328
        sta     $0230,y                 // 832A
        dey                             // 832D
        bpl     l8328                   // 832E
        lda     #$30                    // 8330
        sta     $BB                     // 8332
        rts                             // 8334
cmd_append:
        jsr     get_filename            // 8335
        lda     $2D                     // 8338
        sec                             // 833A
        sbc     #$02                    // 833B
        tax                             // 833D
        lda     $2E                     // 833E
        sbc     #$00                    // 8340
        tay                             // 8342
        lda     #$00                    // 8343
        sta     $B9                     // 8345
        sta     $0A                     // 8347
        jmp     $E175                   // 8349

// % name: load absolute
cmd_load_abs:
        jsr     s8359                   // 834C
        jsr     parse_name              // 834F
        jsr     s858B                   // 8352
        bne     l8388                   // 8355
        beq     l8385                   // 8357
s8359:
        ldx     #$05                    // 8359
        stx     $C6                     // 835B
l835D:
        lda     cmd_save+5,x            // 835D
        sta     $0276,x                 // 8360
        dex                             // 8363
        bne     l835D                   // 8364
        rts                             // 8366

// ^ name: load and run
cmd_load_run:
        jsr     s8359                   // 8367
        stx     $0A                     // 836A
        stx     $B9                     // 836C
        jsr     parse_name              // 836E
        jmp     $E16F                   // 8371

// / name: load
cmd_load:
        lda     #$00                    // 8374
l8376:
.label cmd_verify = * + 1
        bit     $01A9                   // 8376
        ldx     #$01                    // 8379
        pha                             // 837B
        jsr     parse_name              // 837C
        pla                             // 837F
        jsr     s858F                   // 8380
        bne     l8388                   // 8383
l8385:
        jmp     $E17A                   // 8385
l8388:
        lda     #$00                    // 8388
        sta     $C6                     // 838A
        jmp     $E18D                   // 838C

// \\ name: save
cmd_save:
        jsr     parse_name              // 838F
        jmp     $E159                   // 8392
        .text   "RUN:"                  // 8395
        .byte   $0D                     // 8399

// @ command: DOS command or status
cmd_dos:
        bcs     l83AA                   // 839A
        and     #$0F                    // 839C
        sta     $BA                     // 839E
        cmp     #$01                    // 83A0
        bne     l83A7                   // 83A2
        jmp     tape_turbo_on           // 83A4
l83A7:
        jsr.abs $0073                   // 83A7
l83AA:
        beq     l83CA                   // 83AA
        cmp     #$43                    // 83AC
        beq     cmd_copy                // 83AE
        cmp     #$42                    // 83B0
        bne     l83CA                   // 83B2
cmd_backup:
        jsr     bank_call+3             // 83B4
        .word   bank3.jt_diskcopy       // 83B7 -> bank 3: jt_diskcopy
        jmp     l83E0                   // 83B9

// $: directory
cmd_dir:
        bcs     l83C8                   // 83BC
        and     #$0F                    // 83BE
        sta     $BA                     // 83C0
        lda     #$24                    // 83C2
        sta     ($7A),y                 // 83C4
        inc     $7A                     // 83C6
l83C8:
        dec     $7A                     // 83C8
l83CA:
        jsr     s9312                   // 83CA
        ldx     #$08                    // 83CD
        cpx     $BA                     // 83CF
        bcc     l83D5                   // 83D1
        stx     $BA                     // 83D3
l83D5:
        jsr     bank_call+2             // 83D5
        .word   bank2.jt_wedge          // 83D8 -> bank 2: jt_wedge
l83DA:
        rts                             // 83DA
cmd_copy:
        jsr     bank_call+3             // 83DB
        .word   bank3.jt_filecopy       // 83DE -> bank 3: jt_filecopy
l83E0:
        bcc     l83DA                   // 83E0
        jmp     $E1D1                   // 83E2
cmd_off:
        ldx     #$03                    // 83E5
l83E7:
.label cmd_on = * + 1
        bit     $07A2                   // 83E7
        ldy     #$03                    // 83EA
l83EC:
        lda     d_vectors,x             // 83EC
        sta     $0330,y                 // 83EF
        dex                             // 83F2
        dey                             // 83F3
        bpl     l83EC                   // 83F4
        jmp     $E18D                   // 83F6
d_vectors:
        .word   io2_load_off+IO2        // 83F9 OFF: LOAD/SAVE vectors
        .word   io2_save_off+IO2        // 83FB
        .word   io2_load+IO2            // 83FD ON: fastload
        .word   io2_save+IO2            // 83FF
set_device:
        stx     $9E                     // 8401
        jsr     s8409                   // 8403
        ldx     $9E                     // 8406
l8408:
        rts                             // 8408
s8409:
        cmp     #$06                    // 8409
        bcc     l8408                   // 840B
        beq     l8415                   // 840D
l840F:
        lda     #<(io2_stop+IO2)        // 840F
        ldx     #>(io2_stop+IO2)        // 8411
        bne     l8419                   // 8413
l8415:
        lda     #$ED                    // 8415
        ldx     #$F6                    // 8417
l8419:
        sei                             // 8419
        sta     $0328                   // 841A
        stx     $0329                   // 841D
        lda     #$01                    // 8420
        sta     $BA                     // 8422
        rts                             // 8424

// "TAPE TURBO ON"
tape_turbo_on:
        jsr     print_inline            // 8425
        .text   "TAPE TURBO ON"         // 8428
        .byte   $00                     // 8435
        lda     $0329                   // 8436
        cmp     #>(io2_stop+IO2)        // 8439
        bne     l840F                   // 843B
        jsr     l8415                   // 843D
        jsr     print_inline            // 8440
        .byte   $9D,$46,$46,$00         // 8443
        rts                             // 8447

// LOAD/SAVE vectors -> fastload ($DF82/$DF89)
set_vectors:
        sei                             // 8448
        ldx     #<(io2_load+IO2)        // 8449
        ldy     #>(io2_load+IO2)        // 844B
        lda     $0331                   // 844D
        cmp     #$F4                    // 8450
        bne     l845A                   // 8452
        stx     $0330                   // 8454
        sty     $0331                   // 8457
l845A:
        ldx     #<(io2_save+IO2)        // 845A
        lda     $0333                   // 845C
        cmp     #$F5                    // 845F
        bne     l8469                   // 8461
        stx     $0332                   // 8463
        sty     $0333                   // 8466
l8469:
        jsr     b_initv                 // 8469
        ldx     #$2E                    // 846C
        stx     $0302                   // 846E
        sty     $0303                   // 8471
        lda     $0317                   // 8474
        cmp     #$FE                    // 8477
        bne     l8483                   // 8479
        ldx     #$1F                    // 847B
        stx     $0316                   // 847D
        sty     $0317                   // 8480
l8483:
        rts                             // 8483

// direct mode input loop with the toolkit commands
ready_loop:
        jsr     s81BB                   // 8484
        jsr     set_vectors             // 8487
        lda     #$01                    // 848A
        sta     $0286                   // 848C
        lda     $0313                   // 848F
        bne     l8497                   // 8492
        jmp     e8CB6                   // 8494
l8497:
        cli                             // 8497
        lda     #$01                    // 8498
        sta     CIA1_CRA                // 849A
        jsr     jt_input_line           // 849D
l84A0:
        stx     $7A                     // 84A0
        sty     $7B                     // 84A2
        jsr.abs $0073                   // 84A4
        tax                             // 84A7
        bne     l84AF                   // 84A8
        stx     $0258                   // 84AA
        beq     ready_loop              // 84AD
l84AF:
        ldx     #$FF                    // 84AF
        stx     $3A                     // 84B1
        bcs     l84FD                   // 84B3
        ldx     $0258                   // 84B5
        bne     l84C4                   // 84B8
        tax                             // 84BA
        lda     #$A4                    // 84BB
        pha                             // 84BD
        lda     #$9B                    // 84BE
        pha                             // 84C0
        jmp     l84F9                   // 84C1
l84C4:
        jsr     $A96B                   // 84C4
        beq     l84E6                   // 84C7
        lda     $14                     // 84C9
        tay                             // 84CB
        cmp     $0255                   // 84CC
        lda     $15                     // 84CF
        tax                             // 84D1
        sbc     $0256                   // 84D2
        bcc     l84ED                   // 84D5
        tya                             // 84D7
        clc                             // 84D8
        adc     $0257                   // 84D9
        sta     $0255                   // 84DC
        bcc     l84E2                   // 84DF
        inx                             // 84E1
l84E2:
        cpx     #$FA                    // 84E2
        bcc     l84ED                   // 84E4
l84E6:
        lda     #$00                    // 84E6
        sta     $0258                   // 84E8
        beq     l84F3                   // 84EB
l84ED:
        stx     $0256                   // 84ED
        jsr     s87C3                   // 84F0
l84F3:
        lda     #$A4                    // 84F3
        pha                             // 84F5
        lda     #$9E                    // 84F6
        pha                             // 84F8
l84F9:
        txa                             // 84F9
        jmp     l9F12+$4000             // 84FA
l84FD:
        stx     $96                     // 84FD
l84FF:
        inc     $96                     // 84FF
        ldy     #$FF                    // 8501
l8503:
        iny                             // 8503
        inx                             // 8504
        lda     basic_keywords,x        // 8505
        bne     l8512                   // 8508
        lda     #$A4                    // 850A
        pha                             // 850C
        lda     #$95                    // 850D
        pha                             // 850F
        bne     l84F9                   // 8510
l8512:
        php                             // 8512
        and     #$7F                    // 8513
        cmp     ($7A),y                 // 8515
        beq     l8524                   // 8517
        plp                             // 8519
        bmi     l84FF                   // 851A
l851C:
        inx                             // 851C
        lda     basic_keywords,x        // 851D
        bpl     l851C                   // 8520
        bmi     l84FF                   // 8522
l8524:
        plp                             // 8524
        bmi     l8533                   // 8525
        cpy     #$02                    // 8527
        bne     l8503                   // 8529
l852B:
        iny                             // 852B
        lda     ($7A),y                 // 852C
        cmp     #$41                    // 852E
        bcs     l852B                   // 8530
        dey                             // 8532
l8533:
        tya                             // 8533
        clc                             // 8534
        adc     $7A                     // 8535
        sta     $7A                     // 8537
        ldx     $BA                     // 8539
        ldy     #$00                    // 853B
        jsr     SETLFS                  // 853D
        stx     $97                     // 8540
        lda     $96                     // 8542
        asl                             // 8544
        tax                             // 8545
        lda     #$E3                    // 8546
        pha                             // 8548
        lda     #$7A                    // 8549
        pha                             // 854B
        lda     basic_handlers+1,x      // 854C
        pha                             // 854F
        lda     basic_handlers,x        // 8550
        pha                             // 8553
        ldy     #$00                    // 8554
        jmp.abs $0073                   // 8556
cmd_boot:
        jsr     $E1D4                   // 8559
        jsr     s858B                   // 855C
        bne     l8564                   // 855F
        jmp     $E17A                   // 8561
l8564:
        lda     $C4                     // 8564
        pha                             // 8566
        lda     $C3                     // 8567
        pha                             // 8569
        php                             // 856A
        pha                             // 856B
        lda     io2_cfg_tab+5+IO2       // 856C
        jmp     l9FDE+$4000             // 856F
cmd_zap:
        ldx     #$FF                    // 8572
        sei                             // 8574
        txs                             // 8575
        cld                             // 8576
        ldx     #$00                    // 8577
        stx     VIC_CR2                 // 8579
        jsr     k_ioinit                // 857C
        jsr     init_vectors            // 857F
        lda     #$FC                    // 8582
        pha                             // 8584
        lda     #$FA                    // 8585
        pha                             // 8587
        jmp     l9F12+$4000             // 8588
s858B:
        ldx     #$01                    // 858B
        lda     #$00                    // 858D
s858F:
        stx     $B9                     // 858F
        sta     $0A                     // 8591
        ldx     $2B                     // 8593
        ldy     $2C                     // 8595
        jsr     bank_call+1             // 8597
        .word   LOAD                    // 859A
        bcc     l85A1                   // 859C
        jmp     $E1D1                   // 859E
l85A1:
        lda     $90                     // 85A1
        and     #$BF                    // 85A3
        beq     l85AA                   // 85A5
        jmp     $E17A                   // 85A7
l85AA:
        lda     $0330                   // 85AA
        cmp     #$7C                    // 85AD
        beq     l85C3                   // 85AF
        lda     $C3                     // 85B1
        cmp     $2B                     // 85B3
        bne     l85BD                   // 85B5
        lda     $C4                     // 85B7
        cmp     $2C                     // 85B9
        beq     l85C3                   // 85BB
l85BD:
        lda     #$00                    // 85BD
        sta     $C6                     // 85BF
        lda     #$01                    // 85C1
l85C3:
        rts                             // 85C3
