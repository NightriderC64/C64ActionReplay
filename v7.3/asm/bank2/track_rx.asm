.filenamespace bank2
//----------------------------------------------------------------------------
// Track loader, C64 side
//----------------------------------------------------------------------------
// Receives whole tracks (sectors in rotation order) and puts the sectors of the file
// together in memory: sector table at $0115 (link track) / $012A (link sector).
// ROM $8408-$864C


// receive 256 bytes into $0200 (unrolled), then the checksum byte
rx_sector_fast:
        lda     #$00                    // 8408
        sta     CIA2_PRA                // 840A
l840D:
        bit     CIA2_PRA                // 840D
        bvc     l840D                   // 8410
        bit     CIA2_PRA                // 8412
        bvc     l841A                   // 8415
        bit     $80                     // 8417
        nop                             // 8419
l841A:
        bit     CIA2_PRA                // 841A
        bvs     l8421                   // 841D
        bit     $80                     // 841F
l8421:
        bit     CIA2_PRA                // 8421
        bvs     l8426                   // 8424
l8426:
        ldy     #$00                    // 8426
l8428:
        bit     CIA2_PRA                // 8428
        bvs     l842F                   // 842B
        bit     $80                     // 842D
l842F:
        nop                             // 842F
        bit     $80                     // 8430
        cmp     #$80                    // 8432
        lda     CIA2_PRA                // 8434
        lsr                             // 8437
        lsr                             // 8438
        ora     CIA2_PRA                // 8439
        lsr                             // 843C
        lsr                             // 843D
        nop                             // 843E
        nop                             // 843F
        ora     CIA2_PRA                // 8440
        lsr                             // 8443
        lsr                             // 8444
        ora     CIA2_PRA                // 8445
        sta     $0200,y                 // 8448
        cmp     #$EA                    // 844B
        lda     CIA2_PRA                // 844D
        lsr                             // 8450
        lsr                             // 8451
        ora     CIA2_PRA                // 8452
        lsr                             // 8455
        lsr                             // 8456
        nop                             // 8457
        iny                             // 8458
        ora     CIA2_PRA                // 8459
        lsr                             // 845C
        lsr                             // 845D
        ora     CIA2_PRA                // 845E
        sta     $0200,y                 // 8461
        cmp     #$EA                    // 8464
        lda     CIA2_PRA                // 8466
        lsr                             // 8469
        lsr                             // 846A
        ora     CIA2_PRA                // 846B
        lsr                             // 846E
        lsr                             // 846F
        nop                             // 8470
        iny                             // 8471
        ora     CIA2_PRA                // 8472
        lsr                             // 8475
        lsr                             // 8476
        ora     CIA2_PRA                // 8477
        sta     $0200,y                 // 847A
        cmp     #$EA                    // 847D
        lda     CIA2_PRA                // 847F
        lsr                             // 8482
        lsr                             // 8483
        ora     CIA2_PRA                // 8484
        lsr                             // 8487
        lsr                             // 8488
        nop                             // 8489
        iny                             // 848A
        ora     CIA2_PRA                // 848B
        lsr                             // 848E
        lsr                             // 848F
        ora     CIA2_PRA                // 8490
        sta     $0200,y                 // 8493
        iny                             // 8496
        beq     l849C                   // 8497
        jmp     l8428                   // 8499
l849C:
        lda     $A9                     // 849C
        sta     CIA2_PRA                // 849E
        jsr     rx_byte                 // 84A1
l84A4:
        eor     $0200,y                 // 84A4
        eor     $0280,y                 // 84A7
        iny                             // 84AA
        bpl     l84A4                   // 84AB
        cmp     #$00                    // 84AD
        rts                             // 84AF

// send command $E0 (read track), X = sector
send_cmd_e0:
        lda     #$E0                    // 84B0

