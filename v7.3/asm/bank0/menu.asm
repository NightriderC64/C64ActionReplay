.filenamespace bank0
//----------------------------------------------------------------------------
// Freeze menu: screen, header texts, key dispatch
//----------------------------------------------------------------------------
// Keys in menu_keys, handlers in menu_handlers (exact addresses, entered with RTI).
// ROM $848D-$87EB

menu_screen_init:
        ldx     #$00                    // 848D
        lda     $08EB                   // 848F
        and     #$08                    // 8492
        beq     l8497                   // 8494
        inx                             // 8496
l8497:
        jsr     s8572                   // 8497
        jsr     s8560                   // 849A
        jsr     s850C                   // 849D
        ldx     #$0E                    // 84A0
l84A2:
        lda     $082D,x                 // 84A2
        sta     $2D,x                   // 84A5
        dex                             // 84A7
        bpl     l84A2                   // 84A8
        lda     $082E                   // 84AA
        sta     $0833                   // 84AD
        lda     $082F                   // 84B0
        sta     $0834                   // 84B3
        ldx     #$31                    // 84B6
        ldy     #$C4                    // 84B8
        jsr     s84C0                   // 84BA
        inx                             // 84BD
        ldy     #$D4                    // 84BE
s84C0:
        jsr     s84C6                   // 84C0
        inx                             // 84C3
        iny                             // 84C4
        iny                             // 84C5
s84C6:
        lda     $0800,x                 // 84C6
        and     #$41                    // 84C9
        lsr                             // 84CB
        bne     l84DD                   // 84CC
        bcc     l84DD                   // 84CE
        lda     $0801,y                 // 84D0
        clc                             // 84D3
        adc     #$0A                    // 84D4
        bcc     l84DA                   // 84D6
        lda     #$FF                    // 84D8
l84DA:
        sta     $0801,y                 // 84DA
l84DD:
        rts                             // 84DD
s84DE:
        sei                             // 84DE
        ldx     #$00                    // 84DF
l84E1:
        lda     $08C0,x                 // 84E1
        sta     CIA1_PRA,x              // 84E4
        lda     $08D0,x                 // 84E7
        sta     CIA2_PRA,x              // 84EA
        inx                             // 84ED
        cpx     #$10                    // 84EE
        bne     l84E1                   // 84F0
        lda     $08EC                   // 84F2
        and     #$80                    // 84F5
        ora     #$0F                    // 84F7
        sta     SID_VOL                 // 84F9
        jsr     s87EC                   // 84FC
        lda     $08AA                   // 84FF
        sta     VIC_IRQEN               // 8502
        lda     $08A1                   // 8505
        sta     VIC_CR1                 // 8508
        rts                             // 850B
s850C:
        ldx     #$03                    // 850C
l850E:
        ldy     $0837,x                 // 850E
        lda     $08C4,x                 // 8511
        sta     $0837,x                 // 8514
        tya                             // 8517
        sta     $08C4,x                 // 8518
        ldy     $0833,x                 // 851B
        lda     $08D4,x                 // 851E
        sta     $0833,x                 // 8521
        tya                             // 8524
        sta     $08D4,x                 // 8525
        cpx     #$03                    // 8528
        bcs     l8546                   // 852A
        lda     $082D,x                 // 852C
        cmp     #$FF                    // 852F
        bne     l8539                   // 8531
        lda     $08DD,x                 // 8533
        sta     $082D,x                 // 8536
l8539:
        lda     $0830,x                 // 8539
        cmp     #$FF                    // 853C
        bne     l8546                   // 853E
        lda     $08CD,x                 // 8540
        sta     $0830,x                 // 8543
l8546:
        dex                             // 8546
        bpl     l850E                   // 8547
        lda     #$7F                    // 8549
        sta     $08CD                   // 854B
        sta     $08DD                   // 854E
        lda     #$18                    // 8551
        sta     $08CE                   // 8553
        sta     $08CF                   // 8556
        sta     $08DE                   // 8559
        sta     $08DF                   // 855C
        rts                             // 855F
s8560:
        sei                             // 8560
        ldx     #$0E                    // 8561
        lda     #$00                    // 8563
l8565:
        sta     CIA1_PRB,x              // 8565
        sta     CIA2_PRB,x              // 8568
        sta     VIC_CR1,x               // 856B
        dex                             // 856E
        bpl     l8565                   // 856F
        rts                             // 8571
s8572:
        ldy     #$3F                    // 8572
l8574:
        lda     e8580-1,y               // 8574
        sta     $03FF,y                 // 8577
        dey                             // 857A
        bne     l8574                   // 857B
        jmp     $0400                   // 857D
