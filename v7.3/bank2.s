; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:22:24
; Input file: ARv7.3.bin (bank 2)
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0100           := $0100
L0115           := $0115
L013D           := $013D
L013F           := $013F
L0140           := $0140
L014E           := $014E
L0165           := $0165
L0173           := $0173
L0200           := $0200
L0334           := $0334
L03A1           := $03A1
L03B8           := $03B8
L0403           := $0403
L08CC           := $08CC
L3A4C           := $3A4C
L413C           := $413C
L414E           := $414E
L4552           := $4552
L4D20           := $4D20
L5250           := $5250
L5543           := $5543
L5553           := $5553
L564F           := $564F
LA500           := $A500
LA560           := $A560
LAB1E           := $AB1E
LBDCD           := $BDCD
LC000           := $C000
LC194           := $C194
LC1EE           := $C1EE
LC320           := $C320
LC398           := $C398
LC3CA           := $C3CA
LC49D           := $C49D
LDF80           := $DF80
LDF87           := $DF87
LDF8D           := $DF8D
LDFA5           := $DFA5
LDFB1           := $DFB1
LDFCF           := $DFCF
LDFDE           := $DFDE
LDFE3           := $DFE3
LE518           := $E518
LE716           := $E716
LEA87           := $EA87
LF142           := $F142
LF3D5           := $F3D5
LF5AF           := $F5AF
LF5D2           := $F5D2
LF642           := $F642
LF68F           := $F68F
LF6BC           := $F6BC
LF6ED           := $F6ED
LF707           := $F707
LFB8E           := $FB8E
LFCEF           := $FCEF
LFDA3           := $FDA3
LFE72           := $FE72
LFF93           := $FF93
LFF96           := $FF96
LFFA5           := $FFA5
LFFA8           := $FFA8
LFFAB           := $FFAB
LFFAE           := $FFAE
LFFB1           := $FFB1
LFFB4           := $FFB4
LFFBA           := $FFBA
LFFBD           := $FFBD
LFFCF           := $FFCF
LFFD2           := $FFD2
LFFE4           := $FFE4
; ----------------------------------------------------------------------------
        ora     #$80                            ; 8000
        .byte   $0C                             ; 8002
        .byte   $80                             ; 8003
        .byte   $C3                             ; 8004
        .byte   $C2                             ; 8005
        cmp     $3038                           ; 8006
        jmp     LFCEF                           ; 8009

; ----------------------------------------------------------------------------
        jsr     LF6BC                           ; 800C
        jsr     LF6ED                           ; 800F
        beq     L8017                           ; 8012
        jmp     LFE72                           ; 8014

; ----------------------------------------------------------------------------
L8017:  bit     $FD15                           ; 8017
        jsr     LFDA3                           ; 801A
        jsr     LE518                           ; 801D
        lda     #$E3                            ; 8020
        pha                                     ; 8022
        lda     #$7A                            ; 8023
        pha                                     ; 8025
        lda     $DFEF                           ; 8026
        pha                                     ; 8029
        jmp     LDFE3                           ; 802A

; ----------------------------------------------------------------------------
        bit     $DC01                           ; 802D
        bmi     L8046                           ; 8030
        lda     $1D                             ; 8032
        and     #$03                            ; 8034
        sta     $DD00                           ; 8036
        ldx     #$80                            ; 8039
L803B:  dey                                     ; 803B
        bne     L803B                           ; 803C
        dex                                     ; 803E
        bne     L803B                           ; 803F
        lda     #$80                            ; 8041
        jmp     L880A                           ; 8043

; ----------------------------------------------------------------------------
L8046:  rti                                     ; 8046

; ----------------------------------------------------------------------------
L8047:  rts                                     ; 8047

; ----------------------------------------------------------------------------
L8048:  rts                                     ; 8048

; ----------------------------------------------------------------------------
L8049:  ldy     #$AF                            ; 8049
        bit     $9D                             ; 804B
        bpl     L8048                           ; 804D
        lda     #$20                            ; 804F
        jsr     LE716                           ; 8051
        lda     #$24                            ; 8054
        jsr     LE716                           ; 8056
        jsr     L805D                           ; 8059
        dey                                     ; 805C
L805D:  lda     $00,y                           ; 805D
        pha                                     ; 8060
        lsr     a                               ; 8061
        lsr     a                               ; 8062
        lsr     a                               ; 8063
        lsr     a                               ; 8064
        jsr     L806B                           ; 8065
        pla                                     ; 8068
        and     #$0F                            ; 8069
L806B:  clc                                     ; 806B
        adc     #$30                            ; 806C
        cmp     #$3A                            ; 806E
        bcc     L8074                           ; 8070
        adc     #$06                            ; 8072
L8074:  jmp     LE716                           ; 8074

; ----------------------------------------------------------------------------
L8077:  nop                                     ; 8077
        nop                                     ; 8078
L8079:  nop                                     ; 8079
L807A:  nop                                     ; 807A
        nop                                     ; 807B
L807C:  nop                                     ; 807C
        cld                                     ; 807D
        sta     $A5                             ; 807E
L8080:  stx     $A6                             ; 8080
        sty     $A7                             ; 8082
        php                                     ; 8084
        pla                                     ; 8085
        sta     $A8                             ; 8086
        pla                                     ; 8088
        sta     $9E                             ; 8089
        clc                                     ; 808B
        adc     #$02                            ; 808C
        tax                                     ; 808E
        pla                                     ; 808F
        sta     $9F                             ; 8090
        adc     #$00                            ; 8092
        pha                                     ; 8094
        txa                                     ; 8095
        pha                                     ; 8096
        lda     $9E                             ; 8097
        bne     L809D                           ; 8099
        dec     $9F                             ; 809B
L809D:  dec     $9E                             ; 809D
        ldy     #$00                            ; 809F
        lda     ($9E),y                         ; 80A1
        sec                                     ; 80A3
        sbc     #$77                            ; 80A4
        tax                                     ; 80A6
        lda     #$10                            ; 80A7
        pha                                     ; 80A9
        lda     #$DF                            ; 80AA
        pha                                     ; 80AC
        lda     #$E2                            ; 80AD
        pha                                     ; 80AF
        ldy     #$03                            ; 80B0
        lda     ($9E),y                         ; 80B2
        pha                                     ; 80B4
        dey                                     ; 80B5
        lda     ($9E),y                         ; 80B6
        pha                                     ; 80B8
        lda     $A8                             ; 80B9
        pha                                     ; 80BB
        lda     $A5                             ; 80BC
        pha                                     ; 80BE
        lda     $DFEE,x                         ; 80BF
        ldx     $A6                             ; 80C2
        ldy     $A7                             ; 80C4
        jmp     LDFDE                           ; 80C6

; ----------------------------------------------------------------------------
L80C9:  lda     #$6F                            ; 80C9
L80CB:  sta     $9E                             ; 80CB
        stx     $9F                             ; 80CD
        ldx     #$03                            ; 80CF
L80D1:  lda     #$00                            ; 80D1
        sta     $90                             ; 80D3
        lda     $BA                             ; 80D5
        jsr     LFFB1                           ; 80D7
        lda     $9E                             ; 80DA
        jsr     LFF93                           ; 80DC
        lda     $90                             ; 80DF
        asl     a                               ; 80E1
        bcc     L80EB                           ; 80E2
        jsr     LFFAE                           ; 80E4
        dex                                     ; 80E7
        bne     L80D1                           ; 80E8
        sec                                     ; 80EA
L80EB:  ldx     $9F                             ; 80EB
        rts                                     ; 80ED

; ----------------------------------------------------------------------------
        brk                                     ; 80EE
        brk                                     ; 80EF
        brk                                     ; 80F0
        brk                                     ; 80F1
        brk                                     ; 80F2
        brk                                     ; 80F3
        brk                                     ; 80F4
        brk                                     ; 80F5
        brk                                     ; 80F6
        brk                                     ; 80F7
        brk                                     ; 80F8
        brk                                     ; 80F9
        brk                                     ; 80FA
        brk                                     ; 80FB
        brk                                     ; 80FC
        brk                                     ; 80FD
        brk                                     ; 80FE
        brk                                     ; 80FF
        jmp     L8650                           ; 8100

; ----------------------------------------------------------------------------
        jmp     ar_save_entry                   ; 8103

; ----------------------------------------------------------------------------
        jmp     L864D                           ; 8106

; ----------------------------------------------------------------------------
        jmp     L8C4D                           ; 8109

; ----------------------------------------------------------------------------
        jmp     L82DC                           ; 810C

; ----------------------------------------------------------------------------
        jmp     ar_atcmd                        ; 810F

; ----------------------------------------------------------------------------
L8112:  jmp     L8049                           ; 8112

; ----------------------------------------------------------------------------
        jmp     L931F                           ; 8115

; ----------------------------------------------------------------------------
L8118:  jsr     L9E2A                           ; 8118
L811B:  jmp     ar_err_channel                  ; 811B

; ----------------------------------------------------------------------------
        jmp     LC000                           ; 811E

; ----------------------------------------------------------------------------
        jmp     ar_save_blocks                  ; 8121

; ----------------------------------------------------------------------------
L8124:  ldy     #$94                            ; 8124
L8126:  lda     L8141,y                         ; 8126
        sta     $FF,y                           ; 8129
        dey                                     ; 812C
        bne     L8126                           ; 812D
        sty     $90                             ; 812F
        lda     $93                             ; 8131
        beq     L813F                           ; 8133
        lda     #$D0                            ; 8135
        sta     $017E                           ; 8137
        lda     #$08                            ; 813A
        sta     $017F                           ; 813C
L813F:  .byte   $4C                             ; 813F
        brk                                     ; 8140
L8141:  ora     ($20,x)                         ; 8141
        and     $A801,x                         ; 8143
        jsr     L013D                           ; 8146
        jsr     L013D                           ; 8149
        dey                                     ; 814C
        dey                                     ; 814D
        tya                                     ; 814E
L814F:  cmp     #$FF                            ; 814F
        beq     L8169                           ; 8151
        sta     $24                             ; 8153
        ldy     #$00                            ; 8155
        jsr     L0140                           ; 8157
        tya                                     ; 815A
        clc                                     ; 815B
        adc     $AE                             ; 815C
        sta     $AE                             ; 815E
        bcc     L8164                           ; 8160
        inc     $AF                             ; 8162
L8164:  jsr     L013D                           ; 8164
        bne     L814F                           ; 8167
L8169:  asl     a                               ; 8169
        php                                     ; 816A
        lda     $B8                             ; 816B
        sta     $B9                             ; 816D
        jsr     LF642                           ; 816F
        plp                                     ; 8172
        lda     #$00                            ; 8173
        ror     a                               ; 8175
        ora     $90                             ; 8176
        sta     $90                             ; 8178
        ldx     $AE                             ; 817A
        ldy     $AF                             ; 817C
        rts                                     ; 817E

; ----------------------------------------------------------------------------
        lda     #$60                            ; 817F
        bit     $E6A9                           ; 8181
        sta     $017C                           ; 8184
        nop                                     ; 8187
L8188:  ldx     $A9                             ; 8188
L818A:  bit     $DD00                           ; 818A
        bvc     L818A                           ; 818D
        sec                                     ; 818F
L8190:  lda     $D012                           ; 8190
        sbc     $AA                             ; 8193
        bcc     L819B                           ; 8195
        and     #$07                            ; 8197
        beq     L8190                           ; 8199
L819B:  lda     $A8                             ; 819B
        sta     $DD00                           ; 819D
        bit     $1F                             ; 81A0
        bmi     L81A7                           ; 81A2
        bit     $80                             ; 81A4
        nop                                     ; 81A6
L81A7:  lda     $DD00                           ; 81A7
        lsr     a                               ; 81AA
        lsr     a                               ; 81AB
        eor     $DD00                           ; 81AC
        lsr     a                               ; 81AF
        lsr     a                               ; 81B0
        eor     $DD00                           ; 81B1
        lsr     a                               ; 81B4
        lsr     a                               ; 81B5
        eor     $DD00                           ; 81B6
        stx     $DD00                           ; 81B9
        eor     $A8                             ; 81BC
        rts                                     ; 81BE

; ----------------------------------------------------------------------------
        ora     ($91,x)                         ; 81BF
        .byte   $AE                             ; 81C1
L81C2:  dec     $01                             ; 81C2
        iny                                     ; 81C4
        dec     $24                             ; 81C5
        bne     L818A                           ; 81C7
        rts                                     ; 81C9

; ----------------------------------------------------------------------------
        eor     ($AE),y                         ; 81CA
        beq     L81C2                           ; 81CC
        lda     #$30                            ; 81CE
        sta     $90                             ; 81D0
        bne     L81C2                           ; 81D2
        nop                                     ; 81D4
L81D5:  sei                                     ; 81D5
        lda     $DD00                           ; 81D6
        and     #$03                            ; 81D9
        sta     $A8                             ; 81DB
        ora     #$20                            ; 81DD
        sta     $A9                             ; 81DF
        sta     $DD00                           ; 81E1
        lda     $D011                           ; 81E4
        and     #$07                            ; 81E7
        clc                                     ; 81E9
        adc     #$2F                            ; 81EA
        sta     $AA                             ; 81EC
L81EE:  bit     $DD00                           ; 81EE
        bvs     L81EE                           ; 81F1
        rts                                     ; 81F3

; ----------------------------------------------------------------------------
L81F4:  lda     #$2C                            ; 81F4
        sta     L8389                           ; 81F6
        sta     L8398                           ; 81F9
        ldx     #$34                            ; 81FC
        ldy     #$03                            ; 81FE
        stx     L83C0                           ; 8200
        sty     L83C1                           ; 8203
        ldy     #$C3                            ; 8206
L8208:  lda     L82FF,y                         ; 8208
        sta     $0333,y                         ; 820B
        dey                                     ; 820E
        bne     L8208                           ; 820F
        lda     #$C2                            ; 8211
        ldy     #$83                            ; 8213
        jmp     LAB1E                           ; 8215

; ----------------------------------------------------------------------------
L8218:  ldx     $B9                             ; 8218
        jsr     LDFB1                           ; 821A
        lda     $B8                             ; 821D
        jsr     ar_open_sa                      ; 821F
        lda     $B8                             ; 8222
        jsr     L829E                           ; 8224
        sta     $AE                             ; 8227
        lda     $90                             ; 8229
        lsr     a                               ; 822B
        lsr     a                               ; 822C
        bcs     L8238                           ; 822D
        jsr     LFFA5                           ; 822F
        sta     $AF                             ; 8232
        stx     $B9                             ; 8234
        ldx     $AE                             ; 8236
L8238:  rts                                     ; 8238

; ----------------------------------------------------------------------------
; send A with 2-bit protocol (waits CLK released)
ar_send_byte:
        ldy     #$FF                            ; 8239
L823B:  bit     $DD00                           ; 823B
        bvc     L823B                           ; 823E
        bvs     L824C                           ; 8240
; send 256 bytes from ($22) with 2-bit protocol
ar_send_page:
        ldy     #$00                            ; 8242
L8244:  bit     $DD00                           ; 8244
        bvc     L8244                           ; 8247
L8249:  lda     ($22),y                         ; 8249
        nop                                     ; 824B
L824C:  pha                                     ; 824C
        lsr     a                               ; 824D
        lsr     a                               ; 824E
        lsr     a                               ; 824F
        lsr     a                               ; 8250
        tax                                     ; 8251
        sec                                     ; 8252
L8253:  lda     $D012                           ; 8253
        sbc     $AA                             ; 8256
        bcc     L825E                           ; 8258
        and     #$07                            ; 825A
        beq     L8253                           ; 825C
L825E:  lda     $A8                             ; 825E
        sta     $DD00                           ; 8260
        lda     ar_send_tab,x                   ; 8263
        sta     $DD00                           ; 8266
        lsr     a                               ; 8269
        lsr     a                               ; 826A
        and     #$F7                            ; 826B
        sta     $DD00                           ; 826D
        pla                                     ; 8270
        and     #$0F                            ; 8271
        tax                                     ; 8273
        lda     ar_send_tab,x                   ; 8274
        sta     $DD00                           ; 8277
        lsr     a                               ; 827A
        lsr     a                               ; 827B
        and     #$F7                            ; 827C
        sta     $DD00                           ; 827E
        lda     $A9                             ; 8281
        nop                                     ; 8283
        nop                                     ; 8284
        iny                                     ; 8285
        sta     $DD00                           ; 8286
        bne     L8249                           ; 8289
        rts                                     ; 828B

; ----------------------------------------------------------------------------
ar_send_tab:
        .byte   $07                             ; 828C
        .byte   $87                             ; 828D
        .byte   $27                             ; 828E
        .byte   $A7                             ; 828F
        .byte   $47                             ; 8290
        .byte   $C7                             ; 8291
        .byte   $67                             ; 8292
        .byte   $E7                             ; 8293
        .byte   $17                             ; 8294
        .byte   $97                             ; 8295
        .byte   $37                             ; 8296
        .byte   $B7                             ; 8297
        .byte   $57                             ; 8298
        .byte   $D7                             ; 8299
        .byte   $77                             ; 829A
        .byte   $F7                             ; 829B
L829C:  lda     #$6F                            ; 829C
L829E:  pha                                     ; 829E
        lda     $BA                             ; 829F
        jsr     LFFB4                           ; 82A1
        pla                                     ; 82A4
        jsr     LFF96                           ; 82A5
        jmp     LFFA5                           ; 82A8

; ----------------------------------------------------------------------------
ar_err_channel:
        jsr     L80C9                           ; 82AB
        bcs     L82DC                           ; 82AE
        jsr     L829C                           ; 82B0
        jsr     LFFD2                           ; 82B3
        asl     a                               ; 82B6
        asl     a                               ; 82B7
        asl     a                               ; 82B8
        asl     a                               ; 82B9
        ldx     $AB                             ; 82BA
        sta     $AB                             ; 82BC
        jsr     LFFA5                           ; 82BE
        pha                                     ; 82C1
        jsr     LFFD2                           ; 82C2
L82C5:  jsr     LFFA5                           ; 82C5
        jsr     LFFD2                           ; 82C8
        cmp     #$0D                            ; 82CB
        bne     L82C5                           ; 82CD
        jsr     LFFAB                           ; 82CF
        pla                                     ; 82D2
        and     #$0F                            ; 82D3
        ora     $AB                             ; 82D5
        stx     $AB                             ; 82D7
        cmp     #$02                            ; 82D9
        rts                                     ; 82DB

; ----------------------------------------------------------------------------
L82DC:  lda     #$E6                            ; 82DC
        ldy     #$82                            ; 82DE
        jsr     LAB1E                           ; 82E0
        jmp     LF707                           ; 82E3

