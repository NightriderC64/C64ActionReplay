.filenamespace bank3
//----------------------------------------------------------------------------
// DISK FILECOPY
//----------------------------------------------------------------------------
// Reads the directory, lets the user select files with Y/N, loads them with the bank 2
// fastloader and saves them (turbo or warp) to one or more output disks.
// ROM $93BC-$9732

filecopy:
        jmp     filecopy_main           // 93BC
e93BF:
        jmp     diskcopy                // 93BF
e93C2:
        jmp     ins_source              // 93C2
e93C5:
        jmp     ins_output              // 93C5
filecopy_main:
        lda     #$00                    // 93C8
        jsr     copy_options            // 93CA
l93CD:
        jsr     ins_both                // 93CD
        lda     #$01                    // 93D0
        ldx     #$36                    // 93D2
        ldy     #$99                    // 93D4
        jsr     SETNAM                  // 93D6
        ldy     #$00                    // 93D9
        ldx     $F9                     // 93DB
        jsr     SETLFS                  // 93DD
        lda     #$60                    // 93E0
        sta     $B9                     // 93E2
        jsr     k_openser               // 93E4
        lda     $BA                     // 93E7
        jsr     TALK                    // 93E9
        lda     $B9                     // 93EC
        jsr     TKSA                    // 93EE
        jsr     ACPTR                   // 93F1
        lda     $90                     // 93F4
        lsr                             // 93F6
        lsr                             // 93F7
        bcc     l940F                   // 93F8
        jsr     l96EC                   // 93FA
l93FD:
        jsr     ask_another_disk        // 93FD
        beq     l93CD                   // 9400
copy_exit:
        clc                             // 9402
l9403:
.label l9404 = * + 1
        bit     $38                     // 9403
        ldx     #$01                    // 9405
        stx     CIA1_CRA                // 9407
        dex                             // 940A
        stx     $0800                   // 940B
        rts                             // 940E
l940F:
        jsr     ACPTR                   // 940F
        jsr     print_inline            // 9412
        .byte   $0D,$0D                 // 9415
        .text   " SELECT FILES WITH Y OR N"// 9417
        .byte   $0D,$0D,$00             // 9430
        lda     #$00                    // 9433
        ldx     #$09                    // 9435
l9437:
        sta     $03EF,x                 // 9437
        dex                             // 943A
        bpl     l9437                   // 943B
        sta     $FD                     // 943D
        ldx     #$03                    // 943F
        ldy     #$08                    // 9441
        stx     $FB                     // 9443
        sty     $FC                     // 9445
        jsr     fc_list_entry           // 9447
        jsr     print_cr                // 944A
        jsr     CHROUT                  // 944D
        bcc     l945A                   // 9450
l9452:
        jsr     print_inline            // 9452
        .byte   $4E,$2F,$41,$0D,$00     // 9455
l945A:
        jsr     fc_list_entry           // 945A
        lda     $90                     // 945D
        beq     l9464                   // 945F
        jmp     l950E                   // 9461
l9464:
        ldy     #$05                    // 9464
        lda     ($D1),y                 // 9466
        cmp     #$22                    // 9468
        beq     l946F                   // 946A
        jmp     l950B                   // 946C
l946F:
        lda     $C3                     // 946F
        cpx     $C3                     // 9471
        bcc     l9452                   // 9473
        ora     $C4                     // 9475
        beq     l9452                   // 9477
        lda     $C4                     // 9479
        bne     l9452                   // 947B
        lda     $F8                     // 947D
        cmp     #$52                    // 947F
        beq     l9452                   // 9481
        cmp     #$44                    // 9483
        beq     l9452                   // 9485
l9487:
        jsr     get_key                 // 9487
        bcs     l9496                   // 948A
        cmp     #$59                    // 948C
        beq     l94A2                   // 948E
        cmp     #$4E                    // 9490
        beq     l949C                   // 9492
        bne     l9487                   // 9494