// send command A, track $21, sector X
send_cmd:
        stx     $0C                     // 84B2
        jsr     tx_byte                 // 84B4
        lda     $21                     // 84B7
        jsr     tx_byte                 // 84B9
        lda     $0C                     // 84BC
        jmp     tx_byte                 // 84BE

// start with track 18 sector 1
read_dir_track:
        lda     #$12                    // 84C1
        ldx     #$01                    // 84C3
        sta     $21                     // 84C5
        stx     $22                     // 84C7

// read a whole track: sectors arrive in rotation order
read_track:
        bit     $1F                     // 84C9
        bmi     l8503                   // 84CB
        ldx     #$00                    // 84CD
        jsr     send_cmd_e0             // 84CF
read_track_rx:
        jsr     hook_rts                // 84D2
        ldy     #$15                    // 84D5
        lda     #$FF                    // 84D7
l84D9:
        sta     $0114,y                 // 84D9
        dey                             // 84DC
        bne     l84D9                   // 84DD
        sty     $11                     // 84DF
        jsr     rx_byte                 // 84E1
        cmp     #$16                    // 84E4
        bcs     l8502                   // 84E6
        sta     $13                     // 84E8
l84EA:
        jsr     rx_byte                 // 84EA
        cmp     #$15                    // 84ED
        bcs     l84FF                   // 84EF
        sta     $0C                     // 84F1
        jsr     rx_sector_fast          // 84F3
        beq     l84F9                   // 84F6
        tya                             // 84F8
l84F9:
        jsr     store_sector            // 84F9
        jmp     l84EA                   // 84FC
l84FF:
        lda     #$00                    // 84FF
        clc                             // 8501
l8502:
        rts                             // 8502
l8503:
        rts                             // 8503

// command $80: read one sector (retry path)
read_one_sector:
        lda     #$80                    // 8504
        jsr     send_cmd                // 8506
        jsr     rx_byte                 // 8509
        bpl     l8514                   // 850C
        dec     VIC_BORDER              // 850E
        jmp     l8803                   // 8511
l8514:
        pha                             // 8514
        ldy     #$00                    // 8515
l8517:
        jsr     rx_byte                 // 8517
        sta     $0200,y                 // 851A
        iny                             // 851D
        bne     l8517                   // 851E
        pla                             // 8520

// file the received sector: link table, copy via $013F
store_sector:
        sta     $24                     // 8521
        bne     l8541                   // 8523
        inc     $11                     // 8525
        lda     $1C                     // 8527
        bne     l8541                   // 8529
        ldx     $0C                     // 852B
        cpx     $22                     // 852D
        bne     l8541                   // 852F
        inc     $1C                     // 8531
        jsr     set_load_addr           // 8533
        lda     $AE                     // 8536
        sec                             // 8538
        sbc     #$04                    // 8539
        sta     $AE                     // 853B
        bcs     l8541                   // 853D
        dec     $AF                     // 853F
l8541:
        ldx     $0C                     // 8541
        cpx     #$16                    // 8543
        bcs     l8557                   // 8545
        lda     $0200                   // 8547
        and     #$7F                    // 854A
        ora     $24                     // 854C
        sta     $0115,x                 // 854E
        lda     $0201                   // 8551
        sta     $012A,x                 // 8554
l8557:
        ldy     #$00                    // 8557
        sty     $0F                     // 8559
        lda     $0C                     // 855B
        clc                             // 855D
        adc     $0E                     // 855E
        sta     $10                     // 8560
        jmp     $013F                   // 8562

// load address from the first block (or $C3/$C4 for LOAD"",8)
set_load_addr:
        lda     $0203                   // 8565
        ldx     $0202                   // 8568
s856B:
        sta     $AF                     // 856B
        stx     $AE                     // 856D
set_load_addr_xy:
        ldy     $B9                     // 856F
        bne     l857B                   // 8571
        ldy     $C3                     // 8573
        sty     $AE                     // 8575
        ldy     $C4                     // 8577
        sty     $AF                     // 8579