; ----------------------------------------------------------------------------
        .byte   $44                             ; 82E6
        eor     $56                             ; 82E7
        eor     #$43                            ; 82E9
        eor     $20                             ; 82EB
        lsr     $544F                           ; 82ED
        jsr     L5250                           ; 82F0
        eor     $53                             ; 82F3
        eor     $4E                             ; 82F5
        .byte   $54                             ; 82F7
        ora     a:$00                           ; 82F8
        brk                                     ; 82FB
        brk                                     ; 82FC
        brk                                     ; 82FD
        brk                                     ; 82FE
L82FF:  brk                                     ; 82FF
L8300:  lda     #$07                            ; 8300
        sta     $DD00                           ; 8302
L8305:  bit     $DD00                           ; 8305
        bvc     L8305                           ; 8308
        bit     $DD00                           ; 830A
        bvc     L8312                           ; 830D
        bit     $80                             ; 830F
        nop                                     ; 8311
L8312:  bit     $DD00                           ; 8312
        bvs     L8319                           ; 8315
        bit     $80                             ; 8317
L8319:  bit     $DD00                           ; 8319
        bvs     L831E                           ; 831C
L831E:  nop                                     ; 831E
        nop                                     ; 831F
        nop                                     ; 8320
        nop                                     ; 8321
        nop                                     ; 8322
        nop                                     ; 8323
        ldy     #$50                            ; 8324
L8326:  lda     $DD00                           ; 8326
        lsr     a                               ; 8329
        lsr     a                               ; 832A
        eor     $DD00                           ; 832B
        lsr     a                               ; 832E
        lsr     a                               ; 832F
        eor     $DD00                           ; 8330
        lsr     a                               ; 8333
        lsr     a                               ; 8334
        eor     $DD00                           ; 8335
        pha                                     ; 8338
        lda     $DD00                           ; 8339
        lsr     a                               ; 833C
        lsr     a                               ; 833D
        eor     $DD00                           ; 833E
        lsr     a                               ; 8341
        lsr     a                               ; 8342
        eor     $DD00                           ; 8343
        lsr     a                               ; 8346
        lsr     a                               ; 8347
        eor     $DD00                           ; 8348
        pha                                     ; 834B
        lda     $DD00                           ; 834C
        lsr     a                               ; 834F
        lsr     a                               ; 8350
        eor     $DD00                           ; 8351
        lsr     a                               ; 8354
        lsr     a                               ; 8355
        eor     $DD00                           ; 8356
        lsr     a                               ; 8359
        lsr     a                               ; 835A
        eor     $DD00                           ; 835B
        pha                                     ; 835E
        nop                                     ; 835F
        bit     $80                             ; 8360
        bit     $DD00                           ; 8362
        bvc     L8367                           ; 8365
L8367:  nop                                     ; 8367
        dey                                     ; 8368
        bpl     L8326                           ; 8369
        bit     $80                             ; 836B
        ldy     #$F0                            ; 836D
        lda     $3C                             ; 836F
        bne     L8375                           ; 8371
        dec     $3D                             ; 8373
L8375:  dec     $3C                             ; 8375
        lda     $3C                             ; 8377
        ora     $3D                             ; 8379
        bne     L8387                           ; 837B
L837D:  cpy     $35                             ; 837D
        beq     L8387                           ; 837F
        pla                                     ; 8381
        dey                                     ; 8382
        bne     L837D                           ; 8383
        beq     L839B                           ; 8385
L8387:  sty     $A6                             ; 8387
L8389:  jmp     L0200                           ; 8389

; ----------------------------------------------------------------------------
L838C:  inc     $01                             ; 838C
L838E:  pla                                     ; 838E
        eor     #$F9                            ; 838F
        dey                                     ; 8391
        sta     ($AE),y                         ; 8392
        bne     L838E                           ; 8394
        dec     $01                             ; 8396
L8398:  jmp     L839B                           ; 8398

; ----------------------------------------------------------------------------
L839B:  pla                                     ; 839B
        pla                                     ; 839C
        pla                                     ; 839D
        eor     #$F9                            ; 839E
        and     #$3F                            ; 83A0
        beq     L83AC                           ; 83A2
        ldx     #$03                            ; 83A4
L83A6:  txa                                     ; 83A6
        ora     $90                             ; 83A7
        sta     $90                             ; 83A9
        rts                                     ; 83AB

; ----------------------------------------------------------------------------
L83AC:  lda     $AE                             ; 83AC
        clc                                     ; 83AE
        adc     $A6                             ; 83AF
        sta     $AE                             ; 83B1
        bcc     L83B7                           ; 83B3
        inc     $AF                             ; 83B5
L83B7:  ldx     #$40                            ; 83B7
        lda     $3C                             ; 83B9
        ora     $3D                             ; 83BB
        beq     L83A6                           ; 83BD
        .byte   $4C                             ; 83BF
L83C0:  brk                                     ; 83C0
L83C1:  .byte   $83                             ; 83C1
        .byte   $93                             ; 83C2
        jsr     L4D20                           ; 83C3
        .byte   $4F                             ; 83C6
        lsr     $45,x                           ; 83C7
        jsr     L5543                           ; 83C9
        .byte   $52                             ; 83CC
        .byte   $53                             ; 83CD
        .byte   $4F                             ; 83CE
        .byte   $52                             ; 83CF
        jsr     L564F                           ; 83D0
        eor     $52                             ; 83D3
        jsr     L414E                           ; 83D5
        eor     $2045                           ; 83D8
        and     $5020                           ; 83DB
        .byte   $52                             ; 83DE
        eor     $53                             ; 83DF
        .byte   $53                             ; 83E1
        jsr     L4552                           ; 83E2
        .byte   $54                             ; 83E5
        eor     $52,x                           ; 83E6
        lsr     $0D0D                           ; 83E8
        brk                                     ; 83EB
L83EC:  inc     $01                             ; 83EC
L83EE:  pla                                     ; 83EE
        eor     #$F9                            ; 83EF
        dey                                     ; 83F1
        eor     ($AE),y                         ; 83F2
        ora     $90                             ; 83F4
        sta     $90                             ; 83F6
        tya                                     ; 83F8
        bne     L83EE                           ; 83F9
        lda     $90                             ; 83FB
        beq     L8403                           ; 83FD
        lda     #$30                            ; 83FF
        sta     $90                             ; 8401
L8403:  dec     $01                             ; 8403
        jmp     L839B                           ; 8405

; ----------------------------------------------------------------------------
L8408:  lda     #$00                            ; 8408
        sta     $DD00                           ; 840A
L840D:  bit     $DD00                           ; 840D
        bvc     L840D                           ; 8410
        bit     $DD00                           ; 8412
        bvc     L841A                           ; 8415
        bit     $80                             ; 8417
        nop                                     ; 8419
L841A:  bit     $DD00                           ; 841A
        bvs     L8421                           ; 841D
        bit     $80                             ; 841F
L8421:  bit     $DD00                           ; 8421
        bvs     L8426                           ; 8424
L8426:  ldy     #$00                            ; 8426
L8428:  bit     $DD00                           ; 8428
        bvs     L842F                           ; 842B
        bit     $80                             ; 842D
L842F:  nop                                     ; 842F
        bit     $80                             ; 8430
        cmp     #$80                            ; 8432
        lda     $DD00                           ; 8434
        lsr     a                               ; 8437
        lsr     a                               ; 8438
        ora     $DD00                           ; 8439
        lsr     a                               ; 843C
        lsr     a                               ; 843D
        nop                                     ; 843E
        nop                                     ; 843F
        ora     $DD00                           ; 8440
        lsr     a                               ; 8443
        lsr     a                               ; 8444
        ora     $DD00                           ; 8445
        sta     L0200,y                         ; 8448
        cmp     #$EA                            ; 844B
        lda     $DD00                           ; 844D
        lsr     a                               ; 8450
        lsr     a                               ; 8451
        ora     $DD00                           ; 8452
        lsr     a                               ; 8455
        lsr     a                               ; 8456
        nop                                     ; 8457
        iny                                     ; 8458
        ora     $DD00                           ; 8459
        lsr     a                               ; 845C
        lsr     a                               ; 845D
        ora     $DD00                           ; 845E
        sta     L0200,y                         ; 8461
        cmp     #$EA                            ; 8464
        lda     $DD00                           ; 8466
        lsr     a                               ; 8469
        lsr     a                               ; 846A
        ora     $DD00                           ; 846B
        lsr     a                               ; 846E
        lsr     a                               ; 846F
        nop                                     ; 8470
        iny                                     ; 8471
        ora     $DD00                           ; 8472
        lsr     a                               ; 8475
        lsr     a                               ; 8476
        ora     $DD00                           ; 8477
        sta     L0200,y                         ; 847A
        cmp     #$EA                            ; 847D
        lda     $DD00                           ; 847F
        lsr     a                               ; 8482
        lsr     a                               ; 8483
        ora     $DD00                           ; 8484
        lsr     a                               ; 8487
        lsr     a                               ; 8488
        nop                                     ; 8489
        iny                                     ; 848A
        ora     $DD00                           ; 848B
        lsr     a                               ; 848E
        lsr     a                               ; 848F
        ora     $DD00                           ; 8490
        sta     L0200,y                         ; 8493
        iny                                     ; 8496
        beq     L849C                           ; 8497
        jmp     L8428                           ; 8499

; ----------------------------------------------------------------------------
L849C:  lda     $A9                             ; 849C
        sta     $DD00                           ; 849E
        jsr     L8188                           ; 84A1
L84A4:  eor     L0200,y                         ; 84A4
        eor     $0280,y                         ; 84A7
        iny                                     ; 84AA
        bpl     L84A4                           ; 84AB
        cmp     #$00                            ; 84AD
        rts                                     ; 84AF

; ----------------------------------------------------------------------------
L84B0:  lda     #$E0                            ; 84B0
L84B2:  stx     $0C                             ; 84B2
        jsr     ar_send_byte                    ; 84B4
        lda     $21                             ; 84B7
        jsr     ar_send_byte                    ; 84B9
        lda     $0C                             ; 84BC
        jmp     ar_send_byte                    ; 84BE

; ----------------------------------------------------------------------------
L84C1:  lda     #$12                            ; 84C1
        ldx     #$01                            ; 84C3
        sta     $21                             ; 84C5
        stx     $22                             ; 84C7
L84C9:  bit     $1F                             ; 84C9
        bmi     L8503                           ; 84CB
        ldx     #$00                            ; 84CD
        jsr     L84B0                           ; 84CF
L84D2:  jsr     L8047                           ; 84D2
        ldy     #$15                            ; 84D5
        lda     #$FF                            ; 84D7
L84D9:  sta     $0114,y                         ; 84D9
        dey                                     ; 84DC
        bne     L84D9                           ; 84DD
        sty     $11                             ; 84DF
        jsr     L8188                           ; 84E1
        cmp     #$16                            ; 84E4
        bcs     L8502                           ; 84E6
        sta     $13                             ; 84E8
L84EA:  jsr     L8188                           ; 84EA
        cmp     #$15                            ; 84ED
        bcs     L84FF                           ; 84EF
        sta     $0C                             ; 84F1
        jsr     L8408                           ; 84F3
        beq     L84F9                           ; 84F6
        tya                                     ; 84F8
L84F9:  jsr     L8521                           ; 84F9
        jmp     L84EA                           ; 84FC

; ----------------------------------------------------------------------------
L84FF:  lda     #$00                            ; 84FF
        clc                                     ; 8501
L8502:  rts                                     ; 8502

; ----------------------------------------------------------------------------
L8503:  rts                                     ; 8503

; ----------------------------------------------------------------------------
L8504:  lda     #$80                            ; 8504
        jsr     L84B2                           ; 8506
        jsr     L8188                           ; 8509
        bpl     L8514                           ; 850C
        dec     $D020                           ; 850E
        jmp     L8803                           ; 8511

; ----------------------------------------------------------------------------
L8514:  pha                                     ; 8514
        ldy     #$00                            ; 8515
L8517:  jsr     L8188                           ; 8517
        sta     L0200,y                         ; 851A
        iny                                     ; 851D
        bne     L8517                           ; 851E
        pla                                     ; 8520
L8521:  sta     $24                             ; 8521
        bne     L8541                           ; 8523
        inc     $11                             ; 8525
        lda     $1C                             ; 8527
        bne     L8541                           ; 8529
        ldx     $0C                             ; 852B
        cpx     $22                             ; 852D
        bne     L8541                           ; 852F
        inc     $1C                             ; 8531
        jsr     L8565                           ; 8533
        lda     $AE                             ; 8536
        sec                                     ; 8538
        sbc     #$04                            ; 8539
        sta     $AE                             ; 853B
        bcs     L8541                           ; 853D
        dec     $AF                             ; 853F
L8541:  ldx     $0C                             ; 8541
        cpx     #$16                            ; 8543
        bcs     L8557                           ; 8545
        lda     L0200                           ; 8547
        and     #$7F                            ; 854A
        ora     $24                             ; 854C
        sta     L0115,x                         ; 854E
        lda     $0201                           ; 8551
        sta     $012A,x                         ; 8554
L8557:  ldy     #$00                            ; 8557
        sty     $0F                             ; 8559
        lda     $0C                             ; 855B
        clc                                     ; 855D
        adc     $0E                             ; 855E
        sta     $10                             ; 8560
        jmp     L013F                           ; 8562

; ----------------------------------------------------------------------------
L8565:  lda     $0203                           ; 8565
        ldx     $0202                           ; 8568
L856B:  sta     $AF                             ; 856B
        stx     $AE                             ; 856D
L856F:  ldy     $B9                             ; 856F
        bne     L857B                           ; 8571
        ldy     $C3                             ; 8573
        sty     $AE                             ; 8575
        ldy     $C4                             ; 8577
        sty     $AF                             ; 8579
L857B:  stx     $C3                             ; 857B
        sta     $C4                             ; 857D
        lda     $AF                             ; 857F
        cmp     #$03                            ; 8581
        bcs     L858A                           ; 8583
        lda     #$FF                            ; 8585
        sta     $90                             ; 8587
        rts                                     ; 8589

; ----------------------------------------------------------------------------
L858A:  lda     $0288                           ; 858A
        pha                                     ; 858D
        lda     $0286                           ; 858E
        pha                                     ; 8591
        lda     $0A                             ; 8592
        sta     $0288                           ; 8594
        lda     $09                             ; 8597
        sta     $0286                           ; 8599
        jsr     LF5D2                           ; 859C
        jsr     L8049                           ; 859F
        pla                                     ; 85A2
        sta     $0286                           ; 85A3
        pla                                     ; 85A6
        sta     $0288                           ; 85A7
        sec                                     ; 85AA
        rts                                     ; 85AB

; ----------------------------------------------------------------------------
L85AC:  ldy     #$FF                            ; 85AC
L85AE:  iny                                     ; 85AE
        sty     $12                             ; 85AF
L85B1:  ldy     $12                             ; 85B1
        ldx     $22                             ; 85B3
        lda     L0115,x                         ; 85B5
        bpl     L85C6                           ; 85B8
        inc     $D020                           ; 85BA
        jsr     L8504                           ; 85BD
        dec     $D020                           ; 85C0
        jmp     L85B1                           ; 85C3

; ----------------------------------------------------------------------------
L85C6:  txa                                     ; 85C6
        sta     L0100,y                         ; 85C7
        lda     $012A,x                         ; 85CA
        sta     $22                             ; 85CD
        lda     L0115,x                         ; 85CF
        cmp     $21                             ; 85D2
        beq     L85AE                           ; 85D4
        sta     $21                             ; 85D6
        tay                                     ; 85D8
        beq     L85DE                           ; 85D9
        jsr     L84B0                           ; 85DB
L85DE:  sty     $11                             ; 85DE
L85E0:  ldy     $11                             ; 85E0
        inc     $11                             ; 85E2
        lda     L0100,y                         ; 85E4
        tay                                     ; 85E7
        clc                                     ; 85E8
        adc     $0E                             ; 85E9
        sta     $10                             ; 85EB
        lda     L0115,y                         ; 85ED
        bne     L85F9                           ; 85F0
        ldx     $012A,y                         ; 85F2
        inx                                     ; 85F5
        stx     $0187                           ; 85F6
L85F9:  jsr     L8629                           ; 85F9
        sec                                     ; 85FC
        sbc     $0D                             ; 85FD
        jsr     L861F                           ; 85FF
        lda     #$02                            ; 8602
        cmp     $0D                             ; 8604
        sta     $0D                             ; 8606
        bcs     L860D                           ; 8608
        jsr     L861F                           ; 860A
L860D:  dec     $12                             ; 860D
        bpl     L85E0                           ; 860F
        lda     $21                             ; 8611
        beq     L861D                           ; 8613
        jsr     L84D2                           ; 8615
        bmi     L861D                           ; 8618
        jmp     L85AC                           ; 861A

; ----------------------------------------------------------------------------
L861D:  lda     #$02                            ; 861D
L861F:  clc                                     ; 861F
        adc     $AE                             ; 8620
        sta     $AE                             ; 8622
        bcc     L8628                           ; 8624
        inc     $AF                             ; 8626
L8628:  rts                                     ; 8628

; ----------------------------------------------------------------------------
L8629:  ldy     $0D                             ; 8629
        tax                                     ; 862B
        beq     L864A                           ; 862C
        lda     $93                             ; 862E
        bne     L864A                           ; 8630
        lda     $AF                             ; 8632
        cmp     #$E0                            ; 8634
        bcs     L8644                           ; 8636
        cmp     #$7F                            ; 8638
        bcc     L8644                           ; 863A
        cmp     #$A0                            ; 863C
        bcc     L864A                           ; 863E
        cmp     #$CF                            ; 8640
        bcs     L8647                           ; 8642
L8644:  jmp     L0165                           ; 8644

; ----------------------------------------------------------------------------
L8647:  jmp     L014E                           ; 8647

; ----------------------------------------------------------------------------
L864A:  jmp     L0173                           ; 864A

; ----------------------------------------------------------------------------
L864D:  ldy     #$63                            ; 864D
        .byte   $2C                             ; 864F
L8650:  ldy     #$60                            ; 8650
        sty     $B8                             ; 8652
        sta     $93                             ; 8654
        jsr     L8F87                           ; 8656
        bne     L8676                           ; 8659
        jsr     ar_detect_drive                 ; 865B
        beq     L8676                           ; 865E
        bmi     L8676                           ; 8660
        jsr     L8077                           ; 8662
        eor     ($80),y                         ; 8665
        jsr     L8676                           ; 8667
        pha                                     ; 866A
        php                                     ; 866B
        jsr     L8077                           ; 866C
        .byte   $54                             ; 866F
        .byte   $80                             ; 8670
        plp                                     ; 8671
        pla                                     ; 8672
        jmp     L868A                           ; 8673