e8580:
        lda     #$23                    // 8580
        sta     AR_CTRL                 // 8582
l8585:
        lda     io2_signature+ULTIMAX,y // 8585 ROM I/O-2 page (ultimax, $DE00=$23) -> cart RAM
        sta     cram_io2,y              // 8588
        iny                             // 858B
        cpy     #$F7                    // 858C
        bne     l8585                   // 858E
        ldy     #$07                    // 8590
l8592:
        txa                             // 8592
        sta     cram_io2,y              // 8593
        bmi     l859D                   // 8596
        beq     l85A0                   // 8598
        lda     io2_signature+ULTIMAX,y // 859A
l859D:
        sta     cram_io2+$F8,y          // 859D
l85A0:
        dey                             // 85A0
        bpl     l8592                   // 85A1
        jmp     l9FB7                   // 85A3
        .byte   $85,$AC,$84             // 85A6
e85A9:
        lda     $09A2                   // 85A9
        ldy     #$0A                    // 85AC
        clc                             // 85AE
        jsr     PLOT                    // 85AF
        lda     #$41                    // 85B2
        sta     $AA                     // 85B4
        sty     $AE                     // 85B6
l85B8:
        ldy     $AE                     // 85B8
        clc                             // 85BA
        jsr     PLOT                    // 85BB
        ldy     #$00                    // 85BE
        lda     ($AC),y                 // 85C0
        beq     l85E2                   // 85C2
        lda     $AA                     // 85C4
        inc     $AA                     // 85C6
        jsr     CHROUT                  // 85C8
        jsr     print_inline_y          // 85CB
        .byte   $2E,$20,$00             // 85CE
l85D1:
        lda     ($AC),y                 // 85D1
        php                             // 85D3
        and     #$7F                    // 85D4
        jsr     CHROUT                  // 85D6
        jsr     $FCDB                   // 85D9
        plp                             // 85DC
        bpl     l85D1                   // 85DD
        inx                             // 85DF
        bne     l85B8                   // 85E0
l85E2:
        sta     $C6                     // 85E2
        cli                             // 85E4
l85E5:
        jsr     GETIN                   // 85E5
        cmp     #$41                    // 85E8
        bcc     l85E5                   // 85EA
        cmp     $AA                     // 85EC
        bcs     l85E5                   // 85EE
        sec                             // 85F0
        sbc     #$41                    // 85F1
        tax                             // 85F3
        rts                             // 85F4

// PLOT, then the inline text
print_at:
        clc                             // 85F5
        jsr     PLOT                    // 85F6
print_inline_y:
        sty     $24                     // 85F9

// text after the JSR, 0 ends; $01 n = n spaces, '*' = ' - '
print_inline:
        pla                             // 85FB
        sta     $22                     // 85FC
        pla                             // 85FE
        sta     $23                     // 85FF
        lda     $D6                     // 8601
        sta     $25                     // 8603
        ldy     #$00                    // 8605
l8607:
        iny                             // 8607
        lda     ($22),y                 // 8608
        beq     l862F                   // 860A
        cmp     #$01                    // 860C
        bne     l861C                   // 860E
        iny                             // 8610
        lda     ($22),y                 // 8611
        tax                             // 8613
l8614:
        jsr     s863F                   // 8614
        dex                             // 8617
        bne     l8614                   // 8618
        beq     l8607                   // 861A
l861C:
        cmp     #$2A                    // 861C
        bne     l862A                   // 861E
        jsr     s863F                   // 8620
        lda     #$2D                    // 8623
        jsr     CHROUT                  // 8625
        lda     #$20                    // 8628
l862A:
        jsr     CHROUT                  // 862A
        bcc     l8607                   // 862D
l862F:
        tya                             // 862F
        clc                             // 8630
        adc     $22                     // 8631
        tay                             // 8633
        lda     $23                     // 8634
        adc     #$00                    // 8636
        pha                             // 8638
        tya                             // 8639
        pha                             // 863A
        ldy     $24                     // 863B
        clc                             // 863D
        rts                             // 863E
s863F:
        lda     #$20                    // 863F
        jmp     CHROUT                  // 8641

// ACTION REPLAY V7.3 PROFESSIONAL
print_title:
        jsr     s88D4                   // 8644
        jsr     print_inline_y          // 8647
        .byte   $93                     // 864A
        .text   "    ACTION REPLAY V7.3  PROFESSIONAL"// 864B
        .byte   $0D,$0D,$01,$07         // 866F
        .text   "DISTRIBUTED BY ATRAX  1991"// 8673
        .byte   $0D,$0D,$0D,$00         // 868D
        clc                             // 8691