l857B:
        stx     $C3                     // 857B
        sta     $C4                     // 857D
        lda     $AF                     // 857F
        cmp     #$03                    // 8581
        bcs     l858A                   // 8583
        lda     #$FF                    // 8585
        sta     $90                     // 8587
        rts                             // 8589
l858A:
        lda     $0288                   // 858A
        pha                             // 858D
        lda     $0286                   // 858E
        pha                             // 8591
        lda     $0A                     // 8592
        sta     $0288                   // 8594
        lda     $09                     // 8597
        sta     $0286                   // 8599
        jsr     $F5D2                   // 859C
        jsr     print_end_addr          // 859F
        pla                             // 85A2
        sta     $0286                   // 85A3
        pla                             // 85A6
        sta     $0288                   // 85A7
        sec                             // 85AA
        rts                             // 85AB

// follow the sector chain, reading tracks as needed
load_chain:
        ldy     #$FF                    // 85AC
l85AE:
        iny                             // 85AE
        sty     $12                     // 85AF
l85B1:
        ldy     $12                     // 85B1
        ldx     $22                     // 85B3
        lda     $0115,x                 // 85B5
        bpl     l85C6                   // 85B8
        inc     VIC_BORDER              // 85BA
        jsr     read_one_sector         // 85BD
        dec     VIC_BORDER              // 85C0
        jmp     l85B1                   // 85C3
l85C6:
        txa                             // 85C6
        sta     $0100,y                 // 85C7
        lda     $012A,x                 // 85CA
        sta     $22                     // 85CD
        lda     $0115,x                 // 85CF
        cmp     $21                     // 85D2
        beq     l85AE                   // 85D4
        sta     $21                     // 85D6
        tay                             // 85D8
        beq     l85DE                   // 85D9
        jsr     send_cmd_e0             // 85DB
l85DE:
        sty     $11                     // 85DE
l85E0:
        ldy     $11                     // 85E0
        inc     $11                     // 85E2
        lda     $0100,y                 // 85E4
        tay                             // 85E7
        clc                             // 85E8
        adc     $0E                     // 85E9
        sta     $10                     // 85EB
        lda     $0115,y                 // 85ED
        bne     l85F9                   // 85F0
        ldx     $012A,y                 // 85F2
        inx                             // 85F5
        stx     $0187                   // 85F6
l85F9:
        jsr     copy_sector_mem         // 85F9
        sec                             // 85FC
        sbc     $0D                     // 85FD
        jsr     add_ae                  // 85FF
        lda     #$02                    // 8602
        cmp     $0D                     // 8604
        sta     $0D                     // 8606
        bcs     l860D                   // 8608
        jsr     add_ae                  // 860A
l860D:
        dec     $12                     // 860D
        bpl     l85E0                   // 860F
        lda     $21                     // 8611
        beq     l861D                   // 8613
        jsr     read_track_rx           // 8615
        bmi     l861D                   // 8618
        jmp     load_chain              // 861A
l861D:
        lda     #$02                    // 861D
add_ae:
        clc                             // 861F
        adc     $AE                     // 8620
        sta     $AE                     // 8622
        bcc     l8628                   // 8624
        inc     $AF                     // 8626
l8628:
        rts                             // 8628

// copy sector to memory, under ROM/I/O when needed
copy_sector_mem:
        ldy     $0D                     // 8629
        tax                             // 862B
        beq     l864A                   // 862C
        lda     $93                     // 862E
        bne     l864A                   // 8630
        lda     $AF                     // 8632
        cmp     #$E0                    // 8634
        bcs     l8644                   // 8636
        cmp     #$7F                    // 8638
        bcc     l8644                   // 863A
        cmp     #$A0                    // 863C
        bcc     l864A                   // 863E
        cmp     #$CF                    // 8640
        bcs     l8647                   // 8642
l8644:
        jmp     $0165                   // 8644
l8647:
        jmp     $014E                   // 8647
l864A:
        jmp     $0173                   // 864A