; ----------------------------------------------------------------------------
L8676:  jsr     L8079                           ; 8676
        .byte   $87                             ; 8679
        .byte   $87                             ; 867A
        lda     $90                             ; 867B
        cmp     #$FF                            ; 867D
        beq     L868F                           ; 867F
        asl     a                               ; 8681
        php                                     ; 8682
        lsr     a                               ; 8683
        plp                                     ; 8684
        bcs     L868A                           ; 8685
        jsr     L8112                           ; 8687
L868A:  ldx     $AE                             ; 868A
        ldy     $AF                             ; 868C
        rts                                     ; 868E

; ----------------------------------------------------------------------------
L868F:  ldx     #$80                            ; 868F
L8691:  dey                                     ; 8691
        bne     L8691                           ; 8692
        dex                                     ; 8694
        bne     L8691                           ; 8695
        rts                                     ; 8697

; ----------------------------------------------------------------------------
ar_save_state:
        sei                                     ; 8698
        lda     #$01                            ; 8699
        ldy     #$95                            ; 869B
        ldx     #$02                            ; 869D
        jsr     L8077                           ; 869F
        ora     $80,x                           ; 86A2
        jsr     L877A                           ; 86A4
L86A7:  lda     $02,y                           ; 86A7
        jsr     L9FAE                           ; 86AA
        dey                                     ; 86AD
        bpl     L86A7                           ; 86AE
        lda     $DC0E                           ; 86B0
        sta     $02                             ; 86B3
        lda     $DC0F                           ; 86B5
        sta     $03                             ; 86B8
        lda     $D015                           ; 86BA
        sta     $04                             ; 86BD
        lda     $D01A                           ; 86BF
        sta     $05                             ; 86C2
        lda     $0318                           ; 86C4
        sta     $06                             ; 86C7
        lda     $0319                           ; 86C9
        sta     $07                             ; 86CC
        lda     $DD00                           ; 86CE
        and     #$07                            ; 86D1
        sta     $1D                             ; 86D3
        lda     $DD02                           ; 86D5
        sta     $1B                             ; 86D8
        lda     #$3F                            ; 86DA
        sta     $DD02                           ; 86DC
        lda     #$2D                            ; 86DF
        sta     $0318                           ; 86E1
        lda     #$80                            ; 86E4
        sta     $0319                           ; 86E6
        lda     #$00                            ; 86E9
        sta     $DC0E                           ; 86EB
        sta     $DC0F                           ; 86EE
        sta     $DD0E                           ; 86F1
        sta     $DD0F                           ; 86F4
        sta     $D015                           ; 86F7
        sta     $D01A                           ; 86FA
        sta     $02A1                           ; 86FD
        sta     $A3                             ; 8700
        sta     $94                             ; 8702
        lda     $D019                           ; 8704
        sta     $D019                           ; 8707
        sta     $90                             ; 870A
        lda     $DC0D                           ; 870C
        lda     $D011                           ; 870F
        and     #$7F                            ; 8712
        sta     $08                             ; 8714
        lda     $0288                           ; 8716
        sta     $0A                             ; 8719
        lda     $0286                           ; 871B
        sta     $09                             ; 871E
        tsx                                     ; 8720
        inx                                     ; 8721
        inx                                     ; 8722
        stx     $0B                             ; 8723
        ldx     #$FF                            ; 8725
        rts                                     ; 8727

; ----------------------------------------------------------------------------
ar_restore:
        sei                                     ; 8728
        lda     $1B                             ; 8729
        sta     $DD02                           ; 872B
        lda     $1D                             ; 872E
        and     #$03                            ; 8730
        sta     $DD00                           ; 8732
        lda     $02                             ; 8735
        sta     $DC0E                           ; 8737
        lda     $03                             ; 873A
        sta     $DC0F                           ; 873C
        lda     $04                             ; 873F
        sta     $D015                           ; 8741
        lda     $05                             ; 8744
        sta     $D01A                           ; 8746
        lda     $06                             ; 8749
        sta     $0318                           ; 874B
        lda     $07                             ; 874E
        sta     $0319                           ; 8750
        lda     $08                             ; 8753
        sta     $D011                           ; 8755
        ldx     $0B                             ; 8758
        txs                                     ; 875A
        jsr     L877A                           ; 875B
L875E:  jsr     L9FA2                           ; 875E
        sta     $02,y                           ; 8761
        dey                                     ; 8764
        bpl     L875E                           ; 8765
        ldy     #$01                            ; 8767
        ldx     #$02                            ; 8769
        lda     #$80                            ; 876B
        pha                                     ; 876D
        lda     #$15                            ; 876E
        pha                                     ; 8770
        php                                     ; 8771
        lda     #$95                            ; 8772
        pha                                     ; 8774
        lda     #$00                            ; 8775
        jmp     L9FDE                           ; 8777

; ----------------------------------------------------------------------------
L877A:  sei                                     ; 877A
        lda     #$FC                            ; 877B
L877D:  cmp     $D012                           ; 877D
        bne     L877D                           ; 8780
        ldx     #$9E                            ; 8782
        ldy     #$3B                            ; 8784
        rts                                     ; 8786

; ----------------------------------------------------------------------------
ar_load_entry:
        jsr     ar_save_state                   ; 8787
        txs                                     ; 878A
        lda     $B7                             ; 878B
        beq     L8806                           ; 878D
        ldy     #$00                            ; 878F
        jsr     LDF80                           ; 8791
        cmp     #$24                            ; 8794
        beq     L8806                           ; 8796
        jsr     ar_detect_drive                 ; 8798
        beq     L8806                           ; 879B
        bpl     L87BE                           ; 879D
L879F:  jsr     L8218                           ; 879F
        bcs     L87E1                           ; 87A2
        jsr     L856F                           ; 87A4
        bcc     L880C                           ; 87A7
        ldx     #$07                            ; 87A9
        ldy     #$FF                            ; 87AB
        bit     $1F                             ; 87AD
        bmi     L87B5                           ; 87AF
        ldx     #$00                            ; 87B1
        ldy     #$1E                            ; 87B3
L87B5:  jsr     ar_upload                       ; 87B5
        jsr     L8124                           ; 87B8
        jmp     ar_restore                      ; 87BB

; ----------------------------------------------------------------------------
L87BE:  ldx     #$9F                            ; 87BE
        ldy     #$08                            ; 87C0
        jsr     L9FA2                           ; 87C2
        bne     L879F                           ; 87C5
        lda     #$80                            ; 87C7
        sta     $0E                             ; 87C9
        jsr     L8A72                           ; 87CB
        jsr     LDFB1                           ; 87CE
        jsr     ar_load_setup                   ; 87D1
        jsr     L84C1                           ; 87D4
        jsr     L884A                           ; 87D7
        bcc     L87E5                           ; 87DA
        lda     #$62                            ; 87DC
        jsr     ar_send_byte                    ; 87DE
L87E1:  lda     #$84                            ; 87E1
        bne     L880A                           ; 87E3
L87E5:  cmp     #$0A                            ; 87E5
        beq     ar_load_warp                    ; 87E7
        lda     #$04                            ; 87E9
        sta     $0D                             ; 87EB
        jsr     L8AAB                           ; 87ED
        lda     #$00                            ; 87F0
        sta     $1C                             ; 87F2
        jsr     L84C9                           ; 87F4
        bmi     L8803                           ; 87F7
        lda     $90                             ; 87F9
        bmi     L880C                           ; 87FB
        jsr     L85AC                           ; 87FD
        lda     #$40                            ; 8800
        .byte   $2C                             ; 8802
L8803:  lda     #$03                            ; 8803
        .byte   $2C                             ; 8805
L8806:  lda     #$FF                            ; 8806
        ora     $90                             ; 8808
L880A:  sta     $90                             ; 880A
L880C:  jmp     ar_restore                      ; 880C

; ----------------------------------------------------------------------------
ar_load_warp:
        lda     $34                             ; 880F
        ldx     $33                             ; 8811
        jsr     L856B                           ; 8813
        ldy     #$1B                            ; 8816
        lda     $93                             ; 8818
        cmp     #$01                            ; 881A
L881C:  lda     L838C,y                         ; 881C
        bcc     L8824                           ; 881F
        lda     L83EC,y                         ; 8821
L8824:  sta     L0200,y                         ; 8824
        dey                                     ; 8827
        bpl     L881C                           ; 8828
        lda     #$F0                            ; 882A
        ldx     $22                             ; 882C
        jsr     L84B2                           ; 882E
        lda     $3C                             ; 8831
        jsr     ar_send_byte                    ; 8833
        lda     $3D                             ; 8836
        jsr     ar_send_byte                    ; 8838
        lda     #$B5                            ; 883B
        ldy     #$96                            ; 883D
        ldx     #$03                            ; 883F
        jsr     ar_send_pages                   ; 8841
        jsr     L8300                           ; 8844
        jmp     ar_restore                      ; 8847

; ----------------------------------------------------------------------------
L884A:  ldx     #$7F                            ; 884A
L884C:  lda     L885A,x                         ; 884C
        sta     L013F,x                         ; 884F
        dex                                     ; 8852
        bpl     L884C                           ; 8853
        lda     #$01                            ; 8855
        jmp     L013F                           ; 8857

; ----------------------------------------------------------------------------
L885A:  ldx     #$20                            ; 885A
        stx     $DE00                           ; 885C
L885F:  clc                                     ; 885F
        adc     $0E                             ; 8860
        sta     $10                             ; 8862
        lda     #$02                            ; 8864
        sta     $0F                             ; 8866
L8868:  ldy     #$03                            ; 8868
L886A:  lda     $FD,y                           ; 886A
        cmp     #$A0                            ; 886D
        bne     L8875                           ; 886F
        cmp     ($0F),y                         ; 8871
        beq     L888C                           ; 8873
L8875:  cmp     ($0F),y                         ; 8875
        beq     L8887                           ; 8877
        cmp     #$2A                            ; 8879
        beq     L888C                           ; 887B
        cmp     #$3F                            ; 887D
        bne     L88AA                           ; 887F
        lda     ($0F),y                         ; 8881
        cmp     #$A0                            ; 8883
        beq     L88AA                           ; 8885
L8887:  iny                                     ; 8887
        cpy     #$13                            ; 8888
        bne     L886A                           ; 888A
L888C:  ldy     #$1D                            ; 888C
L888E:  lda     ($0F),y                         ; 888E
        sta     $20,y                           ; 8890
        dey                                     ; 8893
        bpl     L888E                           ; 8894
        tay                                     ; 8896
        bpl     L88AA                           ; 8897
        and     #$0F                            ; 8899
        beq     L88AA                           ; 889B
        cmp     #$0A                            ; 889D
        beq     L88BD                           ; 889F
        cmp     #$02                            ; 88A1
        beq     L88BD                           ; 88A3
        eor     $B8                             ; 88A5
        lsr     a                               ; 88A7
        bcc     L88BD                           ; 88A8
L88AA:  lda     $0F                             ; 88AA
        clc                                     ; 88AC
        adc     #$20                            ; 88AD
        sta     $0F                             ; 88AF
        bcc     L8868                           ; 88B1
        dec     $0F                             ; 88B3
        ldy     #$00                            ; 88B5
        lda     ($0F),y                         ; 88B7
        bpl     L885F                           ; 88B9
        sec                                     ; 88BB
        .byte   $24                             ; 88BC
L88BD:  clc                                     ; 88BD
        ldy     #$10                            ; 88BE
        sty     $DE00                           ; 88C0
L88C3:  rts                                     ; 88C3

; ----------------------------------------------------------------------------
L88C4:  ldx     #$45                            ; 88C4
        .byte   $2C                             ; 88C6
L88C7:  ldx     #$52                            ; 88C7
        .byte   $2C                             ; 88C9
; LISTEN dev, SECOND $6F
ar_listen_cmd:
        ldx     #$57                            ; 88CA
        jsr     L80C9                           ; 88CC
        bcs     L88C3                           ; 88CF
        lda     #$4D                            ; 88D1
        jsr     LFFA8                           ; 88D3
        lda     #$2D                            ; 88D6
; CIOUT A, CIOUT X
ar_send_ae:
        jsr     LFFA8                           ; 88D8
        txa                                     ; 88DB
        jmp     LFFA8                           ; 88DC

; ----------------------------------------------------------------------------
L88DF:  ldy     #$FF                            ; 88DF
        bne     ar_upload                       ; 88E1
ar_load_setup:
        bit     $1F                             ; 88E3
        bmi     L88F5                           ; 88E5
        ldy     #$00                            ; 88E7
        jsr     ar_upload0                      ; 88E9
        bcs     L88FA                           ; 88EC
        lda     #$0B                            ; 88EE
        sta     $D011                           ; 88F0
        bcc     L88FA                           ; 88F3
L88F5:  ldx     #$23                            ; 88F5
        jsr     L88DF                           ; 88F7
L88FA:  inc     $1C                             ; 88FA
        rts                                     ; 88FC

; ----------------------------------------------------------------------------
ar_upload0:
        ldx     #$00                            ; 88FD
; X=boot descriptor ($9E96+X), Y=stage descriptor ($9EC0+Y) or $FF
ar_upload:
        sty     $23                             ; 88FF
        txa                                     ; 8901
        bne     L891E                           ; 8902
        bit     $1F                             ; 8904
        bvc     L891E                           ; 8906
        jsr     ar_listen_cmd                   ; 8908
        lda     #$01                            ; 890B
        ldx     #$18                            ; 890D
        jsr     ar_send_ae                      ; 890F
        lda     #$01                            ; 8912
        ldx     $1E                             ; 8914
        jsr     ar_send_ae                      ; 8916
        jsr     LFFAE                           ; 8919
        ldx     #$00                            ; 891C
L891E:  ldy     #$00                            ; 891E
L8920:  lda     ar_bootdesc,x                   ; 8920
        sta     $24,y                           ; 8923
        inx                                     ; 8926
        iny                                     ; 8927
        cpy     #$07                            ; 8928
        bne     L8920                           ; 892A
L892C:  jsr     ar_listen_cmd                   ; 892C
        bcs     L88C3                           ; 892F
        lda     $26                             ; 8931
        ldx     $27                             ; 8933
        jsr     ar_send_ae                      ; 8935
        lda     #$22                            ; 8938
        jsr     LFFA8                           ; 893A
        ldy     #$00                            ; 893D
L893F:  lda     ($24),y                         ; 893F
        jsr     LFFA8                           ; 8941
        inc     $26                             ; 8944
        bne     L894A                           ; 8946
        inc     $27                             ; 8948
L894A:  iny                                     ; 894A
        cpy     #$22                            ; 894B
        bne     L893F                           ; 894D
        jsr     LFFAE                           ; 894F
        tya                                     ; 8952
        clc                                     ; 8953
        adc     $24                             ; 8954
        sta     $24                             ; 8956
        bcc     L895C                           ; 8958
        inc     $25                             ; 895A
L895C:  dec     $2A                             ; 895C
        bne     L892C                           ; 895E
        jsr     L88C4                           ; 8960
        lda     $28                             ; 8963
        ldx     $29                             ; 8965
        jsr     ar_send_ae                      ; 8967
        ldx     $23                             ; 896A
        bmi     L89B8                           ; 896C
        ldy     #$00                            ; 896E
L8970:  lda     ar_stagedesc,x                  ; 8970
        sta     $26,y                           ; 8973
        inx                                     ; 8976
        iny                                     ; 8977
        cpy     #$05                            ; 8978
        bne     L8970                           ; 897A
        lda     $28                             ; 897C
        ldx     $29                             ; 897E
        jsr     ar_send_ae                      ; 8980
        lda     $2A                             ; 8983
        jsr     LFFA8                           ; 8985
        jsr     ar_send_me_line                 ; 8988
        lda     #$C2                            ; 898B
        ldy     #$93                            ; 898D
        ldx     #$01                            ; 898F
        jsr     ar_send_pages                   ; 8991
        lda     $26                             ; 8994
        ldy     $27                             ; 8996
        ldx     $28                             ; 8998
        beq     L89AB                           ; 899A
; A/Y=source, X=page count -> ar_send_page
ar_send_pages:
        sta     $22                             ; 899C
        sty     $23                             ; 899E
        stx     $24                             ; 89A0
L89A2:  jsr     ar_send_page                    ; 89A2
        inc     $23                             ; 89A5
        dec     $24                             ; 89A7
        bne     L89A2                           ; 89A9
L89AB:  clc                                     ; 89AB
        rts                                     ; 89AC

; ----------------------------------------------------------------------------
; rest of M-E line: separator, file name, $A0
ar_send_me_line:
        bit     $1F                             ; 89AD
        lda     #$2C                            ; 89AF
        bvc     L89B5                           ; 89B1
        lda     #$8D                            ; 89B3
L89B5:  jsr     LFFA8                           ; 89B5
L89B8:  ldy     #$00                            ; 89B8
L89BA:  cpy     $B7                             ; 89BA
        bcs     L89C6                           ; 89BC
        lda     ($BB),y                         ; 89BE
        jsr     LFFA8                           ; 89C0
        iny                                     ; 89C3
        bne     L89BA                           ; 89C4
L89C6:  lda     #$A0                            ; 89C6
        jsr     LFFA8                           ; 89C8
        jsr     LFFAE                           ; 89CB
        jmp     L81D5                           ; 89CE

; ----------------------------------------------------------------------------
; M-R $FFFE / $1801 drive type detection -> $1F
ar_detect_drive:
        ldy     #$00                            ; 89D1
        sty     $1F                             ; 89D3
        lda     $BA                             ; 89D5
        cmp     #$08                            ; 89D7
        bcc     L8A0B                           ; 89D9
        cmp     #$0C                            ; 89DB
        bcs     L8A0B                           ; 89DD
        lda     #$FE                            ; 89DF
        ldy     #$FF                            ; 89E1
        jsr     ar_mr_byte                      ; 89E3
        beq     L8A0B                           ; 89E6
        cmp     #$03                            ; 89E8
        beq     L8A09                           ; 89EA
        lda     #$01                            ; 89EC
        ldy     #$18                            ; 89EE
        jsr     ar_mr_byte                      ; 89F0
        tay                                     ; 89F3
        beq     L8A04                           ; 89F4
        and     #$DF                            ; 89F6
        sta     $1E                             ; 89F8
        iny                                     ; 89FA
        beq     L8A04                           ; 89FB
        tya                                     ; 89FD
        and     #$78                            ; 89FE
        cmp     #$38                            ; 8A00
        beq     L8A07                           ; 8A02