s8692:
        ldx     #$25                    // 8692
        lda     #$63                    // 8694
l8696:
        sta     $04A1,x                 // 8696
        bcc     l86A1                   // 8699
        sta     $0519,x                 // 869B
        sta     $0631,x                 // 869E
l86A1:
        dex                             // 86A1
        bpl     l8696                   // 86A2
        rts                             // 86A4
print_menu:
        lda     #<warm_start            // 86A5
        ldy     #>warm_start            // 86A7
        sta     $0334                   // 86A9
        sty     $0335                   // 86AC
        jsr     print_inline_y          // 86AF
        .text   " F1*BACKUP  F3*RESTART  F7*SCREEN"// 86B2
        .byte   $0D,$0D,$0D             // 86D3
        .text   " M*MONITOR"            // 86D6
        .byte   $01,$0B                 // 86E0
        .text   "E*POKES"               // 86E2
        .byte   $0D                     // 86E9
        .text   " D*DIRECTORY"          // 86EA
        .byte   $01,$09                 // 86F6
        .text   "T*MODIFY TEXT"         // 86F8
        .byte   $0D                     // 8705
        .text   " P*PARAMETERS"         // 8706
        .byte   $01,$08                 // 8713
        .text   "H*PRINTER DUMP"        // 8715
        .byte   $0D                     // 8723
        .text   " V*VIEW SPRITES"       // 8724
        .byte   $01,$06                 // 8733
        .text   "S*PICTURE SAVE"        // 8735
        .byte   $0D                     // 8743
        .text   " K*SPRITE KILLER"      // 8744
        .byte   $01,$05                 // 8754
        .text   "L*TURBO LINKER"        // 8756
        .byte   $0D,$0D,$0D,$00         // 8764

// main loop of the freeze menu
freeze_menu:
        sec                             // 8768
        jsr     s8692                   // 8769
l876C:
        jsr     wait_key                // 876C
        ldx     #$0E                    // 876F
l8771:
        cmp     menu_keys,x             // 8771
        beq     l877B                   // 8774
        dex                             // 8776
        bpl     l8771                   // 8777
        bmi     l876C                   // 8779
l877B:
        stx     $3F                     // 877B
        txa                             // 877D
        asl                             // 877E
        tax                             // 877F
        lda     menu_handlers+1,x       // 8780
        pha                             // 8783
        lda     menu_handlers,x         // 8784
        pha                             // 8787
        php                             // 8788
        jsr     s9E38                   // 8789
        rti                             // 878C

// F1 F3 F7 F5 <- M E D T P H V S K L
menu_keys:
        .byte   $85,$86,$88,$87,$5F,$4D,$45,$44// 878D
        .byte   $54,$50,$48,$56,$53,$4B,$4C// 8795

// exact addresses, entered through RTI
menu_handlers:
        .word   menu_backup             // 879C
        .word   menu_restart            // 879E
        .word   menu_f7_screen          // 87A0
        .word   menu_backup             // 87A2
        .word   menu_arrow              // 87A4
        .word   menu_monitor            // 87A6
        .word   menu_pokes              // 87A8
        .word   menu_directory          // 87AA
        .word   menu_modify_text        // 87AC
        .word   menu_parameters         // 87AE
        .word   menu_printer_dump       // 87B0
        .word   menu_view_sprites       // 87B2
        .word   menu_picture_save       // 87B4
        .word   menu_sprite_killer      // 87B6
        .word   menu_linker             // 87B8

// <-: JMP ($087E)
menu_arrow:
        jmp     ($087E)                 // 87BA

// D: directory (bank 2)
menu_directory:
        lda     #$08                    // 87BD
        cmp     $0877                   // 87BF
        bcc     l87C6                   // 87C2
        sta     $BA                     // 87C4
l87C6:
        jsr     bank_call+2             // 87C6
        .word   bank2.jt_dir            // 87C9 -> bank 2: jt_dir
press_key:
        jsr     print_inline_y          // 87CB
        .byte   $0D                     // 87CE
        .text   "PRESS A KEY"           // 87CF
        .byte   $00                     // 87DA
wait_key:
        lda     #$00                    // 87DB
        sta     $C6                     // 87DD
        cli                             // 87DF
l87E0:
        jsr     GETIN                   // 87E0
        beq     l87E0                   // 87E3
        cmp     #$03                    // 87E5
        bne     l8815                   // 87E7
        jmp     ($0334)                 // 87E9