l9496:
        jsr     $F633                   // 9496
        jmp     l9404                   // 9499
l949C:
        ldy     #$00                    // 949C
        sty     $D3                     // 949E
        beq     l945A                   // 94A0
l94A2:
        lda     #$0D                    // 94A2
        jsr     CHROUT                  // 94A4
        ldx     $03EF                   // 94A7
        lda     $BD                     // 94AA
        clc                             // 94AC
        adc     $03F7                   // 94AD
        sta     $03F7                   // 94B0
        bcs     l94C3                   // 94B3
        bit     $8C                     // 94B5
        bvs     l94BF                   // 94B7
        cmp     #$F0                    // 94B9
        bcc     l94CC                   // 94BB
        bcs     l94C3                   // 94BD
l94BF:
        cmp     #$F6                    // 94BF
        bcc     l94CC                   // 94C1
l94C3:
        inx                             // 94C3
        lda     $BD                     // 94C4
        sta     $03F7                   // 94C6
        stx     $03EF                   // 94C9
l94CC:
        inc     $03F0,x                 // 94CC
        lda     $F7                     // 94CF
        sec                             // 94D1
        adc     $FB                     // 94D2
        sta     $FB                     // 94D4
        tax                             // 94D6
        bcc     l94DB                   // 94D7
        inc     $FC                     // 94D9
l94DB:
        lda     $FC                     // 94DB
        cmp     #$09                    // 94DD
        bcc     l94E4                   // 94DF
        txa                             // 94E1
        cmp     #$9B                    // 94E2
l94E4:
        inc     $FD                     // 94E4
        bcs     fc_more_files           // 94E6
        lda     $FD                     // 94E8
        cmp     #$26                    // 94EA
        bcs     fc_more_files           // 94EC
        jmp     l945A                   // 94EE
fc_more_files:
        jsr     print_inline            // 94F1
        .byte   $0D,$0D                 // 94F4
        .text   "... MORE FILES ..."    // 94F6
        .byte   $0D,$0D,$00             // 9508
l950B:
        jsr     k_closeser              // 950B
l950E:
        ldx     #$03                    // 950E
        ldy     #$08                    // 9510
        jsr     SETNAM                  // 9512
        lda     #$00                    // 9515
        sta     $03EF                   // 9517
        sta     $02                     // 951A
l951C:
        lda     $BB                     // 951C
        sta     $FB                     // 951E
        lda     $BC                     // 9520
        sta     $FC                     // 9522
        lda     #$00                    // 9524
        sta     $8B                     // 9526
        sta     $09B0                   // 9528
        sta     $AE                     // 952B
        lda     #$0A                    // 952D
        sta     $09B1                   // 952F
        sta     $AF                     // 9532
        ldx     $03EF                   // 9534
        inc     $03EF                   // 9537
        lda     $03F0,x                 // 953A
        bne     l9542                   // 953D
        jmp     l93FD                   // 953F
l9542:
        sta     $FD                     // 9542
        sta     $FE                     // 9544
        lda     $02                     // 9546
        beq     l954D                   // 9548
        jsr     s98AD                   // 954A
l954D:
        lda     #$01                    // 954D
        sta     $02                     // 954F
        jsr     fc_get_len              // 9551
l9554:
        ldx     $F9                     // 9554
        ldy     #$00                    // 9556
        jsr     SETLFS                  // 9558
        ldx     $AE                     // 955B
        ldy     $AF                     // 955D
        stx     $C3                     // 955F
        sty     $C4                     // 9561
        lda     #$80                    // 9563
        sta     $9D                     // 9565
        asl                             // 9567
        sta     $93                     // 9568
        jsr     $F5D2                   // 956A
        lda     #$20                    // 956D
        jsr     CHROUT                  // 956F
        jsr     k_prt_name              // 9572
        asl     $9D                     // 9575
        dec     $B7                     // 9577
        dec     $B7                     // 9579
        lda     #$00                    // 957B
        jsr     fc_load_verify          // 957D
        inc     $B7                     // 9580
        inc     $B7                     // 9582
        bcc     l958B                   // 9584
        lda     #$20                    // 9586
        jsr     fc_status               // 9588