L8A04:  sec                                     ; 8A04
        ror     $1F                             ; 8A05
L8A07:  ror     $1F                             ; 8A07
L8A09:  ror     $1F                             ; 8A09
L8A0B:  lda     $1F                             ; 8A0B
        rts                                     ; 8A0D

; ----------------------------------------------------------------------------
ar_mr_byte:
        pha                                     ; 8A0E
        jsr     L88C7                           ; 8A0F
        pla                                     ; 8A12
        bcc     L8A1A                           ; 8A13
        pla                                     ; 8A15
        pla                                     ; 8A16
        lda     #$00                            ; 8A17
        rts                                     ; 8A19

; ----------------------------------------------------------------------------
L8A1A:  jsr     LFFA8                           ; 8A1A
        tya                                     ; 8A1D
        ldx     #$01                            ; 8A1E
        jsr     ar_send_ae                      ; 8A20
        jsr     LFFAE                           ; 8A23
        jsr     L829C                           ; 8A26
        pha                                     ; 8A29
        jsr     LFFAB                           ; 8A2A
        pla                                     ; 8A2D
        rts                                     ; 8A2E

; ----------------------------------------------------------------------------
; 1541 bootstrap, runs at $0150 (68 bytes sent, CRC 0x9F5F)
drv_boot1541:
        .byte   $78,$20,$8D,$01,$A9,$7A,$8D,$02 ; 8A2F
        .byte   $18,$20,$E9,$F5,$20,$62,$01,$4C ; 8A37
        .byte   $00,$03,$A0,$00,$A9,$00,$8D,$00 ; 8A3F
        .byte   $18,$AD,$00,$18,$D0,$FB,$08,$AD ; 8A47
        .byte   $00,$18,$0A,$28,$4D,$00,$18,$0A ; 8A4F
        .byte   $0A,$0A,$EA,$EA,$EA,$4D,$00,$18 ; 8A57
        .byte   $0A,$EA,$EA,$EA,$4D,$00,$18,$99 ; 8A5F
        .byte   $00,$03,$C8,$D0,$DC,$A9,$08,$8D ; 8A67
        .byte   $00,$18,$60                     ; 8A6F
; ----------------------------------------------------------------------------
L8A72:  jsr     L8AC5                           ; 8A72
        ldx     #$00                            ; 8A75
L8A77:  iny                                     ; 8A77
        cpy     $B7                             ; 8A78
        bcs     L8A91                           ; 8A7A
        jsr     LDF80                           ; 8A7C
        cmp     #$2C                            ; 8A7F
        beq     L8A87                           ; 8A81
        cmp     #$3D                            ; 8A83
        bne     L8A89                           ; 8A85
L8A87:  lda     #$A0                            ; 8A87
L8A89:  sta     L0100,x                         ; 8A89
        inx                                     ; 8A8C
        cpx     #$15                            ; 8A8D
        bcc     L8A77                           ; 8A8F
L8A91:  lda     #$A0                            ; 8A91
        sta     L0100,x                         ; 8A93
        cpx     #$03                            ; 8A96
        bcc     L8AAB                           ; 8A98
        lda     $0101                           ; 8A9A
        cmp     #$2A                            ; 8A9D
        bne     L8AAB                           ; 8A9F
        lda     #$3F                            ; 8AA1
        cmp     L0100                           ; 8AA3
        bne     L8AAB                           ; 8AA6
        sta     $0101                           ; 8AA8
L8AAB:  ldx     #$7F                            ; 8AAB
L8AAD:  lda     L8ADC,x                         ; 8AAD
        sta     L013F,x                         ; 8AB0
        dex                                     ; 8AB3
        bpl     L8AAD                           ; 8AB4
        lda     $93                             ; 8AB6
        beq     L8AC4                           ; 8AB8
        lda     #$D0                            ; 8ABA
        sta     $0181                           ; 8ABC
        lda     #$09                            ; 8ABF
        sta     $0182                           ; 8AC1
L8AC4:  rts                                     ; 8AC4

; ----------------------------------------------------------------------------
L8AC5:  lda     #$3A                            ; 8AC5
L8AC7:  sta     $24                             ; 8AC7
        ldy     #$00                            ; 8AC9
L8ACB:  cpy     $B7                             ; 8ACB
        bcs     L8AD9                           ; 8ACD
        jsr     LDF80                           ; 8ACF
        cmp     $24                             ; 8AD2
        beq     L8ADB                           ; 8AD4
        iny                                     ; 8AD6
        bne     L8ACB                           ; 8AD7
L8AD9:  ldy     #$FF                            ; 8AD9
L8ADB:  rts                                     ; 8ADB

; ----------------------------------------------------------------------------
L8ADC:  lda     #$23                            ; 8ADC
        sta     $DE00                           ; 8ADE
L8AE1:  lda     L0200,y                         ; 8AE1
        sta     ($0F),y                         ; 8AE4
        iny                                     ; 8AE6
        bne     L8AE1                           ; 8AE7
        beq     L8AFB                           ; 8AE9
        lda     #$20                            ; 8AEB
        sta     $DE00                           ; 8AED
L8AF0:  lda     ($0F),y                         ; 8AF0
        inc     $01                             ; 8AF2
        sta     ($AE),y                         ; 8AF4
        dec     $01                             ; 8AF6
        iny                                     ; 8AF8
        bne     L8AF0                           ; 8AF9
L8AFB:  lda     #$10                            ; 8AFB
        sta     $DE00                           ; 8AFD
        tya                                     ; 8B00
        rts                                     ; 8B01

; ----------------------------------------------------------------------------
        lda     #$20                            ; 8B02
        sta     $DE00                           ; 8B04
L8B07:  lda     ($0F),y                         ; 8B07
        sta     ($AE),y                         ; 8B09
        iny                                     ; 8B0B
        bne     L8B07                           ; 8B0C
        beq     L8AFB                           ; 8B0E
        ldx     #$10                            ; 8B10
L8B12:  lda     #$20                            ; 8B12
        sta     $DE00                           ; 8B14
        lda     ($0F),y                         ; 8B17
        stx     $DE00                           ; 8B19
        inc     $01                             ; 8B1C
        sta     ($AE),y                         ; 8B1E
L8B20:  dec     $01                             ; 8B20
        iny                                     ; 8B22
        cpy     #$00                            ; 8B23
        bne     L8B12                           ; 8B25
        beq     L8AFB                           ; 8B27
        eor     ($AE),y                         ; 8B29
        beq     L8B20                           ; 8B2B
        lda     #$30                            ; 8B2D
        sta     $90                             ; 8B2F
        bne     L8B20                           ; 8B31
L8B33:  ldy     #$59                            ; 8B33
        bit     $9D                             ; 8B35
        bpl     L8B4E                           ; 8B37
        lda     #$58                            ; 8B39
        ldy     #$8B                            ; 8B3B
        jsr     LAB1E                           ; 8B3D
        ldy     #$00                            ; 8B40
L8B42:  jsr     LFFCF                           ; 8B42
        cpy     #$00                            ; 8B45
        bne     L8B4A                           ; 8B47
        tay                                     ; 8B49
L8B4A:  cmp     #$0D                            ; 8B4A
        bne     L8B42                           ; 8B4C
L8B4E:  cpy     #$59                            ; 8B4E
        bne     L8B55                           ; 8B50
        jmp     ar_detect_drive                 ; 8B52

; ----------------------------------------------------------------------------
L8B55:  pla                                     ; 8B55
        pla                                     ; 8B56
        rts                                     ; 8B57

; ----------------------------------------------------------------------------
        ora     $5241                           ; 8B58
        eor     $20                             ; 8B5B
        eor     $554F,y                         ; 8B5D
        jsr     L5553                           ; 8B60
        .byte   $52                             ; 8B63
        eor     $3F                             ; 8B64
        jsr     LA500                           ; 8B66
        .byte   $B7                             ; 8B69
        cmp     #$03                            ; 8B6A
        bcc     L8B83                           ; 8B6C
        ldy     #$00                            ; 8B6E
        jsr     LDF80                           ; 8B70
        cmp     #$3F                            ; 8B73
        bne     L8B83                           ; 8B75
        iny                                     ; 8B77
        jsr     LDF80                           ; 8B78
        cmp     #$2A                            ; 8B7B
        bne     L8B83                           ; 8B7D
        lda     #$3F                            ; 8B7F
        sta     ($BB),y                         ; 8B81
L8B83:  rts                                     ; 8B83

; ----------------------------------------------------------------------------
L8B84:  ldy     #$00                            ; 8B84
L8B86:  jsr     LDF80                           ; 8B86
        cmp     #$3D                            ; 8B89
        beq     L8B9A                           ; 8B8B
        cmp     #$2A                            ; 8B8D
        bne     L8B95                           ; 8B8F
        lda     #$A0                            ; 8B91
        sta     ($BB),y                         ; 8B93
L8B95:  iny                                     ; 8B95
        cpy     $B7                             ; 8B96
        bne     L8B86                           ; 8B98
L8B9A:  rts                                     ; 8B9A

; ----------------------------------------------------------------------------
L8B9B:  lda     $BB                             ; 8B9B
        clc                                     ; 8B9D
        adc     #$02                            ; 8B9E
        sta     $BB                             ; 8BA0
        bcc     L8BA6                           ; 8BA2
        inc     $BC                             ; 8BA4
L8BA6:  dec     $B7                             ; 8BA6
        dec     $B7                             ; 8BA8
L8BAA:  rts                                     ; 8BAA

; ----------------------------------------------------------------------------
L8BAB:  iny                                     ; 8BAB
        jsr     LDF80                           ; 8BAC
        and     #$0F                            ; 8BAF
        tay                                     ; 8BB1
        cmp     #$08                            ; 8BB2
        bcc     L8BAA                           ; 8BB4
        jsr     ar_listen_cmd                   ; 8BB6
        lda     #$77                            ; 8BB9
        ldx     #$00                            ; 8BBB
        jsr     ar_send_ae                      ; 8BBD
        lda     #$02                            ; 8BC0
        jsr     LFFA8                           ; 8BC2
        tya                                     ; 8BC5
        ora     #$40                            ; 8BC6
        tax                                     ; 8BC8
        tya                                     ; 8BC9
        ora     #$20                            ; 8BCA
        jsr     ar_send_ae                      ; 8BCC
        sty     $BA                             ; 8BCF
        jmp     ar_err_channel                  ; 8BD1

; ----------------------------------------------------------------------------
ar_at_scratch:
        jsr     L8B33                           ; 8BD4
        and     #$20                            ; 8BD7
        beq     L8C2A                           ; 8BD9
        ldx     #$15                            ; 8BDB
        jsr     L88DF                           ; 8BDD
        jmp     LFFAE                           ; 8BE0

; ----------------------------------------------------------------------------
L8BE3:  cmp     #$3D                            ; 8BE3
        beq     L8BAB                           ; 8BE5
        cmp     #$52                            ; 8BE7
        beq     L8C06                           ; 8BE9
        cmp     #$48                            ; 8BEB
        bne     L8C2A                           ; 8BED
        jsr     L8AC5                           ; 8BEF
        bmi     L8C2A                           ; 8BF2
        jsr     L8B9B                           ; 8BF4
        beq     L8C05                           ; 8BF7
        lda     #$2C                            ; 8BF9
        jsr     L8AC7                           ; 8BFB
        sty     $FE                             ; 8BFE
        jsr     L807A                           ; 8C00
        .byte   $1E                             ; 8C03
        .byte   $80                             ; 8C04
L8C05:  rts                                     ; 8C05

; ----------------------------------------------------------------------------
L8C06:  jsr     L8B84                           ; 8C06
        beq     L8C2A                           ; 8C09
; wedge @ command dispatch (@S, @N, @$, @=, @R, @H)
ar_atcmd:
        lda     $B7                             ; 8C0B
        bne     L8C12                           ; 8C0D
        jmp     ar_err_channel                  ; 8C0F

; ----------------------------------------------------------------------------
L8C12:  ldy     #$00                            ; 8C12
        jsr     LDF80                           ; 8C14
        cmp     #$53                            ; 8C17
        beq     ar_at_scratch                   ; 8C19
        cmp     #$24                            ; 8C1B
        beq     L8C39                           ; 8C1D
        cmp     #$4E                            ; 8C1F
        bne     L8BE3                           ; 8C21
        jsr     L8B33                           ; 8C23
        and     #$20                            ; 8C26
        bne     L8C31                           ; 8C28
L8C2A:  lda     #$6F                            ; 8C2A
; SA=A, kernal open ($F3D5)
ar_open_sa:
        sta     $B9                             ; 8C2C
        jmp     LDF87                           ; 8C2E

; ----------------------------------------------------------------------------
L8C31:  ldy     #$0A                            ; 8C31
        jsr     ar_upload0                      ; 8C33
        jsr     LFFAE                           ; 8C36
L8C39:  jsr     L8C40                           ; 8C39
        jsr     L8118                           ; 8C3C
        rts                                     ; 8C3F

; ----------------------------------------------------------------------------
L8C40:  lda     #$0D                            ; 8C40
        jmp     LFFD2                           ; 8C42

; ----------------------------------------------------------------------------
; SAVE vector handler
ar_save_entry:
        lda     $C1                             ; 8C45
        sta     $C3                             ; 8C47
        lda     $C2                             ; 8C49
        sta     $C4                             ; 8C4B
L8C4D:  lda     $C2                             ; 8C4D
        cmp     #$03                            ; 8C4F
        bcc     L8C74                           ; 8C51
        ldx     #$FE                            ; 8C53
        ldy     $B7                             ; 8C55
        cpy     #$03                            ; 8C57
        bcc     L8C6D                           ; 8C59
        dey                                     ; 8C5B
        jsr     LDF80                           ; 8C5C
        cmp     #$57                            ; 8C5F
        bne     L8C6D                           ; 8C61
        dey                                     ; 8C63
        jsr     LDF80                           ; 8C64
        cmp     #$2C                            ; 8C67
        bne     L8C6D                           ; 8C69
        ldx     #$F0                            ; 8C6B
L8C6D:  stx     $BF                             ; 8C6D
L8C6F:  jsr     ar_detect_drive                 ; 8C6F
        bne     L8C7A                           ; 8C72
L8C74:  jsr     L807C                           ; 8C74
        sbc     $60F5                           ; 8C77
L8C7A:  and     #$20                            ; 8C7A
        bne     L8C82                           ; 8C7C
        lda     #$FE                            ; 8C7E
        sta     $BF                             ; 8C80
L8C82:  lda     $B7                             ; 8C82
        beq     L8C74                           ; 8C84
        jsr     L8079                           ; 8C86
        inc     $8C                             ; 8C89
        jsr     LF642                           ; 8C8B
        lda     $90                             ; 8C8E
        cmp     #$55                            ; 8C90
        beq     L8CAB                           ; 8C92
        asl     a                               ; 8C94
        php                                     ; 8C95
        lsr     a                               ; 8C96
        plp                                     ; 8C97
        bcs     L8CC5                           ; 8C98
        bit     $9D                             ; 8C9A
        bpl     L8CC4                           ; 8C9C
        lda     $90                             ; 8C9E
        beq     L8CC4                           ; 8CA0
        jsr     L8C40                           ; 8CA2
        jsr     L811B                           ; 8CA5
        jmp     L8CC4                           ; 8CA8

; ----------------------------------------------------------------------------
L8CAB:  lda     #$C6                            ; 8CAB
        ldy     #$8C                            ; 8CAD
        jsr     LAB1E                           ; 8CAF
        lda     #$00                            ; 8CB2
        sta     $C6                             ; 8CB4
L8CB6:  jsr     LEA87                           ; 8CB6
        jsr     LF142                           ; 8CB9
        cmp     #$41                            ; 8CBC
        beq     L8C6F                           ; 8CBE
        cmp     #$42                            ; 8CC0
        bne     L8CB6                           ; 8CC2
L8CC4:  clc                                     ; 8CC4
L8CC5:  rts                                     ; 8CC5

; ----------------------------------------------------------------------------
full_msg:
        ora     $5546                           ; 8CC6
        jmp     L3A4C                           ; 8CC9

; ----------------------------------------------------------------------------
        jsr     L413C                           ; 8CCC
        rol     $5420,x                         ; 8CCF
        .byte   $52                             ; 8CD2
        eor     $4120,y                         ; 8CD3
        .byte   $47                             ; 8CD6
        eor     ($49,x)                         ; 8CD7
        lsr     $2020                           ; 8CD9
        .byte   $3C                             ; 8CDC
        .byte   $42                             ; 8CDD
        rol     $5120,x                         ; 8CDE
        eor     $49,x                           ; 8CE1
        .byte   $54                             ; 8CE3
        .byte   $0D                             ; 8CE4
        brk                                     ; 8CE5
; turbo save body (called via bank trampoline)
ar_save_turbo:
        ldy     #$01                            ; 8CE6
        jsr     LDF80                           ; 8CE8
        cmp     #$2A                            ; 8CEB
        beq     L8CF3                           ; 8CED
        cmp     #$3F                            ; 8CEF
        bne     L8CFE                           ; 8CF1
L8CF3:  dey                                     ; 8CF3
        jsr     LDF80                           ; 8CF4
        cmp     #$3F                            ; 8CF7
        bne     L8CFE                           ; 8CF9
        jsr     L8B9B                           ; 8CFB
L8CFE:  jsr     L8B84                           ; 8CFE
        jsr     L8AC5                           ; 8D01
        bmi     L8D25                           ; 8D04
        bit     $1F                             ; 8D06
        bmi     L8D25                           ; 8D08
        ldy     #$00                            ; 8D0A
        jsr     LDF80                           ; 8D0C
        cmp     #$40                            ; 8D0F
        bne     L8D25                           ; 8D11
        lda     #$53                            ; 8D13
        sta     ($BB),y                         ; 8D15
        jsr     L8C2A                           ; 8D17
        ldy     #$00                            ; 8D1A
        lda     #$40                            ; 8D1C
        sta     ($BB),y                         ; 8D1E
        bcs     L8D2C                           ; 8D20
        jsr     L8B9B                           ; 8D22
L8D25:  lda     #$61                            ; 8D25
        jsr     ar_open_sa                      ; 8D27
        bcc     L8D31                           ; 8D2A
L8D2C:  lda     #$85                            ; 8D2C
L8D2E:  sta     $90                             ; 8D2E
        rts                                     ; 8D30

