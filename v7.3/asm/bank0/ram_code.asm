.filenamespace bank0
//----------------------------------------------------------------------------
// Memory configuration and code run from RAM
//----------------------------------------------------------------------------
// Parts copied to $0500 / $0100 (memory test, restart of the frozen program).
// ROM $8187-$8383

l8187:
        stx     $02                     // 8187
        ldx     #$FF                    // 8189
        jsr     s8572                   // 818B
        ldx     $02                     // 818E
        ldy     #$7F                    // 8190
l8192:
        lda     $819D,y                 // 8192
        sta     $04FF,y                 // 8195
        dey                             // 8198
        bne     l8192                   // 8199
        jmp     $0500                   // 819B
e819E:
        sei                             // 819E
        inc     $01                     // 819F
        txa                             // 81A1
        beq     l81BB                   // 81A2
        sty     $02                     // 81A4
        lda     #$BD                    // 81A6
l81A8:
        stx     $03                     // 81A8
l81AA:
        sta     ($02),y                 // 81AA
        iny                             // 81AC
        bne     l81AA                   // 81AD
l81AF:
        inx                             // 81AF
        beq     l81B8                   // 81B0
        cpx     #$05                    // 81B2
        beq     l81AF                   // 81B4
        bne     l81A8                   // 81B6
l81B8:
        sty     $D07F                   // 81B8
l81BB:
        dec     $01                     // 81BB
        lda     #$55                    // 81BD
        sta     $A000                   // 81BF
        stx     VIC_CR2                 // 81C2
        jsr     k_ioinit                // 81C5
        jsr     s8150                   // 81C8
        jsr     $FD15                   // 81CB
        lda     #$06                    // 81CE
        sta     AR_CTRL                 // 81D0
        jmp     $FCFB                   // 81D3
e81D6:
        sei                             // 81D6
        inc     $01                     // 81D7
        lda     #$01                    // 81D9
        sta     $FC                     // 81DB
        ldy     #$FF                    // 81DD
        sty     $FB                     // 81DF
        iny                             // 81E1
        sty     $FD                     // 81E2
        lda     $D000                   // 81E4
        pha                             // 81E7
        lda     $CFFF                   // 81E8
        eor     #$FF                    // 81EB
        sta     $D000                   // 81ED
        lda     #$3E                    // 81F0
l81F2:
        sta     $FA                     // 81F2
l81F4:
        sec                             // 81F4
        tya                             // 81F5
        adc     $FB                     // 81F6
        sta     $FB                     // 81F8
        bcc     l820C                   // 81FA
        inc     $FC                     // 81FC
        beq     l826D                   // 81FE
        lda     $FC                     // 8200
        cmp     $F8                     // 8202
        bne     l820C                   // 8204
        inc     $FC                     // 8206
        lda     #$60                    // 8208
        sta     $FB                     // 820A
l820C:
        ldy     #$1F                    // 820C
        lda     ($FB),y                 // 820E
l8210:
        dey                             // 8210
        bmi     l8219                   // 8211
        cmp     ($FB),y                 // 8213
        bne     l81F4                   // 8215
        beq     l8210                   // 8217
l8219:
        ldy     $FA                     // 8219
        beq     l8250                   // 821B
l821D:
        cmp     ($FB),y                 // 821D
        bne     l8250                   // 821F
e8221:
        dey                             // 8221
        cpy     #$1F                    // 8222
        bne     l821D                   // 8224
        ldy     $FA                     // 8226
        cpy     #$38                    // 8228
        beq     l8242                   // 822A
        sta     $3D                     // 822C
        ldx     $FC                     // 822E
        cpx     #$D0                    // 8230
        bcc     l8238                   // 8232
        cpx     #$E0                    // 8234
        bcc     l8250                   // 8236
l8238:
        stx     $2C                     // 8238
        lda     $FB                     // 823A
        sta     $2B                     // 823C
        lda     #$38                    // 823E
        bne     l81F2                   // 8240
l8242:
        sta     $3E                     // 8242
        lda     $FC                     // 8244
        sta     $3C                     // 8246
        lda     $FB                     // 8248
        sta     $3B                     // 824A
        lda     #$00                    // 824C
        beq     l81F2                   // 824E
l8250:
        ldx     $FD                     // 8250
        cpx     #$05                    // 8252
        beq     l8269                   // 8254
        sta     $0C,x                   // 8256
        inc     $FD                     // 8258
        txa                             // 825A
        asl                             // 825B
        tax                             // 825C
        lda     $FB                     // 825D
        sta     $02,x                   // 825F
        lda     $FC                     // 8261
        sta     $03,x                   // 8263
        ldy     #$1F                    // 8265
        bne     l81F4                   // 8267
l8269:
        lda     $FA                     // 8269
        bne     l81F4                   // 826B
l826D:
        pla                             // 826D
        sta     $D000                   // 826E
        dec     $01                     // 8271
        rts                             // 8273
e8274:
        stx     AR_CTRL                 // 8274
        bit     $80                     // 8277