l958B:
        ldx     $8B                     // 958B
        lda     $C3                     // 958D
        sta     $02A7,x                 // 958F
        lda     $C4                     // 9592
        sta     $02A8,x                 // 9594
        lda     $AE                     // 9597
        sta     $09B2,x                 // 9599
        lda     $AF                     // 959C
        sta     $09B3,x                 // 959E
        inx                             // 95A1
        inx                             // 95A2
        stx     $8B                     // 95A3
        jsr     fc_next_name            // 95A5
        dec     $FD                     // 95A8
        bne     l9554                   // 95AA
        jsr     s98AB                   // 95AC
l95AF:
        lda     $FE                     // 95AF
        sta     $FD                     // 95B1
        ldx     $FB                     // 95B3
        ldy     $FC                     // 95B5
        stx     $BB                     // 95B7
        sty     $BC                     // 95B9
        lda     #$00                    // 95BB
        sta     $8B                     // 95BD
        sta     $AE                     // 95BF
        lda     #$0A                    // 95C1
        sta     $AF                     // 95C3
        jsr     fc_get_len              // 95C5
l95C8:
        lda     $AE                     // 95C8
        sta     $C1                     // 95CA
        lda     $AF                     // 95CC
        sta     $C2                     // 95CE
        ldx     $8B                     // 95D0
        lda     $09B2,x                 // 95D2
        sta     $AE                     // 95D5
        lda     $02A7,x                 // 95D7
        sta     $C3                     // 95DA
        lda     $09B3,x                 // 95DC
        sta     $AF                     // 95DF
        lda     $02A8,x                 // 95E1
        sta     $C4                     // 95E4
        inx                             // 95E6
        inx                             // 95E7
        stx     $8B                     // 95E8
        lda     $FA                     // 95EA
        sta     $BA                     // 95EC
        lda     #$80                    // 95EE
        sta     $9D                     // 95F0
        jsr     bank_call+2             // 95F2
        .word   $8109                   // 95F5 -> bank 2: jt_save2
        lda     $90                     // 95F7
        beq     l95FE                   // 95F9
        jsr     l96EC                   // 95FB
l95FE:
        jsr     fc_next_name            // 95FE
        dec     $FD                     // 9601
        bne     l95C8                   // 9603
        bit     $8C                     // 9605
        bmi     l9630                   // 9607
        jsr     print_inline            // 9609
        .byte   $0D,$0D                 // 960C
        .text   "ANOTHER OUTPUT? (Y/N) "// 960E
        .byte   $00                     // 9624
        jsr     l9722                   // 9625
        bne     l9630                   // 9628
        jsr     ins_output              // 962A
        jmp     l95AF                   // 962D
l9630:
        lda     $BB                     // 9630
        bne     l9636                   // 9632
        dec     $BC                     // 9634
l9636:
        dec     $BB                     // 9636
        jmp     l951C                   // 9638
fc_next_name:
        lda     $B7                     // 963B
        clc                             // 963D
        adc     $BB                     // 963E
        sta     $BB                     // 9640
        bcc     fc_get_len              // 9642
        inc     $BC                     // 9644
fc_get_len:
        ldy     #$00                    // 9646
        lda     ($BB),y                 // 9648
        sta     $B7                     // 964A
        inc     $BB                     // 964C
        bne     l9652                   // 964E
        inc     $BC                     // 9650
l9652:
        rts                             // 9652
fc_list_entry:
        ldy     #$02                    // 9653
        sty     $8B                     // 9655
        ldy     #$00                    // 9657
        sty     $F8                     // 9659
        sty     $90                     // 965B
l965D:
        jsr     ACPTR                   // 965D
        sta     $C3                     // 9660
        jsr     ACPTR                   // 9662
        sta     $C4                     // 9665
        ldx     $90                     // 9667
        beq     l966E                   // 9669