; ----------------------------------------------------------------------------
L8D31:  jsr     LDFA5                           ; 8D31
        lda     #$61                            ; 8D34
        jsr     L80CB                           ; 8D36
        jsr     ar_send_ae                      ; 8D39
        jsr     LFFAE                           ; 8D3C
        lda     $90                             ; 8D3F
        beq     L8D47                           ; 8D41
        lda     #$0A                            ; 8D43
        bne     L8D2E                           ; 8D45
L8D47:  jsr     ar_save_state                   ; 8D47
        txs                                     ; 8D4A
        jsr     L8F87                           ; 8D4B
        bne     L8D58                           ; 8D4E
        jsr     L8077                           ; 8D50
        .byte   $1B                             ; 8D53
        .byte   $80                             ; 8D54
        jsr     L8F91                           ; 8D55
L8D58:  jsr     ar_save_upload                  ; 8D58
        lda     $BF                             ; 8D5B
        cmp     #$FE                            ; 8D5D
        beq     L8D64                           ; 8D5F
        jmp     ar_warp_save                    ; 8D61

; ----------------------------------------------------------------------------
L8D64:  ldy     $1F                             ; 8D64
        bmi     ar_save_loop                    ; 8D66
        txa                                     ; 8D68
        jsr     ar_send_byte                    ; 8D69
L8D6C:  iny                                     ; 8D6C
        bne     L8D6C                           ; 8D6D
        bit     $DD00                           ; 8D6F
        bvc     ar_save_loop                    ; 8D72
        jmp     ar_save_full                    ; 8D74

; ----------------------------------------------------------------------------
ar_save_loop:
        ldx     #$04                            ; 8D77
L8D79:  jsr     L8047                           ; 8D79
        jsr     L0115                           ; 8D7C
        tya                                     ; 8D7F
        clc                                     ; 8D80
        adc     $AC                             ; 8D81
        sta     $AC                             ; 8D83
        bcc     L8D89                           ; 8D85
        inc     $AD                             ; 8D87
L8D89:  dec     L0200                           ; 8D89
        php                                     ; 8D8C
        jsr     ar_send_page                    ; 8D8D
        ldx     #$02                            ; 8D90
        plp                                     ; 8D92
        bne     L8D79                           ; 8D93
ar_save_done:
        lda     $AE                             ; 8D95
        sta     $AC                             ; 8D97
        lda     $AF                             ; 8D99
        sta     $AD                             ; 8D9B
        lda     #$00                            ; 8D9D
        jmp     ar_save_exit                    ; 8D9F

; ----------------------------------------------------------------------------
; X=block count, Y=bytes in last block
ar_save_blocks:
        ldx     $BF                             ; 8DA2
        jsr     LFB8E                           ; 8DA4
        cpx     #$FE                            ; 8DA7
        bne     L8DB5                           ; 8DA9
        lda     $AC                             ; 8DAB
        sbc     #$02                            ; 8DAD
        sta     $AC                             ; 8DAF
        bcs     L8DB5                           ; 8DB1
        dec     $AD                             ; 8DB3
L8DB5:  ldx     #$01                            ; 8DB5
L8DB7:  lda     $AE                             ; 8DB7
        sec                                     ; 8DB9
        sbc     $AC                             ; 8DBA
        tay                                     ; 8DBC
        lda     $AF                             ; 8DBD
        sbc     $AD                             ; 8DBF
        beq     L8DD1                           ; 8DC1
L8DC3:  lda     $AC                             ; 8DC3
        clc                                     ; 8DC5
        adc     $BF                             ; 8DC6
        sta     $AC                             ; 8DC8
        bcc     L8DCE                           ; 8DCA
        inc     $AD                             ; 8DCC
L8DCE:  inx                                     ; 8DCE
        bne     L8DB7                           ; 8DCF
L8DD1:  cpy     $BF                             ; 8DD1
        beq     L8DD7                           ; 8DD3
        bcs     L8DC3                           ; 8DD5
L8DD7:  lda     $BF                             ; 8DD7
        cmp     #$F0                            ; 8DD9
        beq     L8DDF                           ; 8DDB
        iny                                     ; 8DDD
        iny                                     ; 8DDE
L8DDF:  jmp     LFB8E                           ; 8DDF

; ----------------------------------------------------------------------------
ar_save_upload:
        ldx     #$0E                            ; 8DE2
        ldy     $1F                             ; 8DE4
        bmi     L8DF4                           ; 8DE6
        ldx     #$00                            ; 8DE8
        ldy     #$05                            ; 8DEA
        lda     $BF                             ; 8DEC
        cmp     #$F0                            ; 8DEE
        bne     L8DF4                           ; 8DF0
        ldy     #$0F                            ; 8DF2
L8DF4:  jsr     ar_upload                       ; 8DF4
        jsr     ar_save_blocks                  ; 8DF7
        stx     L0200                           ; 8DFA
        sty     $0201                           ; 8DFD
        lda     $C3                             ; 8E00
        sta     $0202                           ; 8E02
        lda     $C4                             ; 8E05
        sta     $0203                           ; 8E07
        ldy     #$3F                            ; 8E0A
L8E0C:  lda     L8E1B,y                         ; 8E0C
        sta     $FF,y                           ; 8E0F
        dey                                     ; 8E12
        bne     L8E0C                           ; 8E13
        sty     $22                             ; 8E15
        lda     #$02                            ; 8E17
        sta     $23                             ; 8E19
L8E1B:  rts                                     ; 8E1B

; ----------------------------------------------------------------------------
        inc     $01                             ; 8E1C
        lda     ($AC),y                         ; 8E1E
        sta     $29                             ; 8E20
        iny                                     ; 8E22
        lda     ($AC),y                         ; 8E23
        sta     $2A                             ; 8E25
        iny                                     ; 8E27
        lda     ($AC),y                         ; 8E28
        sta     $2B                             ; 8E2A
        dec     $01                             ; 8E2C
        jmp     L9073                           ; 8E2E

; ----------------------------------------------------------------------------
        inc     $01                             ; 8E31
        ldy     #$00                            ; 8E33
L8E35:  lda     ($AC),y                         ; 8E35
        sta     L0200,x                         ; 8E37
        iny                                     ; 8E3A
        inx                                     ; 8E3B
        bne     L8E35                           ; 8E3C
        dec     $01                             ; 8E3E
        rts                                     ; 8E40

; ----------------------------------------------------------------------------
        .byte   $A9,$0A,$85,$32,$4A,$85,$31,$20 ; 8E41
        .byte   $A1,$03,$20,$00,$06,$20,$AC,$03 ; 8E49
        .byte   $B1,$30,$D0,$0B,$AE,$01,$05,$CA ; 8E51
        .byte   $86,$81,$98,$85,$80,$F0,$08,$A9 ; 8E59
        .byte   $02,$20,$41,$DE,$20,$21,$F1,$A0 ; 8E61
        .byte   $01,$B9,$80,$00,$91,$30,$88,$10 ; 8E69
        .byte   $F8,$20,$00,$03,$E6,$B6,$A5,$81 ; 8E71
        .byte   $85,$0B,$A5,$80,$C5,$0A,$F0,$C0 ; 8E79
        .byte   $85,$0A,$A9,$01,$2C,$A7,$03,$10 ; 8E81
        .byte   $03,$4C,$B5,$99,$4C,$18,$F4,$A2 ; 8E89
        .byte   $01,$86,$82,$86,$83,$20,$6C,$03 ; 8E91
        .byte   $AA,$AC,$FC,$02,$D0,$0C,$CA,$EC ; 8E99
        .byte   $FA,$02,$90,$06,$8C,$00,$18,$4C ; 8EA1
        .byte   $4B,$EB,$20,$AC,$03,$A9,$05,$8D ; 8EA9
        .byte   $89,$01,$AD,$A7,$03,$0A,$A9,$08 ; 8EB1
        .byte   $90,$02,$A9,$06,$85,$69,$A2,$74 ; 8EB9
        .byte   $BD,$74,$F5,$90,$03,$BD,$74,$97 ; 8EC1
        .byte   $9D,$FF,$02,$BD,$61,$01,$9D,$FF ; 8EC9
        .byte   $05,$CA,$D0,$EC,$A9,$60,$B0,$03 ; 8ED1
        .byte   $8D,$64,$03,$8D,$74,$03,$20,$93 ; 8ED9
        .byte   $DF,$0A,$AA,$B5,$06,$85,$0A,$B5 ; 8EE1
        .byte   $07,$85,$0B,$2C,$A7,$03,$10,$0F ; 8EE9
        .byte   $58,$20,$48,$D0,$A5,$0A,$85,$80 ; 8EF1
        .byte   $A5,$0B,$85,$81,$20,$90,$EF,$A9 ; 8EF9
        .byte   $40,$8D,$F9,$02,$A9,$B0,$A2,$02 ; 8F01
        .byte   $20,$87,$03,$20,$AC,$03,$58,$A5 ; 8F09
        .byte   $0A,$F0,$13,$85,$08,$A9,$E0,$85 ; 8F11
        .byte   $01,$A5,$01,$30,$FC,$C9,$02,$90 ; 8F19
        .byte   $EE,$A2,$02,$4C,$0A,$E6,$A2,$09 ; 8F21
        .byte   $BD,$F3,$04,$9D,$00,$02,$CA,$D0 ; 8F29
        .byte   $F7,$4C,$01,$02,$20,$A5,$DB,$20 ; 8F31
        .byte   $F4,$EE,$4C,$27,$D2             ; 8F39
; ----------------------------------------------------------------------------
ar_warp_save:
        ldx     #$BA                            ; 8F3E
        txs                                     ; 8F40
        jsr     ar_send_page                    ; 8F41
        lda     L0200                           ; 8F44
        sta     $12                             ; 8F47
        jsr     L8188                           ; 8F49
        bpl     L8F52                           ; 8F4C
; drive released CLK after block count -> ST=$55 (FULL)
ar_save_full:
        lda     #$55                            ; 8F4E
        bne     ar_save_exit                    ; 8F50
L8F52:  sta     $10                             ; 8F52
        jsr     L8188                           ; 8F54
        sta     $0F                             ; 8F57
        lda     $AC                             ; 8F59
        sta     $0C                             ; 8F5B
        lda     $AD                             ; 8F5D
        sta     $0D                             ; 8F5F
        jsr     L9020                           ; 8F61
        bne     L8F69                           ; 8F64
L8F66:  jsr     L8F9D                           ; 8F66
L8F69:  jsr     L8047                           ; 8F69
        jsr     L905B                           ; 8F6C
        dec     $12                             ; 8F6F
        bne     L8F66                           ; 8F71
        lda     #$00                            ; 8F73
ar_save_exit:
        sta     $90                             ; 8F75
        jsr     L8F87                           ; 8F77
        bne     L8F84                           ; 8F7A
        jsr     L8F91                           ; 8F7C
        jsr     L8077                           ; 8F7F
        .byte   $1E                             ; 8F82
        .byte   $80                             ; 8F83
L8F84:  jmp     ar_restore                      ; 8F84

; ----------------------------------------------------------------------------
L8F87:  ldx     #$9F                            ; 8F87
        ldy     #$00                            ; 8F89
        jsr     L9FA2                           ; 8F8B
        cmp     #$41                            ; 8F8E
        rts                                     ; 8F90

; ----------------------------------------------------------------------------
L8F91:  lda     #$04                            ; 8F91
        ldy     #$84                            ; 8F93
        ldx     #$06                            ; 8F95
        jsr     L8077                           ; 8F97
        .byte   $12                             ; 8F9A
        .byte   $80                             ; 8F9B
        rts                                     ; 8F9C

; ----------------------------------------------------------------------------
L8F9D:  ldy     $11                             ; 8F9D
        tya                                     ; 8F9F
        dey                                     ; 8FA0
        clc                                     ; 8FA1
        adc     $0F                             ; 8FA2
        cmp     $13                             ; 8FA4
        bcc     L8FB9                           ; 8FA6
        cpy     #$01                            ; 8FA8
        bne     L8FB2                           ; 8FAA
        and     #$01                            ; 8FAC
        eor     #$01                            ; 8FAE
        bpl     L8FB9                           ; 8FB0
L8FB2:  ldx     $14                             ; 8FB2
        inc     $14                             ; 8FB4
        lda     L903F,x                         ; 8FB6
L8FB9:  sta     $0F                             ; 8FB9
        bne     L8FDD                           ; 8FBB
L8FBD:  inc     $10                             ; 8FBD
        lda     $10                             ; 8FBF
        cmp     #$12                            ; 8FC1
        beq     L8FBD                           ; 8FC3
        lda     $AC                             ; 8FC5
        ldx     $AD                             ; 8FC7
        cpy     #$01                            ; 8FC9
        bne     L8FD2                           ; 8FCB
        jsr     L8FFB                           ; 8FCD
        beq     L8FD7                           ; 8FD0
L8FD2:  ldy     $13                             ; 8FD2
        jsr     L8FF7                           ; 8FD4
L8FD7:  sta     $0C                             ; 8FD7
        stx     $0D                             ; 8FD9
        beq     L9020                           ; 8FDB
L8FDD:  ldx     $AD                             ; 8FDD
        lda     $AC                             ; 8FDF
        cpy     #$01                            ; 8FE1
        beq     L8FFB                           ; 8FE3
        lda     $0F                             ; 8FE5
        lsr     a                               ; 8FE7
        bcc     L8FF6                           ; 8FE8
        adc     #$08                            ; 8FEA
        ldx     $13                             ; 8FEC
        cpx     #$13                            ; 8FEE
        adc     #$00                            ; 8FF0
        cpx     #$15                            ; 8FF2
        adc     #$00                            ; 8FF4
L8FF6:  tay                                     ; 8FF6
L8FF7:  ldx     $0D                             ; 8FF7
        lda     $0C                             ; 8FF9
L8FFB:  clc                                     ; 8FFB
        adc     #$F0                            ; 8FFC
        bcc     L9001                           ; 8FFE
        inx                                     ; 9000
L9001:  dey                                     ; 9001
        bne     L8FFB                           ; 9002
        sta     $AC                             ; 9004
        stx     $AD                             ; 9006
        rts                                     ; 9008

; ----------------------------------------------------------------------------
L9009:  ldx     $10                             ; 9009
        lda     #$00                            ; 900B
        cpx     #$12                            ; 900D
        adc     #$00                            ; 900F
        cpx     #$19                            ; 9011
        adc     #$00                            ; 9013
        cpx     #$1F                            ; 9015
        adc     #$00                            ; 9017
        tax                                     ; 9019
        lda     L9037,x                         ; 901A
        sta     $13                             ; 901D
        rts                                     ; 901F

; ----------------------------------------------------------------------------
L9020:  jsr     L9009                           ; 9020
        ldx     $0F                             ; 9023
        bne     L9030                           ; 9025
        cmp     $12                             ; 9027
        lda     L903B,x                         ; 9029
        ldx     #$07                            ; 902C
        bcc     L9032                           ; 902E
L9030:  ldx     #$02                            ; 9030
L9032:  sta     $14                             ; 9032
        stx     $11                             ; 9034
        rts                                     ; 9036

; ----------------------------------------------------------------------------
L9037:  ora     $13,x                           ; 9037
        .byte   $12                             ; 9039
        .byte   $11                             ; 903A
L903B:  brk                                     ; 903B
        .byte   $07                             ; 903C
        .byte   $0E                             ; 903D
        .byte   $15                             ; 903E
L903F:  ora     ($02,x)                         ; 903F
        .byte   $03                             ; 9041
        .byte   $04                             ; 9042
        ora     $06                             ; 9043
        brk                                     ; 9045
        .byte   $02                             ; 9046
        .byte   $04                             ; 9047
        asl     $01                             ; 9048
        .byte   $03                             ; 904A
        ora     $00                             ; 904B
        .byte   $03                             ; 904D
        asl     $02                             ; 904E
        ora     $01                             ; 9050
        .byte   $04                             ; 9052
        brk                                     ; 9053
        .byte   $04                             ; 9054
        ora     ($05,x)                         ; 9055
        .byte   $02                             ; 9057
        asl     $03                             ; 9058
        brk                                     ; 905A
L905B:  ldy     #$00                            ; 905B
        sty     $22                             ; 905D
        sty     $15                             ; 905F
        sty     $2C                             ; 9061
        iny                                     ; 9063
        sty     $23                             ; 9064
        lda     #$50                            ; 9066
        sta     $2E                             ; 9068
        ldy     #$BE                            ; 906A
        sty     $2D                             ; 906C
L906E:  ldy     $2C                             ; 906E
        jmp     L0100                           ; 9070

; ----------------------------------------------------------------------------
L9073:  iny                                     ; 9073
        sty     $2C                             ; 9074
        ldy     $2D                             ; 9076
        lda     $29                             ; 9078
        jsr     L90C2                           ; 907A
        lda     $2A                             ; 907D
        asl     $29                             ; 907F
        rol     a                               ; 9081
        asl     $29                             ; 9082
        rol     a                               ; 9084
        jsr     L90C2                           ; 9085
        lda     $2A                             ; 9088
        lsr     $2B                             ; 908A
        ror     a                               ; 908C
        lsr     $2B                             ; 908D
        ror     a                               ; 908F
        lsr     a                               ; 9090
        lsr     a                               ; 9091
        jsr     L90C2                           ; 9092
        lda     $2B                             ; 9095
        jsr     L90C2                           ; 9097
        sty     $2D                             ; 909A
        dec     $2E                             ; 909C
        bne     L906E                           ; 909E
        ldx     $15                             ; 90A0
        lda     L90D5,x                         ; 90A2
        sta     ($22),y                         ; 90A5
        iny                                     ; 90A7
        sta     ($22),y                         ; 90A8
        lda     $0F                             ; 90AA
        sta     $01BB                           ; 90AC
        lda     $10                             ; 90AF
        sta     $01BC                           ; 90B1
        ldy     #$01                            ; 90B4
        sty     $23                             ; 90B6
        ldy     #$BB                            ; 90B8
        jsr     L8244                           ; 90BA
        inc     $23                             ; 90BD
        jmp     ar_send_page                    ; 90BF

; ----------------------------------------------------------------------------
L90C2:  and     #$3F                            ; 90C2
        tax                                     ; 90C4
        eor     $15                             ; 90C5
        stx     $15                             ; 90C7
        tax                                     ; 90C9
        lda     L90D5,x                         ; 90CA
        sta     ($22),y                         ; 90CD
        iny                                     ; 90CF
        bne     L90D4                           ; 90D0
        inc     $23                             ; 90D2
L90D4:  rts                                     ; 90D4

