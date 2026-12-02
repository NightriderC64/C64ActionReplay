.filenamespace bank2
//----------------------------------------------------------------------------
// 2-bit sender C64 -> drive
//----------------------------------------------------------------------------
// Sends a byte or a 256 byte page with the 2-bit protocol, timed against badlines.
// ROM $8239-$829B


// send A to the drive (2-bit), waits for CLK released
tx_byte:
        ldy     #$FF                    // 8239
l823B:
        bit     CIA2_PRA                // 823B
        bvc     l823B                   // 823E
        bvs     l824C                   // 8240

// send 256 bytes from ($22) to the drive
tx_page:
        ldy     #$00                    // 8242
l8244:
        bit     CIA2_PRA                // 8244
        bvc     l8244                   // 8247
l8249:
        lda     ($22),y                 // 8249
        nop                             // 824B
l824C:
        pha                             // 824C
        lsr                             // 824D
        lsr                             // 824E
        lsr                             // 824F
        lsr                             // 8250
        tax                             // 8251
        sec                             // 8252
l8253:
        lda     VIC_RASTER              // 8253
        sbc     $AA                     // 8256
        bcc     l825E                   // 8258
        and     #$07                    // 825A
        beq     l8253                   // 825C
l825E:
        lda     $A8                     // 825E
        sta     CIA2_PRA                // 8260
        lda     d_tx_tab,x              // 8263
        sta     CIA2_PRA                // 8266
        lsr                             // 8269
        lsr                             // 826A
        and     #$F7                    // 826B
        sta     CIA2_PRA                // 826D
        pla                             // 8270
        and     #$0F                    // 8271
        tax                             // 8273
        lda     d_tx_tab,x              // 8274
        sta     CIA2_PRA                // 8277
        lsr                             // 827A
        lsr                             // 827B
        and     #$F7                    // 827C
        sta     CIA2_PRA                // 827E
        lda     $A9                     // 8281
        nop                             // 8283
        nop                             // 8284
        iny                             // 8285
        sta     CIA2_PRA                // 8286
        bne     l8249                   // 8289
        rts                             // 828B

// nybble -> $DD00 bit pattern
d_tx_tab:
        .byte   $07,$87,$27,$A7,$47,$C7,$67,$E7// 828C
        .byte   $17,$97,$37,$B7,$57,$D7,$77,$F7// 8294