l966B:
        jmp     k_closeser              // 966B
l966E:
        dec     $8B                     // 966E
        bne     l965D                   // 9670
        ldx     $C3                     // 9672
        ldy     $C4                     // 9674
        jsr     b_linprt                // 9676
        ldy     #$01                    // 9679
        lda     #$20                    // 967B
l967D:
        jsr     CHROUT                  // 967D
        jsr     ACPTR                   // 9680
        cmp     #$22                    // 9683
        bne     l9691                   // 9685
        lda     $F8                     // 9687
        eor     #$FF                    // 9689
        sta     $F8                     // 968B
        lda     #$22                    // 968D
        bne     l9698                   // 968F
l9691:
        ldx     $F8                     // 9691
        beq     l9698                   // 9693
        sta     ($FB),y                 // 9695
        iny                             // 9697
l9698:
        ldx     $90                     // 9698
        bne     l966B                   // 969A
        tax                             // 969C
        bne     l967D                   // 969D
        lda     #$2C                    // 969F
        sta     ($FB),y                 // 96A1
        iny                             // 96A3
        sty     $F7                     // 96A4
        ldy     #$18                    // 96A6
        lda     ($D1),y                 // 96A8
        ora     #$40                    // 96AA
        ldx     #$FE                    // 96AC
        cmp     #$4C                    // 96AE
        bne     l96B6                   // 96B0
        ldx     #$F0                    // 96B2
        lda     #$50                    // 96B4
l96B6:
        bit     $8C                     // 96B6
        bvs     l96C4                   // 96B8
        cmp     #$53                    // 96BA
        beq     l96C4                   // 96BC
        cmp     #$55                    // 96BE
        beq     l96C4                   // 96C0
        lda     #$57                    // 96C2
l96C4:
        ldy     $F7                     // 96C4
        sta     ($FB),y                 // 96C6
        tya                             // 96C8
        ldy     #$00                    // 96C9
        sta     ($FB),y                 // 96CB
        stx     $BF                     // 96CD
        tya                             // 96CF
        ldy     $C3                     // 96D0
        beq     l96E1                   // 96D2
        ldx     #$01                    // 96D4
l96D6:
        clc                             // 96D6
        adc     $BF                     // 96D7
        bcc     l96DC                   // 96D9
        inx                             // 96DB
l96DC:
        dey                             // 96DC
        bne     l96D6                   // 96DD
        stx     $BD                     // 96DF
l96E1:
        ldx     #$F6                    // 96E1
        lda     $BF                     // 96E3
        cmp     #$FE                    // 96E5
        beq     l96EB                   // 96E7
        ldx     #$FF                    // 96E9
l96EB:
        rts                             // 96EB
l96EC:
        lda     #$0D                    // 96EC
fc_status:
        jsr     CHROUT                  // 96EE
        jsr     bank_call+2             // 96F1
        .word   $811B                   // 96F4 -> bank 2: jt_status
        rts                             // 96F6

// bank 2 LOAD or VERIFY
fc_load_verify:
        bit     $033C                   // 96F7
        bmi     l9702                   // 96FA
        jsr     bank_call+2             // 96FC
        .word   $8106                   // 96FF -> bank 2: jt_verify
        rts                             // 9701
l9702:
        jsr     bank_call+2             // 9702
        .word   $8100                   // 9705 -> bank 2: jt_load
        rts                             // 9707
ask_another_disk:
        jsr     print_inline            // 9708
        .byte   $0D,$0D                 // 970B
        .text   "ANOTHER DISK? (Y/N) "  // 970D
        .byte   $00                     // 9721
l9722:
        jsr     get_key                 // 9722
        cmp     #$4E                    // 9725
        beq     l972D                   // 9727
        cmp     #$59                    // 9729
        bne     l9722                   // 972B
l972D:
        jsr     CHROUT                  // 972D
        cmp     #$59                    // 9730
        rts                             // 9732