l8279:
        ldy     #$1F                    // 8279
l827B:
        dec     $010B                   // 827B
        lda     cart_vectors            // 827E
        inc     $01                     // 8281
        sta     ($0A),y                 // 8283
        dec     $01                     // 8285
        dey                             // 8287
        bpl     l827B                   // 8288
        dec     $0110                   // 828A
e828D:
        dec     $0110                   // 828D
        bne     l8279                   // 8290
        ldy     #$38                    // 8292
l8294:
        lda     cart_vectors+2,y        // 8294
        inc     $01                     // 8297
        sta     ($3B),y                 // 8299
        dec     $01                     // 829B
        cpy     #$1A                    // 829D
        bcs     l82A7                   // 829F
        lda     $0156,y                 // 82A1
        sta.abs $0011,y                 // 82A4
l82A7:
        dey                             // 82A7
        bpl     l8294                   // 82A8
        lda     #$00                    // 82AA
        sta     AR_CTRL                 // 82AC
        inc     $01                     // 82AF
        ldy     #$3E                    // 82B1
l82B3:
        lda     $0170,y                 // 82B3
        cmp     #$BB                    // 82B6
        bne     l82C2                   // 82B8
        dec     $014A                   // 82BA
        ldx     $01B6                   // 82BD
        lda     $00,x                   // 82C0
l82C2:
        sta     ($2B),y                 // 82C2
        dey                             // 82C4
        bpl     l82B3                   // 82C5
        dec     $01                     // 82C7
        rts                             // 82C9
e82CA:
        ldy     #$1F                    // 82CA
        stx     $18                     // 82CC
        stx     $20                     // 82CE
l82D0:
        lda     ($0A),y                 // 82D0
        dec     $1C                     // 82D2
        sta     $00                     // 82D4
        lda     $10                     // 82D6
        sta     ($0A),y                 // 82D8
        dey                             // 82DA
        bpl     l82D0                   // 82DB
        dec     $1E                     // 82DD
        dex                             // 82DF
        dex                             // 82E0
        bne     e82CA                   // 82E1
        jmp     $01E6                   // 82E3
e82E6:
        ldx     #$02                    // 82E6
l82E8:
        lda     $2D,x                   // 82E8
        sta     CIA2_ICR,x              // 82EA
        lda     $30,x                   // 82ED
        sta     CIA1_ICR,x              // 82EF
        dex                             // 82F2
        nop                             // 82F3
        nop                             // 82F4
        bpl     l82E8                   // 82F5
        ldx     #$03                    // 82F7
l82F9:
        lda     $33,x                   // 82F9
        sta     CIA2_TALO,x             // 82FB
        lda     $37,x                   // 82FE
        sta     CIA1_TALO,x             // 8300
        dex                             // 8303
        bpl     l82F9                   // 8304
        dec     $01                     // 8306
        ldx     #$38                    // 8308
l830A:
        lda     $BBBB,x                 // 830A
        sta     $02,x                   // 830D
        lda     #$BB                    // 830F
        sta     $BBBB,x                 // 8311
        dex                             // 8314
        bpl     l830A                   // 8315
        inc     $01                     // 8317
        lda     #$BB                    // 8319
        ldy     #$3E                    // 831B
        ldx     #$BB                    // 831D
        jmp     $01BB                   // 831F
        .byte   $3B,$3C,$3E,$3B,$3C,$3D,$E7// 8322
e8329:
        sbc     #$78                    // 8329
        lda     $2B                     // 832B
        sta     $0149                   // 832D
        lda     $2C                     // 8330
        sta     $014A                   // 8332
        lda     $E4                     // 8335
        sta     $0155                   // 8337
        lda     $E5                     // 833A
        sta     $0157                   // 833C
        lda     $E8                     // 833F
        and     #$03                    // 8341
        cmp     #$03                    // 8343
        beq     l8359                   // 8345
        ldy     #$A9                    // 8347
        sty     $014E                   // 8349
        sta     $014F                   // 834C
        lda     #$85                    // 834F
        sta     $0150                   // 8351
        lda     #$00                    // 8354
        sta     $0151                   // 8356
l8359:
        ldy     #$11                    // 8359
        lda     #$23                    // 835B
        sta     AR_CTRL                 // 835D
        lda     #$81                    // 8360
        sta     $EA                     // 8362
l8364:
        lda     $0148,y                 // 8364
        sta     ($E9),y                 // 8367
        dey                             // 8369
        bpl     l8364                   // 836A
        lda     #$00                    // 836C
        sta     AR_CTRL                 // 836E
        rts                             // 8371
e8372:
        sta     $BBBB,y                 // 8372
        dey                             // 8375
        bpl     e8372                   // 8376
        sty     VIC_IRQ                 // 8378
        nop                             // 837B
        stx     $01                     // 837C
        ldx     #$BB                    // 837E
        ldy     #$BB                    // 8380
        pla                             // 8382
        rti                             // 8383