; ----------------------------------------------------------------------------
L90D5:  eor     #$56                            ; 90D5
        .byte   $4B                             ; 90D7
        .byte   $5A                             ; 90D8
        sta     L9BAA,y                         ; 90D9
        lda     $5D4E                           ; 90DC
        .byte   $53                             ; 90DF
        adc     $9E                             ; 90E0
        .byte   $B2                             ; 90E2
        ldx     $B5                             ; 90E3
        adc     #$76                            ; 90E5
        .byte   $6B                             ; 90E7
        .byte   $7A                             ; 90E8
        lda     $BBCE,y                         ; 90E9
        .byte   $D3                             ; 90EC
        ror     $7392                           ; 90ED
        sta     $C9,x                           ; 90F0
        dec     $CB,x                           ; 90F2
        .byte   $DA                             ; 90F4
        lsr     a                               ; 90F5
        eor     $5B4D,y                         ; 90F6
        txs                                     ; 90F9
        .byte   $AB                             ; 90FA
        sta     $52AE,x                         ; 90FB
        lsr     $6655,x                         ; 90FE
        lda     $B3                             ; 9101
        lda     #$B6                            ; 9103
        ror     a                               ; 9105
        adc     $7B6D,y                         ; 9106
        tsx                                     ; 9109
        .byte   $D2                             ; 910A
        lda     $72D5,x                         ; 910B
        .byte   $93                             ; 910E
        adc     $96,x                           ; 910F
        dex                                     ; 9111
        cmp     $DBCD,y                         ; 9112
        .byte   $A9,$07,$20,$7A,$03,$A2,$03,$BD ; 9115
        .byte   $00,$07,$95,$C7,$CA,$10,$F8,$8E ; 911D
        .byte   $AF,$02,$58,$20,$42,$D0,$78,$20 ; 9125
        .byte   $78,$04,$A2,$64,$BD,$74,$F5,$9D ; 912D
        .byte   $FF,$02,$CA,$D0,$F7,$A9,$60,$8D ; 9135
        .byte   $64,$03,$A9,$01,$8D,$89,$01,$A0 ; 913D
        .byte   $BB,$20,$64,$01,$A9,$07,$20,$7A ; 9145
        .byte   $03,$AD,$BB,$01,$85,$0F,$AD,$BC ; 914D
        .byte   $01,$F0,$2E,$85,$0E,$C5,$22,$F0 ; 9155
        .byte   $09,$A9,$B0,$85,$04,$58,$A5,$04 ; 915D
        .byte   $30,$FC,$78,$A9,$55,$8D,$BB,$01 ; 9165
        .byte   $A9,$D4,$8D,$BC,$01,$A9,$AD,$8D ; 916D
        .byte   $BD,$01,$AD,$0C,$1C,$09,$0E,$8D ; 9175
        .byte   $0C,$1C,$20,$14,$03,$C6,$C7,$D0 ; 917D
        .byte   $B9,$58,$20,$42,$D0,$4C,$94,$C1 ; 9185
        .byte   $A9,$01,$85,$80,$A9,$00,$85,$81 ; 918D
        .byte   $A5,$81,$85,$C1,$A5,$80,$85,$C0 ; 9195
        .byte   $20,$50,$05,$20,$48,$05,$08,$20 ; 919D
        .byte   $1E,$05,$28,$F0,$EB,$C6,$C2,$D0 ; 91A5
        .byte   $F2,$A5,$C1,$85,$81,$A5,$C0,$85 ; 91AD
        .byte   $80,$20,$50,$05,$20,$48,$05,$B1 ; 91B5
        .byte   $6D,$5D,$E9,$EF,$91,$6D,$A4,$6F ; 91BD
        .byte   $B1,$6D,$38,$E9,$01,$91,$6D,$20 ; 91C5
        .byte   $1E,$05,$C6,$C2,$D0,$E6,$A0,$00 ; 91CD
        .byte   $84,$0F,$20,$80,$03,$A9,$CA,$20 ; 91D5
        .byte   $F2,$04,$A5,$C0,$20,$B8,$03,$A5 ; 91DD
        .byte   $C1,$20,$B8,$03,$A0,$13,$A5,$C9 ; 91E5
        .byte   $91,$6D,$C8,$A5,$CA,$91,$6D,$C8 ; 91ED
        .byte   $A5,$C8,$91,$6D,$C8,$A9,$FF,$91 ; 91F5
        .byte   $6D,$A0,$1C,$A5,$C7,$91,$6D,$4C ; 91FD
        .byte   $80,$03,$48,$AC,$61,$02,$84,$0F ; 9205
        .byte   $20,$83,$03,$A9,$07,$85,$6E,$AD ; 920D
        .byte   $67,$02,$85,$6D,$A0,$02,$A5,$C1 ; 9215
        .byte   $91,$6D,$88,$A5,$C0,$91,$6D,$88 ; 921D
        .byte   $68,$91,$6D,$98,$A0,$1D,$91,$6D ; 9225
        .byte   $88,$C0,$13,$D0,$F9,$60,$A5,$81 ; 922D
        .byte   $18,$69,$02,$C5,$C3,$90,$13,$29 ; 9235
        .byte   $01,$49,$01,$D0,$0D,$E6,$80,$A5 ; 923D
        .byte   $80,$C9,$12,$F0,$F8,$20,$54,$05 ; 9245
        .byte   $A9,$00,$85,$81,$C9,$24,$90,$19 ; 924D
        .byte   $20,$B6,$03,$A9,$72,$4C,$C8,$C1 ; 9255
        .byte   $A5,$80,$0A,$0A,$A8,$4C,$D2,$EF ; 925D
        .byte   $A6,$C7,$86,$C2,$20,$4B,$F2,$85 ; 9265
        .byte   $C3,$60,$58,$20,$42,$D0,$A9,$82 ; 926D
        .byte   $A2,$12,$A0,$09,$86,$C0,$84,$C1 ; 9275
        .byte   $20,$F2,$04,$20,$80,$03,$20,$6C ; 927D
        .byte   $03,$85,$0F,$F0,$07,$A9,$07,$20 ; 9285
        .byte   $7A,$03,$D0,$EF,$4C,$71,$04,$A9 ; 928D
        .byte   $08,$8D,$00,$18,$A9,$0A,$8D,$2A ; 9295
        .byte   $02,$20,$EE,$C1,$20,$98,$C3,$20 ; 929D
        .byte   $20,$C3,$20,$CA,$C3,$A9,$00,$85 ; 92A5
        .byte   $86,$20,$9D,$C4,$30,$69,$A0,$00 ; 92AD
        .byte   $B1,$94,$29,$0F,$C9,$0A,$F0,$03 ; 92B5
        .byte   $4C,$35,$C8,$20,$B6,$C8,$A0,$01 ; 92BD
        .byte   $E6,$86,$B1,$94,$85,$80,$C8,$B1 ; 92C5
        .byte   $94,$85,$81,$A0,$1C,$B1,$94,$85 ; 92CD
        .byte   $C0,$A5,$80,$20,$4B,$F2,$85,$C1 ; 92D5
        .byte   $A5,$80,$0A,$0A,$A8,$20,$D2,$EF ; 92DD
        .byte   $20,$62,$EF,$C6,$C0,$F0,$1F,$A5 ; 92E5
        .byte   $81,$18,$69,$02,$C5,$C1,$90,$10 ; 92ED
        .byte   $29,$01,$49,$01,$D0,$0A,$E6,$80 ; 92F5
        .byte   $A5,$80,$C9,$12,$F0,$F8,$A9,$00 ; 92FD
        .byte   $85,$81,$F0,$CD,$D0,$D2,$A9,$90 ; 9305
        .byte   $A2,$04,$86,$F9,$20,$7D,$D5,$20 ; 930D
        .byte   $99,$D5,$20,$8B,$C4,$10,$97,$4C ; 9315
        .byte   $72,$C8                         ; 931D
; ----------------------------------------------------------------------------
L931F:  jsr     L80C9                           ; 931F
        bcs     L9350                           ; 9322
        lda     #$44                            ; 9324
        ldx     #$30                            ; 9326
        jsr     ar_send_ae                      ; 9328
        jsr     LFFAE                           ; 932B
        lda     #$06                            ; 932E
        ldx     #$F8                            ; 9330
        ldy     #$DF                            ; 9332
        jsr     LFFBD                           ; 9334
        jsr     LF68F                           ; 9337
        lda     #$61                            ; 933A
        jsr     ar_open_sa                      ; 933C
        jsr     L8C40                           ; 933F
        jsr     ar_err_channel                  ; 9342
        bcs     L9350                           ; 9345
        jsr     LF642                           ; 9347
        jsr     L807A                           ; 934A
        and     $1880,y                         ; 934D
L9350:  rts                                     ; 9350

; ----------------------------------------------------------------------------
        rts                                     ; 9351

; ----------------------------------------------------------------------------
        lda     #$08                            ; 9352
        sta     $1800                           ; 9354
        lda     #$7A                            ; 9357
        sta     $1802                           ; 9359
        lda     #$0A                            ; 935C
        sta     $022A                           ; 935E
        jsr     LC1EE                           ; 9361
        jsr     LC398                           ; 9364
        jsr     LC320                           ; 9367
        jsr     LC3CA                           ; 936A
        jsr     LC49D                           ; 936D
        jsr     LC194                           ; 9370
        jsr     L03A1                           ; 9373
        ldy     #$1F                            ; 9376
L9378:  lda     ($94),y                         ; 9378
        jsr     L03B8                           ; 937A
        dey                                     ; 937D
        dey                                     ; 937E
        bpl     L9378                           ; 937F
        ldy     #$02                            ; 9381
        lda     ($94),y                         ; 9383
        sta     $0F                             ; 9385
        dey                                     ; 9387
        lda     ($94),y                         ; 9388
        sta     $0E                             ; 938A
        sty     $1C                             ; 938C
        dey                                     ; 938E
        lda     ($94),y                         ; 938F
        cmp     #$82                            ; 9391
        php                                     ; 9393
        ldy     #$1C                            ; 9394
        lda     ($94),y                         ; 9396
        sta     $8C                             ; 9398
        iny                                     ; 939A
        lda     ($94),y                         ; 939B
        sta     $8D                             ; 939D
        ldx     #$0C                            ; 939F
L93A1:  lda     $0364,x                         ; 93A1
        sta     $01,x                           ; 93A4
        dex                                     ; 93A6
        bpl     L93A1                           ; 93A7
        cli                                     ; 93A9
L93AA:  lda     $01                             ; 93AA
        ora     $02                             ; 93AC
        ora     $03                             ; 93AE
        bmi     L93AA                           ; 93B0
        jmp     L0403                           ; 93B2

