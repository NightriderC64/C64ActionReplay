.filenamespace bank2
//----------------------------------------------------------------------------
// WARP load receiver
//----------------------------------------------------------------------------
// Receives 80 groups of 3 bytes per warp sector, decoded by code copied to $0200.
// ROM $8300-$8407


// receive one warp sector (80 groups of 3 bytes) onto the stack page
warp_rx_sector:
        lda     #$07                    // 8300
        sta     CIA2_PRA                // 8302
l8305:
        bit     CIA2_PRA                // 8305
        bvc     l8305                   // 8308
        bit     CIA2_PRA                // 830A
        bvc     l8312                   // 830D
        bit     $80                     // 830F
        nop                             // 8311
l8312:
        bit     CIA2_PRA                // 8312
        bvs     l8319                   // 8315
        bit     $80                     // 8317
l8319:
        bit     CIA2_PRA                // 8319
        bvs     l831E                   // 831C
l831E:
        nop                             // 831E
        nop                             // 831F
        nop                             // 8320
        nop                             // 8321
        nop                             // 8322
        nop                             // 8323
        ldy     #$50                    // 8324
l8326:
        lda     CIA2_PRA                // 8326
        lsr                             // 8329
        lsr                             // 832A
        eor     CIA2_PRA                // 832B
        lsr                             // 832E
        lsr                             // 832F
        eor     CIA2_PRA                // 8330
        lsr                             // 8333
        lsr                             // 8334
        eor     CIA2_PRA                // 8335
        pha                             // 8338
        lda     CIA2_PRA                // 8339
        lsr                             // 833C
        lsr                             // 833D
        eor     CIA2_PRA                // 833E
        lsr                             // 8341
        lsr                             // 8342
        eor     CIA2_PRA                // 8343
        lsr                             // 8346
        lsr                             // 8347
        eor     CIA2_PRA                // 8348
        pha                             // 834B
        lda     CIA2_PRA                // 834C
        lsr                             // 834F
        lsr                             // 8350
        eor     CIA2_PRA                // 8351
        lsr                             // 8354
        lsr                             // 8355
        eor     CIA2_PRA                // 8356
        lsr                             // 8359
        lsr                             // 835A
        eor     CIA2_PRA                // 835B
        pha                             // 835E
        nop                             // 835F
        bit     $80                     // 8360
        bit     CIA2_PRA                // 8362
        bvc     l8367                   // 8365
l8367:
        nop                             // 8367
        dey                             // 8368
        bpl     l8326                   // 8369
        bit     $80                     // 836B
        ldy     #$F0                    // 836D
        lda     $3C                     // 836F
        bne     l8375                   // 8371
        dec     $3D                     // 8373
l8375:
        dec     $3C                     // 8375
        lda     $3C                     // 8377
        ora     $3D                     // 8379
        bne     l8387                   // 837B
l837D:
        cpy     $35                     // 837D
        beq     l8387                   // 837F
        pla                             // 8381
        dey                             // 8382
        bne     l837D                   // 8383
        beq     warp_rx_check           // 8385
l8387:
        sty     $A6                     // 8387
        jmp     $0200                   // 8389

// copied to $0200: store decoded bytes (LOAD)
d_warp_store_load:
        .byte   $E6,$01,$68,$49,$F9,$88,$91,$AE// 838C
        .byte   $D0,$F8,$C6,$01         // 8394
l8398:
        jmp     warp_rx_check           // 8398

// checksum, next sector
warp_rx_check:
        pla                             // 839B
        pla                             // 839C
        pla                             // 839D
        eor     #$F9                    // 839E
        and     #$3F                    // 83A0
        beq     l83AC                   // 83A2
        ldx     #$03                    // 83A4
l83A6:
        txa                             // 83A6
        ora     $90                     // 83A7
        sta     $90                     // 83A9
        rts                             // 83AB
l83AC:
        lda     $AE                     // 83AC
        clc                             // 83AE
        adc     $A6                     // 83AF
        sta     $AE                     // 83B1
        bcc     l83B7                   // 83B3
        inc     $AF                     // 83B5
l83B7:
        ldx     #$40                    // 83B7
        lda     $3C                     // 83B9
        ora     $3D                     // 83BB
        beq     l83A6                   // 83BD
l83BF:
        jmp     warp_rx_sector          // 83BF
d_txt_movecursor:
        .byte   $93                     // 83C2
        .text   "  MOVE CURSOR OVER NAME - PRESS RETURN"// 83C3
        .byte   $0D,$0D,$00             // 83E9

// copied to $0200: compare decoded bytes (VERIFY)
d_warp_store_verify:
        .byte   $E6,$01,$68,$49,$F9,$88,$51,$AE// 83EC
        .byte   $05,$90,$85,$90,$98,$D0,$F3,$A5// 83F4
        .byte   $90,$F0,$04,$A9,$30,$85,$90,$C6// 83FC
        .byte   $01                     // 8404
        jmp     warp_rx_check           // 8405