; ----------------------------------------------------------------------------
        .byte   $80                             ; 93B5
        .byte   $80                             ; 93B6
        .byte   $80                             ; 93B7
        brk                                     ; 93B8
        brk                                     ; 93B9
        brk                                     ; 93BA
        brk                                     ; 93BB
        .byte   $12                             ; 93BC
        asl     $1112                           ; 93BD
        .byte   $12                             ; 93C0
        .byte   $03                             ; 93C1
        .byte   $BA,$8E,$3D,$03,$88,$8C,$AF,$02 ; 93C2
        .byte   $C8,$84,$11,$C8,$84,$1C,$A9,$20 ; 93CA
        .byte   $8D,$07,$1C,$20,$00,$C1,$78,$AE ; 93D2
        .byte   $05,$02,$A9,$04,$8D,$89,$01,$20 ; 93DA
        .byte   $62,$01,$EE,$89,$01,$CA,$D0,$F7 ; 93E2
        .byte   $AD,$08,$02,$8D,$A7,$03,$6C,$06 ; 93EA
        .byte   $02,$20,$BD,$05,$20,$6C,$03,$30 ; 93F2
        .byte   $0C,$8D,$6C,$02,$A2,$45,$9A,$20 ; 93FA
        .byte   $AC,$03,$4C,$94,$C1,$AA,$20,$71 ; 9402
        .byte   $03,$85,$0E,$85,$08,$20,$71,$03 ; 940A
        .byte   $85,$09,$85,$0F,$8A,$C9,$E0,$D0 ; 9412
        .byte   $07,$A2,$01,$20,$87,$03,$90,$D4 ; 941A
        .byte   $C9,$80,$D0,$03,$4C,$00,$06,$A9 ; 9422
        .byte   $B0,$4C,$A3,$05,$A0,$00,$8C,$89 ; 942A
        .byte   $01,$88,$20,$64,$01,$A5,$FF,$84 ; 9432
        .byte   $FF,$60,$8D,$89,$01,$4C,$62,$01 ; 943A
        .byte   $A9,$90,$2C,$A9,$80,$A2,$04,$86 ; 9442
        .byte   $F9,$48,$A5,$11,$D0,$05,$A9,$B0 ; 944A
        .byte   $20,$96,$03,$68,$85,$11,$78,$20 ; 9452
        .byte   $7D,$D5,$20,$AC,$03,$58,$20,$99 ; 945A
        .byte   $D5,$78,$AD,$01,$18,$29,$DF,$8D ; 9462
        .byte   $01,$18,$18,$60,$A9,$20,$0D,$01 ; 946A
        .byte   $18,$D0,$F4,$A9,$00,$2C,$A9,$FF ; 9472
        .byte   $84,$10,$A8,$29,$0F,$AA,$98,$4A ; 947A
        .byte   $4A,$4A,$4A,$A8,$BD,$EF,$03,$A2 ; 9482
        .byte   $00,$8E,$00,$18,$AE,$00,$18,$D0 ; 948A
        .byte   $FB,$8D,$00,$18,$0A,$29,$0F,$8D ; 9492
        .byte   $00,$18,$B9,$EF,$03,$8D,$00,$18 ; 949A
        .byte   $0A,$29,$0F,$8D,$00,$18,$A4,$10 ; 94A2
        .byte   $A9,$08,$C8,$8D,$00,$18,$60,$0F ; 94AA
        .byte   $07,$0D,$05,$0B,$03,$09,$01,$0E ; 94B2
        .byte   $06,$0C,$04,$0A,$02,$08,$00,$20 ; 94BA
        .byte   $A1,$03,$A6,$43,$86,$C3,$A9,$07 ; 94C2
        .byte   $85,$31,$A9,$FF,$9D,$DF,$07,$CA ; 94CA
        .byte   $D0,$FA,$A9,$7F,$85,$C2,$A5,$43 ; 94D2
        .byte   $20,$B8,$03,$C6,$C2,$D0,$03,$4C ; 94DA
        .byte   $9D,$05,$A2,$FF,$9A,$CA,$F0,$F7 ; 94E2
        .byte   $20,$56,$F5,$50,$FE,$B8,$AD,$01 ; 94EA
        .byte   $1C,$C5,$24,$D0,$F0,$C8,$50,$FE ; 94F2
        .byte   $B8,$AD,$01,$1C,$91,$30,$C8,$C0 ; 94FA
        .byte   $04,$D0,$F3,$A0,$02,$20,$2B,$F8 ; 9502
        .byte   $A6,$54,$E4,$43,$B0,$CD,$BD,$E0 ; 950A
        .byte   $07,$10,$C8,$8A,$9D,$E0,$07,$20 ; 9512
        .byte   $56,$F5,$A0,$40,$50,$FE,$B8,$AD ; 951A
        .byte   $01,$1C,$4A,$99,$41,$07,$50,$FE ; 9522
        .byte   $B8,$AD,$01,$1C,$6A,$99,$00,$07 ; 952A
        .byte   $29,$1F,$99,$3D,$06,$50,$FE,$B8 ; 9532
        .byte   $AD,$01,$1C,$AA,$6A,$4A,$4A,$4A ; 953A
        .byte   $99,$82,$07,$50,$FE,$B8,$AD,$01 ; 9542
        .byte   $1C,$99,$7E,$06,$0A,$8A,$2A,$29 ; 954A
        .byte   $1F,$99,$BF,$06,$50,$FE,$B8,$AD ; 9552
        .byte   $01,$1C,$48,$29,$1F,$99,$BF,$05 ; 955A
        .byte   $88,$10,$B9,$A2,$FF,$9A,$A2,$40 ; 9562
        .byte   $BD,$41,$07,$4A,$7E,$00,$07,$4A ; 956A
        .byte   $9D,$41,$07,$BD,$00,$07,$6A,$4A ; 9572
        .byte   $4A,$4A,$9D,$00,$07,$BD,$7E,$06 ; 957A
        .byte   $4A,$7E,$BF,$01,$4A,$29,$1F,$9D ; 9582
        .byte   $7E,$06,$BD,$BF,$01,$6A,$4A,$4A ; 958A
        .byte   $4A,$48,$CA,$10,$D3,$A5,$54,$20 ; 9592
        .byte   $B8,$03,$AD,$00,$18,$4A,$B0,$FA ; 959A
        .byte   $A9,$00,$8D,$00,$18,$EA,$EA,$A9 ; 95A2
        .byte   $08,$8D,$00,$18,$24,$80,$A9,$00 ; 95AA
        .byte   $8D,$00,$18,$EA,$A9,$08,$8D,$00 ; 95B2
        .byte   $18,$A2,$3F,$A9,$00,$8D,$00,$18 ; 95BA
        .byte   $BC,$83,$07,$B9,$0B,$06,$8D,$00 ; 95C2
        .byte   $18,$0A,$29,$0F,$8D,$00,$18,$BC ; 95CA
        .byte   $3E,$06,$B9,$0B,$06,$8D,$00,$18 ; 95D2
        .byte   $0A,$29,$0F,$8D,$00,$18,$BC,$7F ; 95DA
        .byte   $06,$B9,$0B,$06,$8D,$00,$18,$0A ; 95E2
        .byte   $29,$0F,$8D,$00,$18,$BC,$C0,$06 ; 95EA
        .byte   $B9,$0B,$06,$8D,$00,$18,$0A,$29 ; 95F2
        .byte   $0F,$8D,$00,$18,$BC,$C0,$05,$B9 ; 95FA
        .byte   $0B,$06,$8D,$00,$18,$0A,$29,$0F ; 9602
        .byte   $8D,$00,$18,$BC,$C0,$01,$B9,$0B ; 960A
        .byte   $06,$8D,$00,$18,$0A,$29,$0F,$8D ; 9612
        .byte   $00,$18,$BC,$00,$07,$B9,$0B,$06 ; 961A
        .byte   $8D,$00,$18,$0A,$29,$0F,$8D,$00 ; 9622
        .byte   $18,$BC,$41,$07,$B9,$0B,$06,$8D ; 962A
        .byte   $00,$18,$0A,$29,$0F,$8D,$00,$18 ; 9632
        .byte   $A9,$08,$CA,$30,$06,$8D,$00,$18 ; 963A
        .byte   $4C,$FC,$04,$8D,$00,$18,$AE,$82 ; 9642
        .byte   $07,$BD,$C0,$F8,$AE,$3D,$06,$1D ; 964A
        .byte   $A0,$F8,$20,$B8,$03,$C6,$C3,$F0 ; 9652
        .byte   $03,$4C,$23,$04,$20,$B6,$03,$4C ; 965A
        .byte   $18,$F4,$20,$85,$03,$20,$6C,$03 ; 9662
        .byte   $85,$8C,$20,$6C,$03,$85,$8D,$A2 ; 966A
        .byte   $03,$EE,$07,$02,$A9,$00,$8D,$06 ; 9672
        .byte   $02,$4C,$1A,$03,$A2,$3C,$BD,$C9 ; 967A
        .byte   $05,$9D,$00,$06,$CA,$10,$F7,$60 ; 9682
        .byte   $20,$83,$03,$20,$B3,$03,$A0,$00 ; 968A
        .byte   $B9,$00,$07,$20,$B8,$03,$D0,$F8 ; 9692
        .byte   $4C,$34,$03,$FF,$0E,$0F,$07,$FF ; 969A
        .byte   $0A,$0B,$03,$FF,$FF,$0D,$05,$FF ; 96A2
        .byte   $00,$09,$01,$FF,$06,$0C,$04,$FF ; 96AA
        .byte   $02,$08,$FF,$4C,$56,$04,$A9,$B0 ; 96B2
        .byte   $20,$85,$03,$28,$D0,$F5,$A5,$0E ; 96BA
        .byte   $85,$18,$A5,$0F,$85,$19,$AD,$07 ; 96C2
        .byte   $1C,$A0,$01,$8C,$05,$1C,$8D,$07 ; 96CA
        .byte   $1C,$A5,$18,$A6,$19,$85,$0E,$86 ; 96D2
        .byte   $0F,$20,$83,$03,$A0,$FF,$AD,$00 ; 96DA
        .byte   $07,$D0,$03,$AC,$01,$07,$88,$84 ; 96E2
        .byte   $C0,$98,$20,$B8,$03,$A0,$02,$B9 ; 96EA
        .byte   $00,$07,$20,$B8,$03,$C6,$C0,$D0 ; 96F2
        .byte   $F6,$AE,$01,$07,$AD,$00,$07,$D0 ; 96FA
        .byte   $D4,$20,$B8,$03,$20,$AC,$03,$58 ; 9702
        .byte   $60,$20,$B5,$06,$20,$C0,$05,$A9 ; 970A
        .byte   $00,$8D,$00,$18,$EA,$EA,$A9,$08 ; 9712
        .byte   $8D,$00,$18,$24,$80,$A9,$00,$8D ; 971A
        .byte   $00,$18,$EA,$A9,$08,$8D,$00,$18 ; 9722
        .byte   $A0,$50,$A9,$00,$8D,$00,$18,$BE ; 972A
        .byte   $46,$01,$8E,$00,$18,$BD,$65,$06 ; 9732
        .byte   $8D,$00,$18,$0A,$29,$0F,$8D,$00 ; 973A
        .byte   $18,$BE,$00,$07,$8E,$00,$18,$BD ; 9742
        .byte   $65,$06,$8D,$00,$18,$0A,$29,$0F ; 974A
        .byte   $8D,$00,$18,$BE,$51,$07,$8E,$00 ; 9752
        .byte   $18,$BD,$65,$06,$8D,$00,$18,$0A ; 975A
        .byte   $29,$0F,$8D,$00,$18,$BE,$A2,$07 ; 9762
        .byte   $8E,$00,$18,$BD,$65,$06,$8D,$00 ; 976A
        .byte   $18,$0A,$29,$0F,$8D,$00,$18,$A9 ; 9772
        .byte   $08,$8D,$00,$18,$88,$10,$AB,$AD ; 977A
        .byte   $96,$01,$D0,$1F,$A5,$0F,$18,$69 ; 9782
        .byte   $02,$C5,$15,$90,$06,$29,$01,$49 ; 978A
        .byte   $01,$F0,$16,$85,$0F,$A5,$8C,$D0 ; 9792
        .byte   $02,$C6,$8D,$C6,$8C,$A5,$8C,$05 ; 979A
        .byte   $8D,$D0,$03,$4C,$4B,$EB,$4C,$59 ; 97A2
        .byte   $04,$A2,$02,$AD,$00,$1C,$38,$2A ; 97AA
        .byte   $29,$03,$4D,$00,$1C,$8D,$00,$1C ; 97B2
        .byte   $A0,$0A,$A9,$C7,$38,$E9,$01,$B0 ; 97BA
        .byte   $FC,$88,$D0,$F6,$CA,$D0,$E4,$E6 ; 97C2
        .byte   $0E,$E6,$22,$A5,$0E,$C9,$12,$F0 ; 97CA
        .byte   $D8,$20,$B5,$06,$A9,$00,$F0,$BB ; 97D2
        .byte   $15,$13,$12,$11,$60,$40,$20,$00 ; 97DA
        .byte   $00,$01,$02,$FF,$03,$04,$FF,$FF ; 97E2
        .byte   $FF,$05,$06,$FF,$07,$08,$FF,$FF ; 97EA
        .byte   $09,$0A,$0B,$FF,$0C,$0D,$FF,$FF ; 97F2
        .byte   $FF,$FF,$FF,$FF,$0E,$0F,$FF,$FF ; 97FA
        .byte   $20,$21,$22,$FF,$23,$24,$FF,$FF ; 9802
        .byte   $FF,$25,$26,$FF,$27,$28,$FF,$FF ; 980A
        .byte   $29,$2A,$2B,$E0,$1F,$69,$00,$A8 ; 9812
        .byte   $AD,$00,$1C,$29,$9F,$19,$29,$05 ; 981A
        .byte   $8D,$00,$1C,$B9,$25,$05,$85,$15 ; 9822
        .byte   $60,$2C,$2D,$FF,$2E,$2F,$FF,$FF ; 982A
        .byte   $40,$41,$42,$FF,$43,$44,$FF,$FF ; 9832
        .byte   $FF,$FF,$FF,$FF,$45,$46,$FF,$FF ; 983A
        .byte   $47,$48,$49,$FF,$4A,$4B,$FF,$FF ; 9842
        .byte   $FF,$4C,$4D,$FF,$4E,$4F,$FF,$FF ; 984A
        .byte   $60,$61,$62,$FF,$63,$FF,$FF,$FF ; 9852
        .byte   $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF ; 985A
        .byte   $64,$65,$66,$FF,$67,$68,$FF,$FF ; 9862
        .byte   $FF,$69,$6A,$FF,$6B,$6C,$FF,$FF ; 986A
        .byte   $6D,$6E,$6F,$AD,$0C,$1C,$09,$0E ; 9872
        .byte   $8D,$0C,$1C,$A9,$03,$85,$8F,$20 ; 987A
        .byte   $39,$06,$B0,$51,$A2,$03,$50,$FE ; 9882
        .byte   $B8,$AD,$01,$1C,$A9,$00,$CA,$D0 ; 988A
        .byte   $F5,$A0,$4F,$50,$FE,$B8,$AE,$01 ; 9892
        .byte   $1C,$5D,$E4,$04,$99,$46,$01,$50 ; 989A
        .byte   $FE,$B8,$AE,$01,$1C,$5D,$E4,$04 ; 98A2
        .byte   $99,$00,$07,$50,$FE,$B8,$AE,$01 ; 98AA
        .byte   $1C,$5D,$E4,$04,$99,$51,$07,$50 ; 98B2
        .byte   $FE,$B8,$AE,$01,$1C,$5D,$E4,$04 ; 98BA
        .byte   $99,$A2,$07,$88,$10,$CD,$50,$FE ; 98C2
        .byte   $B8,$AE,$01,$1C,$5D,$E4,$04,$F0 ; 98CA
        .byte   $06,$C6,$8F,$10,$AA,$A9,$6F,$8D ; 98D2
        .byte   $96,$01,$8D,$50,$07,$8D,$A1,$07 ; 98DA
        .byte   $8D,$F2,$07,$AD,$0C,$1C,$29,$FD ; 98E2
        .byte   $8D,$0C,$1C,$60,$A9,$07,$85,$31 ; 98EA
        .byte   $20,$75,$06,$50,$FE,$B8,$AD,$01 ; 98F2
        .byte   $1C,$C5,$24,$D0,$F3,$C8,$50,$FE ; 98FA
        .byte   $B8,$AD,$01,$1C,$91,$30,$C8,$C0 ; 9902
        .byte   $04,$D0,$F3,$A0,$02,$20,$2B,$F8 ; 990A
        .byte   $A6,$54,$E4,$0F,$D0,$DA,$F0,$10 ; 9912
        .byte   $00,$01,$00,$01,$02,$03,$02,$03 ; 991A
        .byte   $00,$01,$00,$01,$02,$03,$02,$03 ; 9922
        .byte   $A2,$64,$AD,$00,$1C,$10,$19,$88 ; 992A
        .byte   $D0,$F8,$CA,$D0,$F5,$38,$60,$04 ; 9932
        .byte   $04,$05,$04,$05,$06,$07,$06,$07 ; 993A
        .byte   $04,$05,$04,$05,$06,$07,$06,$07 ; 9942
        .byte   $AD,$01,$1C,$B8,$A0,$00,$18,$60 ; 994A
        .byte   $09,$08,$09,$0A,$0B,$0A,$0B,$08 ; 9952
        .byte   $08,$09,$08,$09,$0A,$0B,$0A,$0B ; 995A
        .byte   $08,$09,$08,$09,$0A,$0B,$0A,$0B ; 9962
        .byte   $A6,$0E,$A9,$00,$E0,$12,$69,$00 ; 996A
        .byte   $E0,$19,$69,$00,$4C,$60,$05,$FF ; 9972
        .byte   $0C,$0D,$0C,$0D,$0E,$0F,$0E,$0F ; 997A
        .byte   $0C,$0D,$0C,$0D,$0E,$0F,$0E,$0F ; 9982
        .byte   $78,$A9,$D8,$8D,$01,$40,$A5,$4C ; 998A
        .byte   $AE,$8B,$02,$85,$0B,$20,$36,$05 ; 9992
        .byte   $AD,$00,$03,$D0,$03,$AC,$01,$03 ; 999A
        .byte   $84,$10,$88,$98,$20,$72,$05,$A0 ; 99A2
        .byte   $02,$B9,$00,$03,$20,$72,$05,$D0 ; 99AA
        .byte   $F8,$AE,$01,$03,$AD,$00,$03,$D0 ; 99B2
        .byte   $DA,$20,$72,$05,$58,$60,$86,$0C ; 99BA
        .byte   $A2,$00,$A9,$80,$20,$54,$FF,$A0 ; 99C2
        .byte   $FF,$A5,$02,$C9,$02,$60,$20,$13 ; 99CA
        .byte   $06,$20,$C6,$05,$AA,$F0,$E5,$86 ; 99D2
        .byte   $0B,$A2,$00,$20,$36,$05,$B0,$01 ; 99DA
        .byte   $C8,$98,$20,$72,$05,$A0,$00,$84 ; 99E2
        .byte   $10,$B9,$00,$03,$20,$72,$05,$D0 ; 99EA
        .byte   $F8,$A6,$0C,$E8,$E0,$28,$D0,$E3 ; 99F2
        .byte   $F0,$D7,$84,$11,$A8,$29,$0F,$AA ; 99FA
        .byte   $98,$4A,$4A,$4A,$4A,$A8,$BD,$B6 ; 9A02
        .byte   $05,$AA,$A9,$D0,$8D,$01,$40,$A9 ; 9A0A
        .byte   $01,$2C,$01,$40,$D0,$FB,$8E,$01 ; 9A12
        .byte   $40,$8A,$0A,$29,$0F,$48,$48,$8D ; 9A1A
        .byte   $01,$40,$68,$68,$B9,$B6,$05,$8D ; 9A22
        .byte   $01,$40,$0A,$29,$0F,$48,$A4,$11 ; 9A2A
        .byte   $C8,$8D,$01,$40,$68,$A9,$D8,$C6 ; 9A32
        .byte   $10,$EA,$8D,$01,$40,$60,$0F,$07 ; 9A3A
        .byte   $0D,$05,$0B,$03,$09,$01,$0E,$06 ; 9A42
        .byte   $0C,$04,$0A,$02,$08,$00,$A9,$D0 ; 9A4A
        .byte   $8D,$01,$40,$A9,$01,$2C,$01,$40 ; 9A52
        .byte   $D0,$FB,$48,$68,$48,$68,$AD,$01 ; 9A5A
        .byte   $40,$0A,$48,$68,$EA,$EA,$24,$02 ; 9A62
        .byte   $0D,$01,$40,$0A,$0A,$0A,$0A,$85 ; 9A6A
        .byte   $BD,$48,$68,$EA,$EA,$EA,$EA,$EA ; 9A72
        .byte   $AD,$01,$40,$0A,$48,$68,$24,$02 ; 9A7A
        .byte   $EA,$EA,$0D,$01,$40,$29,$0F,$05 ; 9A82
        .byte   $BD,$A2,$D8,$8E,$01,$40,$60,$A0 ; 9A8A
        .byte   $00,$20,$C6,$05,$99,$00,$04,$C8 ; 9A92
        .byte   $D0,$F7,$60,$78,$A0,$D8,$8C,$01 ; 9A9A
        .byte   $40,$88,$EA,$D0,$FC,$60,$20,$13 ; 9AA2
        .byte   $06,$20,$C6,$05,$30,$19,$85,$0D ; 9AAA
        .byte   $A2,$00,$86,$0E,$20,$07,$06,$A9 ; 9AB2
        .byte   $90,$A2,$01,$20,$54,$FF,$A6,$0E ; 9ABA
        .byte   $E8,$E0,$28,$D0,$ED,$F0,$E2,$58 ; 9AC2
        .byte   $60,$20,$13,$06,$A5,$A9,$29,$0F ; 9ACA
        .byte   $AA,$86,$50,$B5,$D1,$0A,$A8,$A9 ; 9AD2
        .byte   $01,$95,$D1,$B9,$0B,$00,$85,$0D ; 9ADA
        .byte   $B9,$0C,$00,$85,$0E,$A9,$80,$85 ; 9AE2
        .byte   $6D,$20,$07,$06,$AD,$00,$04,$F0 ; 9AEA
        .byte   $30,$20,$AD,$06,$AD,$A9,$02,$D0 ; 9AF2
        .byte   $03,$CE,$AA,$02,$CE,$A9,$02,$A4 ; 9AFA
        .byte   $4D,$8C,$00,$04,$8E,$01,$04,$A9 ; 9B02
        .byte   $90,$A2,$01,$20,$54,$FF,$84,$0D ; 9B0A
        .byte   $AE,$01,$04,$86,$0E,$A6,$50,$FE ; 9B12
        .byte   $49,$02,$D0,$CD,$FE,$50,$02,$D0 ; 9B1A
        .byte   $C8,$AD,$01,$04,$85,$BD,$AD,$2B ; 9B22
        .byte   $02,$85,$19,$85,$1B,$A9,$90,$85 ; 9B2A
        .byte   $09,$85,$0A,$58,$60,$A5,$0D,$85 ; 9B32
        .byte   $4D,$A9,$03,$85,$40,$A2,$0A,$A5 ; 9B3A
        .byte   $4D,$C9,$29,$90,$03,$E9,$28,$E8 ; 9B42
        .byte   $0A,$85,$31,$0A,$65,$31,$69,$0A ; 9B4A
        .byte   $85,$31,$86,$32,$A0,$00,$B1,$31 ; 9B52
        .byte   $D0,$32,$A5,$4D,$AE,$2B,$02,$CD ; 9B5A
        .byte   $2B,$02,$F0,$16,$90,$19,$E6,$4D ; 9B62
        .byte   $A5,$4D,$CD,$2C,$02,$90,$CE,$CA ; 9B6A
        .byte   $86,$4D,$E4,$90,$90,$11,$C6,$40 ; 9B72
        .byte   $D0,$C3,$A9,$72,$20,$3F,$FF,$C6 ; 9B7A
        .byte   $4D,$A5,$4D,$C5,$90,$B0,$B6,$E8 ; 9B82
        .byte   $86,$4D,$D0,$EA,$C8,$B1,$31,$D0 ; 9B8A
        .byte   $0A,$C8,$C0,$06,$90,$F7,$A9,$71 ; 9B92
        .byte   $20,$3F,$FF,$48,$88,$98,$0A,$0A ; 9B9A
        .byte   $0A,$AA,$A9,$01,$85,$4E,$68,$4A ; 9BA2
L9BAA:  .byte   $B0,$05,$06,$4E,$E8,$D0,$F8,$C8 ; 9BAA
        .byte   $B1,$31,$45,$4E,$91,$31,$86,$4E ; 9BB2
        .byte   $A0,$00,$B1,$31,$38,$E9,$01,$91 ; 9BBA
        .byte   $31,$60,$20,$8D,$04,$E6,$08,$A5 ; 9BC2
        .byte   $08,$C5,$06,$B0,$03,$4C,$78,$F9 ; 9BCA
        .byte   $4C,$18,$F4,$86,$08,$A9,$24,$85 ; 9BD2
        .byte   $06,$B9,$00,$02,$85,$12,$85,$16 ; 9BDA
        .byte   $B9,$01,$02,$85,$13,$85,$17,$78 ; 9BE2
        .byte   $A5,$22,$D0,$04,$A9,$C0,$85,$02 ; 9BEA
        .byte   $A9,$E0,$85,$01,$58,$A5,$01,$30 ; 9BF2
        .byte   $FC,$60,$A9,$20,$8D,$08,$02,$20 ; 9BFA
        .byte   $E5,$C1,$D0,$03,$4C,$F3,$C1,$8C ; 9C02
        .byte   $7A,$02,$A9,$A0,$20,$68,$C2,$20 ; 9C0A
        .byte   $00,$C1,$AC,$7B,$02,$CC,$74,$02 ; 9C12
        .byte   $D0,$03,$4C,$46,$EE,$A2,$00,$86 ; 9C1A
        .byte   $07,$E8,$20,$11,$04,$20,$42,$D0 ; 9C22
        .byte   $4C,$56,$EE,$A2,$64,$BD,$74,$F5 ; 9C2A
        .byte   $9D,$FF,$02,$CA,$D0,$F7,$A9,$20 ; 9C32
        .byte   $8D,$4B,$05,$A9,$60,$8D,$64,$03 ; 9C3A
        .byte   $20,$6C,$03,$AA,$20,$8B,$05,$A0 ; 9C42
        .byte   $09,$20,$11,$04,$4C,$94,$C1,$A9 ; 9C4A
        .byte   $07,$85,$31,$A0,$00,$98,$91,$30 ; 9C52
        .byte   $C8,$D0,$FB,$88,$8C,$01,$07,$84 ; 9C5A
        .byte   $3A,$20,$8F,$F7,$A9,$CE,$8D,$0C ; 9C62
        .byte   $1C,$A9,$FF,$8D,$03,$1C,$8D,$01 ; 9C6A
        .byte   $1C,$A9,$00,$85,$C2,$85,$C0,$A5 ; 9C72
        .byte   $22,$85,$18,$A5,$C2,$85,$19,$45 ; 9C7A
        .byte   $16,$45,$17,$45,$18,$85,$1A,$20 ; 9C82
        .byte   $34,$F9,$A2,$00,$A4,$C0,$B5,$24 ; 9C8A
        .byte   $99,$00,$06,$C8,$E8,$E0,$08,$D0 ; 9C92
        .byte   $F5,$84,$C0,$E6,$C2,$A5,$C2,$C5 ; 9C9A
        .byte   $43,$D0,$D8,$A9,$00,$85,$C0,$A9 ; 9CA2
        .byte   $FF,$8D,$01,$1C,$A2,$05,$50,$FE ; 9CAA
        .byte   $B8,$CA,$D0,$FA,$A2,$08,$A4,$C0 ; 9CB2
        .byte   $50,$FE,$B8,$B9,$00,$06,$8D,$01 ; 9CBA
        .byte   $1C,$C8,$CA,$D0,$F3,$84,$C0,$A2 ; 9CC2
        .byte   $0B,$50,$FE,$B8,$A9,$55,$8D,$01 ; 9CCA
        .byte   $1C,$CA,$D0,$F5,$A2,$05,$50,$FE ; 9CD2
        .byte   $B8,$A9,$FF,$8D,$01,$1C,$CA,$D0 ; 9CDA
        .byte   $F5,$A0,$BB,$50,$FE,$B8,$B9,$00 ; 9CE2
        .byte   $01,$8D,$01,$1C,$C8,$D0,$F4,$50 ; 9CEA
        .byte   $FE,$B8,$B1,$30,$8D,$01,$1C,$C8 ; 9CF2
        .byte   $D0,$F5,$A2,$08,$50,$FE,$B8,$A9 ; 9CFA
        .byte   $55,$8D,$01,$1C,$CA,$D0,$F5,$50 ; 9D02
        .byte   $FE,$C6,$C2,$D0,$9A,$4C,$00,$FE ; 9D0A
        .byte   $A5,$08,$C5,$07,$D0,$44,$A5,$43 ; 9D12
        .byte   $85,$C0,$20,$6C,$03,$85,$0A,$A9 ; 9D1A
        .byte   $07,$20,$7A,$03,$20,$E9,$F5,$85 ; 9D22
        .byte   $3A,$20,$8F,$F7,$A5,$0A,$0A,$0A ; 9D2A
        .byte   $0A,$AA,$20,$56,$F5,$A0,$08,$50 ; 9D32
        .byte   $FE,$B8,$AD,$01,$1C,$DD,$00,$06 ; 9D3A
        .byte   $D0,$EA,$E8,$88,$D0,$F1,$20,$17 ; 9D42
        .byte   $03,$C6,$C0,$D0,$CD,$20,$6C,$03 ; 9D4A
        .byte   $F0,$04,$10,$04,$A9,$24,$85,$06 ; 9D52
        .byte   $85,$07,$60,$01,$08,$3A,$08,$0A ; 9D5A
        .byte   $00,$9C,$3A,$9E,$32,$31,$30,$38 ; 9D62
        .byte   $3A,$9F,$32,$2C,$38,$2C,$32,$2C ; 9D6A
        .byte   $22,$23,$30,$22,$3A,$9F,$31,$2C ; 9D72
        .byte   $38,$2C,$31,$35,$2C,$22,$42,$2D ; 9D7A
        .byte   $45,$20,$32,$20,$30,$20,$31,$38 ; 9D82
        .byte   $20,$36,$20,$22,$3A,$A0,$32,$3A ; 9D8A
        .byte   $9E,$32,$31,$31,$31,$00,$00,$00 ; 9D92
        .byte   $4C,$7D,$08,$A9,$16,$A2,$00,$A0 ; 9D9A
        .byte   $10,$20,$BD,$FF,$A9,$0F,$85,$B9 ; 9DA2
        .byte   $20,$D5,$F3,$20,$D5,$81,$A0,$00 ; 9DAA
        .byte   $84,$1F,$C8,$84,$AE,$A9,$08,$85 ; 9DB2
        .byte   $AF,$48,$A9,$0C,$48,$A0,$1F     ; 9DBA
L9DC1:  .byte   $20,$88,$81                     ; 9DC1
; ----------------------------------------------------------------------------
        sta     $20,y                           ; 9DC4
        dey                                     ; 9DC7
        bpl     L9DC1                           ; 9DC8
        and     #$0F                            ; 9DCA
        cmp     #$02                            ; 9DCC
        beq     L9DD8                           ; 9DCE
        lda     #$0B                            ; 9DD0
        sta     $D011                           ; 9DD2
        jmp     L0334                           ; 9DD5

; ----------------------------------------------------------------------------
L9DD8:  jmp     L8124                           ; 9DD8

; ----------------------------------------------------------------------------
        ldy     #$00                            ; 9DDB
L9DDD:  lda     $09FB,y                         ; 9DDD
        sta     L8124,y                         ; 9DE0
        lda     $0AF9,y                         ; 9DE3
        sta     L8300,y                         ; 9DE6
        lda     $08C6,y                         ; 9DE9
        sta     $1000,y                         ; 9DEC
        iny                                     ; 9DEF
        bne     L9DDD                           ; 9DF0
        sty     $0205                           ; 9DF2
        jsr     L81F4                           ; 9DF5
        jsr     L08CC                           ; 9DF8
L9DFB:  jsr     LA560                           ; 9DFB
        lda     $0205                           ; 9DFE
        cmp     #$22                            ; 9E01
        bne     L9DFB                           ; 9E03
        ldy     #$00                            ; 9E05
        sty     $93                             ; 9E07
        sty     $1F                             ; 9E09
L9E0B:  cpy     #$10                            ; 9E0B
        beq     L9E23                           ; 9E0D
        lda     $0206,y                         ; 9E0F
        cmp     #$22                            ; 9E12
        bne     L9E17                           ; 9E14
        tax                                     ; 9E16
L9E17:  cpx     #$22                            ; 9E17
        bne     L9E1D                           ; 9E19
        lda     #$A0                            ; 9E1B
L9E1D:  sta     $1006,y                         ; 9E1D
        iny                                     ; 9E20
        bne     L9E0B                           ; 9E21
L9E23:  rts                                     ; 9E23

; ----------------------------------------------------------------------------
        eor     $452D                           ; 9E24
        ora     ($03,x)                         ; 9E27
        .byte   $3A                             ; 9E29
L9E2A:  lda     #$24                            ; 9E2A
        sta     $22                             ; 9E2C
        lda     #$01                            ; 9E2E
        ldx     #$22                            ; 9E30
        ldy     #$00                            ; 9E32
        sty     $C6                             ; 9E34
        jsr     LFFBD                           ; 9E36
        ldy     #$60                            ; 9E39
        ldx     $BA                             ; 9E3B
        cpx     #$08                            ; 9E3D
        bcs     L9E43                           ; 9E3F
        ldx     #$08                            ; 9E41
L9E43:  jsr     LFFBA                           ; 9E43
        jsr     LF3D5                           ; 9E46
        lda     $BA                             ; 9E49
        jsr     LFFB4                           ; 9E4B
        lda     $B9                             ; 9E4E
        jsr     LFF96                           ; 9E50
        ldx     #$03                            ; 9E53
L9E55:  jsr     LFFA5                           ; 9E55
        sta     $C3                             ; 9E58
        jsr     LFFA5                           ; 9E5A
        sta     $C4                             ; 9E5D
        ldy     $90                             ; 9E5F
        bne     L9E93                           ; 9E61
        dex                                     ; 9E63
        bne     L9E55                           ; 9E64
        ldx     $C3                             ; 9E66
        tay                                     ; 9E68
        jsr     LBDCD                           ; 9E69
        lda     #$20                            ; 9E6C
L9E6E:  jsr     LE716                           ; 9E6E
        ldx     $90                             ; 9E71
        bne     L9E93                           ; 9E73
        jsr     LFFA5                           ; 9E75
        bne     L9E6E                           ; 9E78
        lda     #$0D                            ; 9E7A
        jsr     LE716                           ; 9E7C
        jsr     LFFE4                           ; 9E7F
        beq     L9E8D                           ; 9E82
        cmp     #$03                            ; 9E84
        beq     L9E93                           ; 9E86
L9E88:  jsr     LFFE4                           ; 9E88
        beq     L9E88                           ; 9E8B
L9E8D:  ldx     #$02                            ; 9E8D
        cmp     #$03                            ; 9E8F
        bne     L9E55                           ; 9E91
L9E93:  jmp     LF642                           ; 9E93

; ----------------------------------------------------------------------------
ar_bootdesc:
        .byte   $2F,$8A,$50,$01,$50,$01,$02,$8A ; 9E96
        .byte   $99,$00,$05,$00,$05,$09,$50,$9A ; 9E9E
        .byte   $C6,$05,$41,$06,$0C,$94,$92,$00 ; 9EA6
        .byte   $03,$00,$03,$05,$50,$9A,$C6,$05 ; 9EAE
        .byte   $1E,$06,$0C,$8A,$99,$00,$05,$46 ; 9EB6
        .byte   $05,$09                         ; 9EBE
ar_stagedesc:
        .byte   $C1,$94,$02,$31,$03,$41,$8E,$02 ; 9EC0
        .byte   $4F,$04,$C4,$9B,$02,$38,$04,$15 ; 9EC8
        .byte   $91,$02,$00,$04,$C4,$9B,$02,$69 ; 9ED0
        .byte   $04,$15,$91,$02,$5A,$05,$B5,$96 ; 9ED8
        .byte   $01,$13,$04,$00,$00             ; 9EE0
; ----------------------------------------------------------------------------
        brk                                     ; 9EE5
        brk                                     ; 9EE6
        brk                                     ; 9EE7
        brk                                     ; 9EE8
        brk                                     ; 9EE9
        brk                                     ; 9EEA
        brk                                     ; 9EEB
        brk                                     ; 9EEC
        brk                                     ; 9EED
        brk                                     ; 9EEE
        brk                                     ; 9EEF
        brk                                     ; 9EF0
        brk                                     ; 9EF1
        brk                                     ; 9EF2
        brk                                     ; 9EF3
        brk                                     ; 9EF4
        brk                                     ; 9EF5
        brk                                     ; 9EF6
        brk                                     ; 9EF7
        brk                                     ; 9EF8
        brk                                     ; 9EF9
        brk                                     ; 9EFA
        brk                                     ; 9EFB
        brk                                     ; 9EFC
        brk                                     ; 9EFD
        brk                                     ; 9EFE
        brk                                     ; 9EFF
        brk                                     ; 9F00
        brk                                     ; 9F01
        brk                                     ; 9F02
        brk                                     ; 9F03
        brk                                     ; 9F04
        brk                                     ; 9F05
        brk                                     ; 9F06
        brk                                     ; 9F07
        brk                                     ; 9F08
        brk                                     ; 9F09
        brk                                     ; 9F0A
        brk                                     ; 9F0B
        brk                                     ; 9F0C
        brk                                     ; 9F0D
        brk                                     ; 9F0E
        brk                                     ; 9F0F
        brk                                     ; 9F10
        brk                                     ; 9F11
        brk                                     ; 9F12
        brk                                     ; 9F13
        brk                                     ; 9F14
        brk                                     ; 9F15
        brk                                     ; 9F16
        brk                                     ; 9F17
        brk                                     ; 9F18
        brk                                     ; 9F19
        brk                                     ; 9F1A
        brk                                     ; 9F1B
        brk                                     ; 9F1C
        brk                                     ; 9F1D
        brk                                     ; 9F1E
        brk                                     ; 9F1F
        brk                                     ; 9F20
        brk                                     ; 9F21
        brk                                     ; 9F22
        brk                                     ; 9F23
        brk                                     ; 9F24
        brk                                     ; 9F25
        brk                                     ; 9F26
        brk                                     ; 9F27
        brk                                     ; 9F28
        brk                                     ; 9F29
        brk                                     ; 9F2A
        brk                                     ; 9F2B
        brk                                     ; 9F2C
        brk                                     ; 9F2D
        brk                                     ; 9F2E
        brk                                     ; 9F2F
        brk                                     ; 9F30
        brk                                     ; 9F31
        brk                                     ; 9F32
        brk                                     ; 9F33
        brk                                     ; 9F34
        brk                                     ; 9F35
        brk                                     ; 9F36
        brk                                     ; 9F37
        brk                                     ; 9F38
        brk                                     ; 9F39
        brk                                     ; 9F3A
        brk                                     ; 9F3B
        brk                                     ; 9F3C
        brk                                     ; 9F3D
        brk                                     ; 9F3E
        brk                                     ; 9F3F
        brk                                     ; 9F40
        brk                                     ; 9F41
        brk                                     ; 9F42
        brk                                     ; 9F43
        brk                                     ; 9F44
        brk                                     ; 9F45
        brk                                     ; 9F46
        brk                                     ; 9F47
        brk                                     ; 9F48
        brk                                     ; 9F49
        brk                                     ; 9F4A
        brk                                     ; 9F4B
        brk                                     ; 9F4C
        brk                                     ; 9F4D
        brk                                     ; 9F4E
        brk                                     ; 9F4F
        brk                                     ; 9F50
        brk                                     ; 9F51
        brk                                     ; 9F52
        brk                                     ; 9F53
        brk                                     ; 9F54
        brk                                     ; 9F55
        brk                                     ; 9F56
        brk                                     ; 9F57
        brk                                     ; 9F58
        brk                                     ; 9F59
        brk                                     ; 9F5A
        brk                                     ; 9F5B
        brk                                     ; 9F5C
        brk                                     ; 9F5D
        brk                                     ; 9F5E
        brk                                     ; 9F5F
        brk                                     ; 9F60
        brk                                     ; 9F61
        brk                                     ; 9F62
        brk                                     ; 9F63
        brk                                     ; 9F64
        brk                                     ; 9F65
        brk                                     ; 9F66
        brk                                     ; 9F67
        brk                                     ; 9F68
        brk                                     ; 9F69
        brk                                     ; 9F6A
        brk                                     ; 9F6B
        brk                                     ; 9F6C
        brk                                     ; 9F6D
        brk                                     ; 9F6E
        brk                                     ; 9F6F
        brk                                     ; 9F70
        brk                                     ; 9F71
        brk                                     ; 9F72
        brk                                     ; 9F73
        brk                                     ; 9F74
        brk                                     ; 9F75
        brk                                     ; 9F76
        brk                                     ; 9F77
        brk                                     ; 9F78
        brk                                     ; 9F79
        brk                                     ; 9F7A
        brk                                     ; 9F7B
        brk                                     ; 9F7C
        brk                                     ; 9F7D
        brk                                     ; 9F7E
        brk                                     ; 9F7F
        dec     $01                             ; 9F80
        lda     ($BB),y                         ; 9F82
        inc     $01                             ; 9F84
        rts                                     ; 9F86

; ----------------------------------------------------------------------------
        jsr     LDF8D                           ; 9F87
        inc     $01                             ; 9F8A
        rts                                     ; 9F8C

; ----------------------------------------------------------------------------
        dec     $01                             ; 9F8D
        jsr     LF3D5                           ; 9F8F
        rts                                     ; 9F92

; ----------------------------------------------------------------------------
        brk                                     ; 9F93
        brk                                     ; 9F94
        brk                                     ; 9F95
        brk                                     ; 9F96
        brk                                     ; 9F97
        brk                                     ; 9F98
        brk                                     ; 9F99
        brk                                     ; 9F9A
        brk                                     ; 9F9B
        brk                                     ; 9F9C
        brk                                     ; 9F9D
        brk                                     ; 9F9E
        brk                                     ; 9F9F
        brk                                     ; 9FA0
        brk                                     ; 9FA1
L9FA2:  jsr     L9FBF                           ; 9FA2
        dec     $01                             ; 9FA5
        jsr     LF68F                           ; 9FA7
        inc     $01                             ; 9FAA
        rts                                     ; 9FAC

; ----------------------------------------------------------------------------
        nop                                     ; 9FAD
L9FAE:  jsr     L9FBF                           ; 9FAE
        dec     $01                             ; 9FB1
        jsr     LF5AF                           ; 9FB3
        inc     $01                             ; 9FB6
        rts                                     ; 9FB8

; ----------------------------------------------------------------------------
        nop                                     ; 9FB9
        bit     L8080                           ; 9FBA
        pla                                     ; 9FBD
        rts                                     ; 9FBE

; ----------------------------------------------------------------------------
L9FBF:  pha                                     ; 9FBF
        lda     #$10                            ; 9FC0
        sei                                     ; 9FC2
        pha                                     ; 9FC3
        lda     #$20                            ; 9FC4
        sta     $DE00                           ; 9FC6
        bit     L8080                           ; 9FC9
        bit     L8080                           ; 9FCC
        pha                                     ; 9FCF
        lda     $DFF2                           ; 9FD0
        sta     $DE00                           ; 9FD3
        pla                                     ; 9FD6
        sta     $DFF7                           ; 9FD7
        sta     $DE00                           ; 9FDA
        rts                                     ; 9FDD

; ----------------------------------------------------------------------------
L9FDE:  jsr     LDFCF                           ; 9FDE
        pla                                     ; 9FE1
        rti                                     ; 9FE2

; ----------------------------------------------------------------------------
        nop                                     ; 9FE3
        sta     $9E                             ; 9FE4
        pla                                     ; 9FE6
        jsr     LDFCF                           ; 9FE7
        lda     $9E                             ; 9FEA
        rts                                     ; 9FEC

; ----------------------------------------------------------------------------
        bpl     L9FEF                           ; 9FED
L9FEF:  php                                     ; 9FEF
        .byte   $10,$18,$20,$12,$EA,$EA,$EA,$EA ; 9FF0
        .byte   $4C,$4F,$41,$44,$45,$52,$00,$00 ; 9FF8
