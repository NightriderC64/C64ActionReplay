; da65 V2.18 - N/A
; Created:    2026-04-04 19:08:58
; Input file: /tmp/ar6_bank2.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0000           := $0000
L0100           := $0100
L0115           := $0115
L013D           := $013D
L013F           := $013F
L0140           := $0140
L014E           := $014E
L0162           := $0162
L0164           := $0164
L0165           := $0165
L0173           := $0173
L018F           := $018F
L0200           := $0200
L0201           := $0201
L0206           := $0206
L0291           := $0291
L0300           := $0300
L0314           := $0314
L0317           := $0317
L031A           := $031A
L0334           := $0334
L036C           := $036C
L0371           := $0371
L037A           := $037A
L0380           := $0380
L0383           := $0383
L0385           := $0385
L0387           := $0387
L0396           := $0396
L03A1           := $03A1
L03AC           := $03AC
L03B3           := $03B3
L03B6           := $03B6
L03B8           := $03B8
L0403           := $0403
L0411           := $0411
L041D           := $041D
L0456           := $0456
L0459           := $0459
L0471           := $0471
L0478           := $0478
L048D           := $048D
L04F2           := $04F2
L0506           := $0506
L051E           := $051E
L0536           := $0536
L0547           := $0547
L0548           := $0548
L0550           := $0550
L0554           := $0554
L0560           := $0560
L058B           := $058B
L059B           := $059B
L05A7           := $05A7
L05AD           := $05AD
L05BC           := $05BC
L05C0           := $05C0
L05DC           := $05DC
L05E8           := $05E8
L0600           := $0600
L060D           := $060D
L0639           := $0639
L0660           := $0660
L0684           := $0684
L06C4           := $06C4
L089E           := $089E
L08ED           := $08ED
L2030           := $2030
L2036           := $2036
L2221           := $2221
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
LA7AE           := $A7AE
LA871           := $A871
LAB1E           := $AB1E
LBDCD           := $BDCD
LC100           := $C100
LC194           := $C194
LC1C8           := $C1C8
LC1E5           := $C1E5
LC1EE           := $C1EE
LC1F3           := $C1F3
LC268           := $C268
LC320           := $C320
LC398           := $C398
LC3CA           := $C3CA
LC48B           := $C48B
LC49D           := $C49D
LC835           := $C835
LC872           := $C872
LC8B6           := $C8B6
LD042           := $D042
LD048           := $D048
LD227           := $D227
LD57D           := $D57D
LD599           := $D599
LDBA5           := $DBA5
LDE41           := $DE41
LDF80           := $DF80
LDF87           := $DF87
LDF8D           := $DF8D
LDF93           := $DF93
LDFA5           := $DFA5
LDFB1           := $DFB1
LDFDE           := $DFDE
LDFE3           := $DFE3
LE3BF           := $E3BF
LE518           := $E518
LE60A           := $E60A
LE716           := $E716
LEA87           := $EA87
LEB4B           := $EB4B
LEE46           := $EE46
LEE56           := $EE56
LEEF4           := $EEF4
LEF62           := $EF62
LEF90           := $EF90
LEFD2           := $EFD2
LF121           := $F121
LF142           := $F142
LF24B           := $F24B
LF3D5           := $F3D5
LF418           := $F418
LF556           := $F556
LF5AF           := $F5AF
LF5D2           := $F5D2
LF5E9           := $F5E9
LF642           := $F642
LF68F           := $F68F
LF6BC           := $F6BC
LF6ED           := $F6ED
LF707           := $F707
LF78F           := $F78F
LF934           := $F934
LFB8E           := $FB8E
LFCEF           := $FCEF
LFDA3           := $FDA3
LFE00           := $FE00
LFE72           := $FE72
LFF3F           := $FF3F
LFF4D           := $FF4D
LFF54           := $FF54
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
LFFE4           := $FFE4
LFFFF           := $FFFF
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
        jmp     L8809                           ; 8043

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
L805D:  lda     L0000,y                         ; 805D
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
L80A9:  pha                                     ; 80A9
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
        jmp     L8C62                           ; 8103

; ----------------------------------------------------------------------------
        jmp     L864D                           ; 8106

; ----------------------------------------------------------------------------
        jmp     L8C6A                           ; 8109

; ----------------------------------------------------------------------------
        jmp     L82DE                           ; 810C

; ----------------------------------------------------------------------------
        jmp     L8C0C                           ; 810F

; ----------------------------------------------------------------------------
L8112:  jmp     L8049                           ; 8112

; ----------------------------------------------------------------------------
        jmp     L932A                           ; 8115

; ----------------------------------------------------------------------------
L8118:  jsr     L9E24                           ; 8118
L811B:  jmp     L82AD                           ; 811B

; ----------------------------------------------------------------------------
        jmp     L8218                           ; 811E

; ----------------------------------------------------------------------------
        jmp     L8DC6                           ; 8121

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
        jsr     L8C31                           ; 821F
        bcs     L823A                           ; 8222
        lda     $B8                             ; 8224
        jsr     L82A0                           ; 8226
        sta     $AE                             ; 8229
        lda     $90                             ; 822B
        lsr     a                               ; 822D
        lsr     a                               ; 822E
        bcs     L823A                           ; 822F
        jsr     LFFA5                           ; 8231
        sta     $AF                             ; 8234
        stx     $B9                             ; 8236
        ldx     $AE                             ; 8238
L823A:  rts                                     ; 823A

; ----------------------------------------------------------------------------
L823B:  ldy     #$FF                            ; 823B
L823D:  bit     $DD00                           ; 823D
        bvc     L823D                           ; 8240
        bvs     L824E                           ; 8242
L8244:  ldy     #$00                            ; 8244
L8246:  bit     $DD00                           ; 8246
        bvc     L8246                           ; 8249
L824B:  lda     ($22),y                         ; 824B
        nop                                     ; 824D
L824E:  pha                                     ; 824E
        lsr     a                               ; 824F
        lsr     a                               ; 8250
        lsr     a                               ; 8251
        lsr     a                               ; 8252
        tax                                     ; 8253
        sec                                     ; 8254
L8255:  lda     $D012                           ; 8255
        sbc     $AA                             ; 8258
        bcc     L8260                           ; 825A
        and     #$07                            ; 825C
        beq     L8255                           ; 825E
L8260:  lda     $A8                             ; 8260
        sta     $DD00                           ; 8262
        lda     L828E,x                         ; 8265
        sta     $DD00                           ; 8268
        lsr     a                               ; 826B
        lsr     a                               ; 826C
        and     #$F7                            ; 826D
        sta     $DD00                           ; 826F
        pla                                     ; 8272
        and     #$0F                            ; 8273
        tax                                     ; 8275
        lda     L828E,x                         ; 8276
        sta     $DD00                           ; 8279
        lsr     a                               ; 827C
        lsr     a                               ; 827D
        and     #$F7                            ; 827E
        sta     $DD00                           ; 8280
        lda     $A9                             ; 8283
        nop                                     ; 8285
        nop                                     ; 8286
        iny                                     ; 8287
        sta     $DD00                           ; 8288
        bne     L824B                           ; 828B
        rts                                     ; 828D

; ----------------------------------------------------------------------------
L828E:  .byte   $07                             ; 828E
        .byte   $87                             ; 828F
        .byte   $27                             ; 8290
        .byte   $A7                             ; 8291
        .byte   $47                             ; 8292
        .byte   $C7                             ; 8293
        .byte   $67                             ; 8294
        .byte   $E7                             ; 8295
        .byte   $17                             ; 8296
        .byte   $97                             ; 8297
        .byte   $37                             ; 8298
        .byte   $B7                             ; 8299
        .byte   $57                             ; 829A
        .byte   $D7                             ; 829B
        .byte   $77                             ; 829C
        .byte   $F7                             ; 829D
L829E:  lda     #$6F                            ; 829E
L82A0:  pha                                     ; 82A0
        lda     $BA                             ; 82A1
        jsr     LFFB4                           ; 82A3
        pla                                     ; 82A6
        jsr     LFF96                           ; 82A7
        jmp     LFFA5                           ; 82AA

; ----------------------------------------------------------------------------
L82AD:  jsr     L80C9                           ; 82AD
        bcs     L82DE                           ; 82B0
        jsr     L829E                           ; 82B2
        jsr     LE716                           ; 82B5
        asl     a                               ; 82B8
        asl     a                               ; 82B9
        asl     a                               ; 82BA
        asl     a                               ; 82BB
        ldx     $AB                             ; 82BC
        sta     $AB                             ; 82BE
        jsr     LFFA5                           ; 82C0
        pha                                     ; 82C3
        jsr     LE716                           ; 82C4
L82C7:  jsr     LFFA5                           ; 82C7
        jsr     LE716                           ; 82CA
        cmp     #$0D                            ; 82CD
        bne     L82C7                           ; 82CF
        jsr     LFFAB                           ; 82D1
        pla                                     ; 82D4
        and     #$0F                            ; 82D5
        ora     $AB                             ; 82D7
        stx     $AB                             ; 82D9
        cmp     #$02                            ; 82DB
        rts                                     ; 82DD

; ----------------------------------------------------------------------------
L82DE:  lda     #$E8                            ; 82DE
        ldy     #$82                            ; 82E0
        jsr     LAB1E                           ; 82E2
        jmp     LF707                           ; 82E5

; ----------------------------------------------------------------------------
        .byte   $44                             ; 82E8
        eor     $56                             ; 82E9
        eor     #$43                            ; 82EB
        eor     $20                             ; 82ED
        lsr     $544F                           ; 82EF
        jsr     L5250                           ; 82F2
        eor     $53                             ; 82F5
        eor     $4E                             ; 82F7
        .byte   $54                             ; 82F9
        ora     a:L0000                         ; 82FA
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
        jsr     L823B                           ; 84B4
        lda     $21                             ; 84B7
        jsr     L823B                           ; 84B9
        lda     $0C                             ; 84BC
        jmp     L823B                           ; 84BE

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
        jmp     L8802                           ; 8511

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
        lda     L0201                           ; 8551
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
        jsr     L8F9E                           ; 8656
        bne     L866F                           ; 8659
        jsr     L8077                           ; 865B
        eor     ($80),y                         ; 865E
        jsr     L866F                           ; 8660
        pha                                     ; 8663
        php                                     ; 8664
        jsr     L8077                           ; 8665
        .byte   $54                             ; 8668
        .byte   $80                             ; 8669
        plp                                     ; 866A
        pla                                     ; 866B
        jmp     L8683                           ; 866C

; ----------------------------------------------------------------------------
L866F:  jsr     L8079                           ; 866F
        .byte   $80                             ; 8672
        .byte   $87                             ; 8673
        lda     $90                             ; 8674
        cmp     #$FF                            ; 8676
        beq     L8688                           ; 8678
        asl     a                               ; 867A
        php                                     ; 867B
        lsr     a                               ; 867C
        plp                                     ; 867D
        bcs     L8683                           ; 867E
        jsr     L8112                           ; 8680
L8683:  ldx     $AE                             ; 8683
        ldy     $AF                             ; 8685
        rts                                     ; 8687

; ----------------------------------------------------------------------------
L8688:  ldx     #$80                            ; 8688
L868A:  dey                                     ; 868A
        bne     L868A                           ; 868B
        dex                                     ; 868D
        bne     L868A                           ; 868E
        rts                                     ; 8690

; ----------------------------------------------------------------------------
L8691:  sei                                     ; 8691
        lda     #$01                            ; 8692
        ldy     #$95                            ; 8694
        ldx     #$02                            ; 8696
        jsr     L8077                           ; 8698
        ora     $80,x                           ; 869B
        jsr     L8773                           ; 869D
L86A0:  lda     $02,y                           ; 86A0
        jsr     L9FAE                           ; 86A3
        dey                                     ; 86A6
        bpl     L86A0                           ; 86A7
        lda     $DC0E                           ; 86A9
        sta     $02                             ; 86AC
        lda     $DC0F                           ; 86AE
        sta     $03                             ; 86B1
        lda     $D015                           ; 86B3
        sta     $04                             ; 86B6
        lda     $D01A                           ; 86B8
        sta     $05                             ; 86BB
        lda     $0318                           ; 86BD
        sta     $06                             ; 86C0
        lda     $0319                           ; 86C2
        sta     $07                             ; 86C5
        lda     $DD00                           ; 86C7
        and     #$07                            ; 86CA
        sta     $1D                             ; 86CC
        lda     $DD02                           ; 86CE
        sta     $1B                             ; 86D1
        lda     #$3F                            ; 86D3
        sta     $DD02                           ; 86D5
        lda     #$2D                            ; 86D8
        sta     $0318                           ; 86DA
        lda     #$80                            ; 86DD
        sta     $0319                           ; 86DF
        lda     #$00                            ; 86E2
        sta     $DC0E                           ; 86E4
        sta     $DC0F                           ; 86E7
        sta     $DD0E                           ; 86EA
        sta     $DD0F                           ; 86ED
        sta     $D015                           ; 86F0
        sta     $D01A                           ; 86F3
        sta     $02A1                           ; 86F6
        sta     $A3                             ; 86F9
        sta     $94                             ; 86FB
        lda     $D019                           ; 86FD
        sta     $D019                           ; 8700
        sta     $90                             ; 8703
        lda     $DC0D                           ; 8705
        lda     $D011                           ; 8708
        and     #$7F                            ; 870B
        sta     $08                             ; 870D
        lda     $0288                           ; 870F
        sta     $0A                             ; 8712
        lda     $0286                           ; 8714
        sta     $09                             ; 8717
        tsx                                     ; 8719
        inx                                     ; 871A
        inx                                     ; 871B
        stx     $0B                             ; 871C
        ldx     #$FF                            ; 871E
        rts                                     ; 8720

; ----------------------------------------------------------------------------
L8721:  sei                                     ; 8721
        lda     $1B                             ; 8722
        sta     $DD02                           ; 8724
        lda     $1D                             ; 8727
        and     #$03                            ; 8729
        sta     $DD00                           ; 872B
        lda     $02                             ; 872E
        sta     $DC0E                           ; 8730
        lda     $03                             ; 8733
        sta     $DC0F                           ; 8735
        lda     $04                             ; 8738
        sta     $D015                           ; 873A
        lda     $05                             ; 873D
        sta     $D01A                           ; 873F
        lda     $06                             ; 8742
        sta     $0318                           ; 8744
        lda     $07                             ; 8747
        sta     $0319                           ; 8749
        lda     $08                             ; 874C
        sta     $D011                           ; 874E
        ldx     $0B                             ; 8751
        txs                                     ; 8753
        jsr     L8773                           ; 8754
L8757:  jsr     L9FA2                           ; 8757
        sta     $02,y                           ; 875A
        dey                                     ; 875D
        bpl     L8757                           ; 875E
        ldy     #$01                            ; 8760
        ldx     #$02                            ; 8762
        lda     #$80                            ; 8764
        pha                                     ; 8766
        lda     #$15                            ; 8767
        pha                                     ; 8769
        php                                     ; 876A
        lda     #$95                            ; 876B
        pha                                     ; 876D
        lda     #$00                            ; 876E
        jmp     L9FDE                           ; 8770

; ----------------------------------------------------------------------------
L8773:  sei                                     ; 8773
        lda     #$FC                            ; 8774
L8776:  cmp     $D012                           ; 8776
        bne     L8776                           ; 8779
        ldx     #$9E                            ; 877B
        ldy     #$3B                            ; 877D
        rts                                     ; 877F

; ----------------------------------------------------------------------------
        jsr     L8691                           ; 8780
        txs                                     ; 8783
        lda     $B7                             ; 8784
        beq     L8805                           ; 8786
        ldy     #$00                            ; 8788
        jsr     LDF80                           ; 878A
        cmp     #$24                            ; 878D
        beq     L8805                           ; 878F
        jsr     L89D0                           ; 8791
        beq     L8805                           ; 8794
        bpl     L87B7                           ; 8796
L8798:  jsr     L8218                           ; 8798
        bcs     L87E0                           ; 879B
        jsr     L856F                           ; 879D
        bcc     L880B                           ; 87A0
        ldx     #$07                            ; 87A2
        ldy     #$FF                            ; 87A4
        bit     $1F                             ; 87A6
        bmi     L87AE                           ; 87A8
        ldx     #$00                            ; 87AA
        ldy     #$1E                            ; 87AC
L87AE:  jsr     L88FE                           ; 87AE
        jsr     L8124                           ; 87B1
        jmp     L8721                           ; 87B4

; ----------------------------------------------------------------------------
L87B7:  ldx     #$9F                            ; 87B7
        ldy     #$08                            ; 87B9
        jsr     L9FA2                           ; 87BB
        bne     L8798                           ; 87BE
        dex                                     ; 87C0
        ldy     #$86                            ; 87C1
        jsr     L9FAE                           ; 87C3
        lda     #$80                            ; 87C6
        sta     $0E                             ; 87C8
        jsr     L8A73                           ; 87CA
        jsr     LDFB1                           ; 87CD
        jsr     L88E2                           ; 87D0
        jsr     L84C1                           ; 87D3
        jsr     L8849                           ; 87D6
        bcc     L87E4                           ; 87D9
        lda     #$62                            ; 87DB
        jsr     L823B                           ; 87DD
L87E0:  lda     #$84                            ; 87E0
        bne     L8809                           ; 87E2
L87E4:  cmp     #$0A                            ; 87E4
        beq     L880E                           ; 87E6
        lda     #$04                            ; 87E8
        sta     $0D                             ; 87EA
        jsr     L8AAC                           ; 87EC
        lda     #$00                            ; 87EF
        sta     $1C                             ; 87F1
        jsr     L84C9                           ; 87F3
        bmi     L8802                           ; 87F6
        lda     $90                             ; 87F8
        bmi     L880B                           ; 87FA
        jsr     L85AC                           ; 87FC
        lda     #$40                            ; 87FF
        .byte   $2C                             ; 8801
L8802:  lda     #$03                            ; 8802
        .byte   $2C                             ; 8804
L8805:  lda     #$FF                            ; 8805
        ora     $90                             ; 8807
L8809:  sta     $90                             ; 8809
L880B:  jmp     L8721                           ; 880B

; ----------------------------------------------------------------------------
L880E:  lda     $34                             ; 880E
        ldx     $33                             ; 8810
        jsr     L856B                           ; 8812
        ldy     #$1B                            ; 8815
        lda     $93                             ; 8817
        cmp     #$01                            ; 8819
L881B:  lda     L838C,y                         ; 881B
        bcc     L8823                           ; 881E
        lda     L83EC,y                         ; 8820
L8823:  sta     L0200,y                         ; 8823
        dey                                     ; 8826
        bpl     L881B                           ; 8827
        lda     #$F0                            ; 8829
        ldx     $22                             ; 882B
        jsr     L84B2                           ; 882D
        lda     $3C                             ; 8830
        jsr     L823B                           ; 8832
        lda     $3D                             ; 8835
        jsr     L823B                           ; 8837
        lda     #$CC                            ; 883A
        ldy     #$96                            ; 883C
        ldx     #$03                            ; 883E
        jsr     L899B                           ; 8840
        jsr     L8300                           ; 8843
        jmp     L8721                           ; 8846

; ----------------------------------------------------------------------------
L8849:  ldx     #$7F                            ; 8849
L884B:  lda     L8859,x                         ; 884B
        sta     L013F,x                         ; 884E
        dex                                     ; 8851
        bpl     L884B                           ; 8852
        lda     #$01                            ; 8854
        jmp     L013F                           ; 8856

; ----------------------------------------------------------------------------
L8859:  ldx     #$20                            ; 8859
        stx     $DE00                           ; 885B
L885E:  clc                                     ; 885E
        adc     $0E                             ; 885F
        sta     $10                             ; 8861
        lda     #$02                            ; 8863
        sta     $0F                             ; 8865
L8867:  ldy     #$03                            ; 8867
L8869:  lda     $FD,y                           ; 8869
        cmp     #$A0                            ; 886C
        bne     L8874                           ; 886E
        cmp     ($0F),y                         ; 8870
        beq     L888B                           ; 8872
L8874:  cmp     ($0F),y                         ; 8874
        beq     L8886                           ; 8876
        cmp     #$2A                            ; 8878
        beq     L888B                           ; 887A
        cmp     #$3F                            ; 887C
        bne     L88A9                           ; 887E
        lda     ($0F),y                         ; 8880
        cmp     #$A0                            ; 8882
        beq     L88A9                           ; 8884
L8886:  iny                                     ; 8886
        cpy     #$13                            ; 8887
        bne     L8869                           ; 8889
L888B:  ldy     #$1D                            ; 888B
L888D:  lda     ($0F),y                         ; 888D
        sta     $20,y                           ; 888F
        dey                                     ; 8892
        bpl     L888D                           ; 8893
        tay                                     ; 8895
        bpl     L88A9                           ; 8896
        and     #$0F                            ; 8898
        beq     L88A9                           ; 889A
        cmp     #$0A                            ; 889C
        beq     L88BC                           ; 889E
        cmp     #$02                            ; 88A0
        beq     L88BC                           ; 88A2
        eor     $B8                             ; 88A4
        lsr     a                               ; 88A6
        bcc     L88BC                           ; 88A7
L88A9:  lda     $0F                             ; 88A9
        clc                                     ; 88AB
        adc     #$20                            ; 88AC
        sta     $0F                             ; 88AE
        bcc     L8867                           ; 88B0
        dec     $0F                             ; 88B2
        ldy     #$00                            ; 88B4
        lda     ($0F),y                         ; 88B6
        bpl     L885E                           ; 88B8
        sec                                     ; 88BA
        .byte   $24                             ; 88BB
L88BC:  clc                                     ; 88BC
        ldy     #$10                            ; 88BD
        sty     $DE00                           ; 88BF
L88C2:  rts                                     ; 88C2

; ----------------------------------------------------------------------------
L88C3:  ldx     #$45                            ; 88C3
        .byte   $2C                             ; 88C5
L88C6:  ldx     #$52                            ; 88C6
        .byte   $2C                             ; 88C8
L88C9:  ldx     #$57                            ; 88C9
        jsr     L80C9                           ; 88CB
        bcs     L88C2                           ; 88CE
        lda     #$4D                            ; 88D0
        jsr     LFFA8                           ; 88D2
        lda     #$2D                            ; 88D5
L88D7:  jsr     LFFA8                           ; 88D7
        txa                                     ; 88DA
        jmp     LFFA8                           ; 88DB

; ----------------------------------------------------------------------------
L88DE:  ldy     #$FF                            ; 88DE
        bne     L88FE                           ; 88E0
L88E2:  bit     $1F                             ; 88E2
        bmi     L88F4                           ; 88E4
        ldy     #$00                            ; 88E6
        jsr     L88FC                           ; 88E8
        bcs     L88F9                           ; 88EB
        lda     #$0B                            ; 88ED
        sta     $D011                           ; 88EF
        bcc     L88F9                           ; 88F2
L88F4:  ldx     #$23                            ; 88F4
        jsr     L88DE                           ; 88F6
L88F9:  inc     $1C                             ; 88F9
        rts                                     ; 88FB

; ----------------------------------------------------------------------------
L88FC:  ldx     #$00                            ; 88FC
L88FE:  sty     $23                             ; 88FE
        txa                                     ; 8900
        bne     L891D                           ; 8901
        bit     $1F                             ; 8903
        bvc     L891D                           ; 8905
        jsr     L88C9                           ; 8907
        lda     #$01                            ; 890A
        ldx     #$18                            ; 890C
        jsr     L88D7                           ; 890E
        lda     #$01                            ; 8911
        ldx     $1E                             ; 8913
        jsr     L88D7                           ; 8915
        jsr     LFFAE                           ; 8918
        ldx     #$00                            ; 891B
L891D:  ldy     #$00                            ; 891D
L891F:  lda     L9E90,x                         ; 891F
        sta     $24,y                           ; 8922
        inx                                     ; 8925
        iny                                     ; 8926
        cpy     #$07                            ; 8927
        bne     L891F                           ; 8929
L892B:  jsr     L88C9                           ; 892B
        bcs     L88C2                           ; 892E
        lda     $26                             ; 8930
        ldx     $27                             ; 8932
        jsr     L88D7                           ; 8934
        lda     #$23                            ; 8937
        jsr     LFFA8                           ; 8939
        ldy     #$00                            ; 893C
L893E:  lda     ($24),y                         ; 893E
        jsr     LFFA8                           ; 8940
        inc     $26                             ; 8943
        bne     L8949                           ; 8945
        inc     $27                             ; 8947
L8949:  iny                                     ; 8949
        cpy     #$23                            ; 894A
        bne     L893E                           ; 894C
        jsr     LFFAE                           ; 894E
        tya                                     ; 8951
        clc                                     ; 8952
        adc     $24                             ; 8953
        sta     $24                             ; 8955
        bcc     L895B                           ; 8957
        inc     $25                             ; 8959
L895B:  dec     $2A                             ; 895B
        bne     L892B                           ; 895D
        jsr     L88C3                           ; 895F
        lda     $28                             ; 8962
        ldx     $29                             ; 8964
        jsr     L88D7                           ; 8966
        ldx     $23                             ; 8969
        bmi     L89B7                           ; 896B
        ldy     #$00                            ; 896D
L896F:  lda     L9EBA,x                         ; 896F
        sta     $26,y                           ; 8972
        inx                                     ; 8975
        iny                                     ; 8976
        cpy     #$05                            ; 8977
        bne     L896F                           ; 8979
        lda     $28                             ; 897B
        ldx     $29                             ; 897D
        jsr     L88D7                           ; 897F
        lda     $2A                             ; 8982
        jsr     LFFA8                           ; 8984
        jsr     L89AC                           ; 8987
        lda     #$CD                            ; 898A
        ldy     #$93                            ; 898C
        ldx     #$01                            ; 898E
        jsr     L899B                           ; 8990
        lda     $26                             ; 8993
        ldy     $27                             ; 8995
        ldx     $28                             ; 8997
        beq     L89AA                           ; 8999
L899B:  sta     $22                             ; 899B
        sty     $23                             ; 899D
        stx     $24                             ; 899F
L89A1:  jsr     L8244                           ; 89A1
        inc     $23                             ; 89A4
        dec     $24                             ; 89A6
        bne     L89A1                           ; 89A8
L89AA:  clc                                     ; 89AA
        rts                                     ; 89AB

; ----------------------------------------------------------------------------
L89AC:  bit     $1F                             ; 89AC
        lda     #$2C                            ; 89AE
        bvc     L89B4                           ; 89B0
        lda     #$8D                            ; 89B2
L89B4:  jsr     LFFA8                           ; 89B4
L89B7:  ldy     #$00                            ; 89B7
L89B9:  cpy     $B7                             ; 89B9
        bcs     L89C5                           ; 89BB
        lda     ($BB),y                         ; 89BD
        jsr     LFFA8                           ; 89BF
        iny                                     ; 89C2
        bne     L89B9                           ; 89C3
L89C5:  lda     #$A0                            ; 89C5
        jsr     LFFA8                           ; 89C7
        jsr     LFFAE                           ; 89CA
        jmp     L81D5                           ; 89CD

; ----------------------------------------------------------------------------
L89D0:  ldy     #$00                            ; 89D0
        sty     $1F                             ; 89D2
        lda     $BA                             ; 89D4
        cmp     #$08                            ; 89D6
        bcc     L8A0A                           ; 89D8
        cmp     #$0C                            ; 89DA
        bcs     L8A0A                           ; 89DC
        lda     #$FE                            ; 89DE
        ldy     #$FF                            ; 89E0
        jsr     L8A0D                           ; 89E2
        beq     L8A0A                           ; 89E5
        cmp     #$03                            ; 89E7
        beq     L8A08                           ; 89E9
        lda     #$01                            ; 89EB
        ldy     #$18                            ; 89ED
        jsr     L8A0D                           ; 89EF
        tay                                     ; 89F2
        beq     L8A03                           ; 89F3
        and     #$DF                            ; 89F5
        sta     $1E                             ; 89F7
        iny                                     ; 89F9
        beq     L8A03                           ; 89FA
        tya                                     ; 89FC
        and     #$78                            ; 89FD
        cmp     #$38                            ; 89FF
        beq     L8A06                           ; 8A01
L8A03:  sec                                     ; 8A03
        ror     $1F                             ; 8A04
L8A06:  ror     $1F                             ; 8A06
L8A08:  ror     $1F                             ; 8A08
L8A0A:  lda     $1F                             ; 8A0A
        rts                                     ; 8A0C

; ----------------------------------------------------------------------------
L8A0D:  pha                                     ; 8A0D
        jsr     L88C6                           ; 8A0E
        pla                                     ; 8A11
        bcc     L8A19                           ; 8A12
        pla                                     ; 8A14
        pla                                     ; 8A15
        lda     #$00                            ; 8A16
        rts                                     ; 8A18

; ----------------------------------------------------------------------------
L8A19:  jsr     LFFA8                           ; 8A19
        tya                                     ; 8A1C
        ldx     #$01                            ; 8A1D
        jsr     L88D7                           ; 8A1F
        jsr     LFFAE                           ; 8A22
        jsr     L829E                           ; 8A25
        pha                                     ; 8A28
        jsr     LFFAB                           ; 8A29
        pla                                     ; 8A2C
        rts                                     ; 8A2D

; ----------------------------------------------------------------------------
        sei                                     ; 8A2E
        jsr     L018F                           ; 8A2F
        lda     #$7A                            ; 8A32
        sta     $1802                           ; 8A34
        jsr     LF5E9                           ; 8A37
        jsr     L0162                           ; 8A3A
        jmp     L0300                           ; 8A3D

; ----------------------------------------------------------------------------
        ldy     #$00                            ; 8A40
        lda     #$00                            ; 8A42
        sta     $1800                           ; 8A44
L8A47:  lda     $1800                           ; 8A47
        bne     L8A47                           ; 8A4A
        php                                     ; 8A4C
        lda     $1800                           ; 8A4D
        asl     a                               ; 8A50
        plp                                     ; 8A51
        eor     $1800                           ; 8A52
        asl     a                               ; 8A55
        asl     a                               ; 8A56
        asl     a                               ; 8A57
        nop                                     ; 8A58
        nop                                     ; 8A59
        nop                                     ; 8A5A
        eor     $1800                           ; 8A5B
        asl     a                               ; 8A5E
        nop                                     ; 8A5F
        nop                                     ; 8A60
        nop                                     ; 8A61
        eor     $1800                           ; 8A62
        sta     L0300,y                         ; 8A65
        iny                                     ; 8A68
        nop                                     ; 8A69
        nop                                     ; 8A6A
        bne     L8A47                           ; 8A6B
        lda     #$08                            ; 8A6D
        sta     $1800                           ; 8A6F
        rts                                     ; 8A72

; ----------------------------------------------------------------------------
L8A73:  jsr     L8AC6                           ; 8A73
        ldx     #$00                            ; 8A76
L8A78:  iny                                     ; 8A78
        cpy     $B7                             ; 8A79
        bcs     L8A92                           ; 8A7B
        jsr     LDF80                           ; 8A7D
        cmp     #$2C                            ; 8A80
        beq     L8A88                           ; 8A82
        cmp     #$3D                            ; 8A84
        bne     L8A8A                           ; 8A86
L8A88:  lda     #$A0                            ; 8A88
L8A8A:  sta     L0100,x                         ; 8A8A
        inx                                     ; 8A8D
        cpx     #$15                            ; 8A8E
        bcc     L8A78                           ; 8A90
L8A92:  lda     #$A0                            ; 8A92
        sta     L0100,x                         ; 8A94
        cpx     #$03                            ; 8A97
        bcc     L8AAC                           ; 8A99
        lda     $0101                           ; 8A9B
        cmp     #$2A                            ; 8A9E
        bne     L8AAC                           ; 8AA0
        lda     #$3F                            ; 8AA2
        cmp     L0100                           ; 8AA4
        bne     L8AAC                           ; 8AA7
        sta     $0101                           ; 8AA9
L8AAC:  ldx     #$7F                            ; 8AAC
L8AAE:  lda     L8ADD,x                         ; 8AAE
        sta     L013F,x                         ; 8AB1
        dex                                     ; 8AB4
        bpl     L8AAE                           ; 8AB5
        lda     $93                             ; 8AB7
        beq     L8AC5                           ; 8AB9
        lda     #$D0                            ; 8ABB
        sta     $0181                           ; 8ABD
        lda     #$09                            ; 8AC0
        sta     $0182                           ; 8AC2
L8AC5:  rts                                     ; 8AC5

; ----------------------------------------------------------------------------
L8AC6:  lda     #$3A                            ; 8AC6
L8AC8:  sta     $24                             ; 8AC8
        ldy     #$00                            ; 8ACA
L8ACC:  cpy     $B7                             ; 8ACC
        bcs     L8ADA                           ; 8ACE
        jsr     LDF80                           ; 8AD0
        cmp     $24                             ; 8AD3
        beq     L8ADC                           ; 8AD5
        iny                                     ; 8AD7
        bne     L8ACC                           ; 8AD8
L8ADA:  ldy     #$FF                            ; 8ADA
L8ADC:  rts                                     ; 8ADC

; ----------------------------------------------------------------------------
L8ADD:  lda     #$23                            ; 8ADD
        sta     $DE00                           ; 8ADF
L8AE2:  lda     L0200,y                         ; 8AE2
        sta     ($0F),y                         ; 8AE5
        iny                                     ; 8AE7
        bne     L8AE2                           ; 8AE8
        beq     L8AFC                           ; 8AEA
        lda     #$20                            ; 8AEC
        sta     $DE00                           ; 8AEE
L8AF1:  lda     ($0F),y                         ; 8AF1
        inc     $01                             ; 8AF3
        sta     ($AE),y                         ; 8AF5
        dec     $01                             ; 8AF7
        iny                                     ; 8AF9
        bne     L8AF1                           ; 8AFA
L8AFC:  lda     #$10                            ; 8AFC
        sta     $DE00                           ; 8AFE
        tya                                     ; 8B01
        rts                                     ; 8B02

; ----------------------------------------------------------------------------
        lda     #$20                            ; 8B03
        sta     $DE00                           ; 8B05
L8B08:  lda     ($0F),y                         ; 8B08
        sta     ($AE),y                         ; 8B0A
        iny                                     ; 8B0C
        bne     L8B08                           ; 8B0D
        beq     L8AFC                           ; 8B0F
        ldx     #$10                            ; 8B11
L8B13:  lda     #$20                            ; 8B13
        sta     $DE00                           ; 8B15
        lda     ($0F),y                         ; 8B18
        stx     $DE00                           ; 8B1A
        inc     $01                             ; 8B1D
        sta     ($AE),y                         ; 8B1F
L8B21:  dec     $01                             ; 8B21
        iny                                     ; 8B23
        cpy     #$00                            ; 8B24
        bne     L8B13                           ; 8B26
        beq     L8AFC                           ; 8B28
        eor     ($AE),y                         ; 8B2A
        beq     L8B21                           ; 8B2C
        lda     #$30                            ; 8B2E
        sta     $90                             ; 8B30
        bne     L8B21                           ; 8B32
L8B34:  ldy     #$59                            ; 8B34
        bit     $9D                             ; 8B36
        bpl     L8B4F                           ; 8B38
        lda     #$59                            ; 8B3A
        ldy     #$8B                            ; 8B3C
        jsr     LAB1E                           ; 8B3E
        ldy     #$00                            ; 8B41
L8B43:  jsr     LFFCF                           ; 8B43
        cpy     #$00                            ; 8B46
        bne     L8B4B                           ; 8B48
        tay                                     ; 8B4A
L8B4B:  cmp     #$0D                            ; 8B4B
        bne     L8B43                           ; 8B4D
L8B4F:  cpy     #$59                            ; 8B4F
        bne     L8B56                           ; 8B51
        jmp     L89D0                           ; 8B53

; ----------------------------------------------------------------------------
L8B56:  pla                                     ; 8B56
        pla                                     ; 8B57
        rts                                     ; 8B58

; ----------------------------------------------------------------------------
        ora     $5241                           ; 8B59
        eor     $20                             ; 8B5C
        eor     $554F,y                         ; 8B5E
        jsr     L5553                           ; 8B61
        .byte   $52                             ; 8B64
        eor     $3F                             ; 8B65
        jsr     LA500                           ; 8B67
        .byte   $B7                             ; 8B6A
        cmp     #$03                            ; 8B6B
        bcc     L8B84                           ; 8B6D
        ldy     #$00                            ; 8B6F
        jsr     LDF80                           ; 8B71
        cmp     #$3F                            ; 8B74
        bne     L8B84                           ; 8B76
        iny                                     ; 8B78
        jsr     LDF80                           ; 8B79
        cmp     #$2A                            ; 8B7C
        bne     L8B84                           ; 8B7E
        lda     #$3F                            ; 8B80
        sta     ($BB),y                         ; 8B82
L8B84:  rts                                     ; 8B84

; ----------------------------------------------------------------------------
L8B85:  ldy     #$00                            ; 8B85
L8B87:  jsr     LDF80                           ; 8B87
        cmp     #$3D                            ; 8B8A
        beq     L8B9B                           ; 8B8C
        cmp     #$2A                            ; 8B8E
        bne     L8B96                           ; 8B90
        lda     #$A0                            ; 8B92
        sta     ($BB),y                         ; 8B94
L8B96:  iny                                     ; 8B96
        cpy     $B7                             ; 8B97
        bne     L8B87                           ; 8B99
L8B9B:  rts                                     ; 8B9B

; ----------------------------------------------------------------------------
L8B9C:  lda     $BB                             ; 8B9C
        clc                                     ; 8B9E
        adc     #$02                            ; 8B9F
        sta     $BB                             ; 8BA1
        bcc     L8BA7                           ; 8BA3
        inc     $BC                             ; 8BA5
L8BA7:  dec     $B7                             ; 8BA7
        dec     $B7                             ; 8BA9
L8BAB:  rts                                     ; 8BAB

; ----------------------------------------------------------------------------
L8BAC:  iny                                     ; 8BAC
        jsr     LDF80                           ; 8BAD
        and     #$0F                            ; 8BB0
        tay                                     ; 8BB2
        cmp     #$08                            ; 8BB3
        bcc     L8BAB                           ; 8BB5
        jsr     L88C9                           ; 8BB7
        lda     #$77                            ; 8BBA
        ldx     #$00                            ; 8BBC
        jsr     L88D7                           ; 8BBE
        lda     #$02                            ; 8BC1
        jsr     LFFA8                           ; 8BC3
        tya                                     ; 8BC6
        ora     #$40                            ; 8BC7
        tax                                     ; 8BC9
        tya                                     ; 8BCA
        ora     #$20                            ; 8BCB
        jsr     L88D7                           ; 8BCD
        sty     $BA                             ; 8BD0
        jmp     L82AD                           ; 8BD2

; ----------------------------------------------------------------------------
L8BD5:  jsr     L8B34                           ; 8BD5
        and     #$20                            ; 8BD8
        beq     L8C2F                           ; 8BDA
        ldx     #$15                            ; 8BDC
        jsr     L88DE                           ; 8BDE
        jmp     LFFAE                           ; 8BE1

; ----------------------------------------------------------------------------
L8BE4:  cmp     #$3D                            ; 8BE4
        beq     L8BAC                           ; 8BE6
        cmp     #$52                            ; 8BE8
        beq     L8C07                           ; 8BEA
        cmp     #$48                            ; 8BEC
        bne     L8C2F                           ; 8BEE
        jsr     L8AC6                           ; 8BF0
        bmi     L8C2F                           ; 8BF3
        jsr     L8B9C                           ; 8BF5
        beq     L8C06                           ; 8BF8
        lda     #$2C                            ; 8BFA
        jsr     L8AC8                           ; 8BFC
        sty     $FE                             ; 8BFF
        jsr     L807A                           ; 8C01
        .byte   $1E                             ; 8C04
        .byte   $80                             ; 8C05
L8C06:  rts                                     ; 8C06

; ----------------------------------------------------------------------------
L8C07:  jsr     L8B85                           ; 8C07
        beq     L8C2F                           ; 8C0A
L8C0C:  lda     $B7                             ; 8C0C
        bne     L8C13                           ; 8C0E
        jmp     L82AD                           ; 8C10

; ----------------------------------------------------------------------------
L8C13:  ldy     #$00                            ; 8C13
        jsr     LDF80                           ; 8C15
        cmp     #$53                            ; 8C18
        beq     L8BD5                           ; 8C1A
        cmp     #$24                            ; 8C1C
        beq     L8C3E                           ; 8C1E
        cmp     #$4B                            ; 8C20
        beq     L8C4A                           ; 8C22
        cmp     #$4E                            ; 8C24
        bne     L8BE4                           ; 8C26
        jsr     L8B34                           ; 8C28
        and     #$20                            ; 8C2B
        bne     L8C36                           ; 8C2D
L8C2F:  lda     #$6F                            ; 8C2F
L8C31:  sta     $B9                             ; 8C31
        jmp     LDF87                           ; 8C33

; ----------------------------------------------------------------------------
L8C36:  ldy     #$0A                            ; 8C36
        jsr     L88FC                           ; 8C38
        jsr     LFFAE                           ; 8C3B
L8C3E:  jsr     L8C45                           ; 8C3E
        jsr     L8118                           ; 8C41
        rts                                     ; 8C44

; ----------------------------------------------------------------------------
L8C45:  lda     #$0D                            ; 8C45
        jmp     LE716                           ; 8C47

; ----------------------------------------------------------------------------
L8C4A:  jsr     L8F9E                           ; 8C4A
        beq     L8C2F                           ; 8C4D
        ldy     #$01                            ; 8C4F
        lda     ($BB),y                         ; 8C51
        cmp     #$2B                            ; 8C53
        beq     L8C5B                           ; 8C55
        cmp     #$2D                            ; 8C57
        bne     L8C2F                           ; 8C59
L8C5B:  sbc     #$2B                            ; 8C5B
        ldy     #$08                            ; 8C5D
        jmp     L9FAE                           ; 8C5F

; ----------------------------------------------------------------------------
L8C62:  lda     $C1                             ; 8C62
        sta     $C3                             ; 8C64
        lda     $C2                             ; 8C66
        sta     $C4                             ; 8C68
L8C6A:  lda     $C2                             ; 8C6A
        cmp     #$03                            ; 8C6C
        bcc     L8C91                           ; 8C6E
        ldx     #$FE                            ; 8C70
        ldy     $B7                             ; 8C72
        cpy     #$03                            ; 8C74
        bcc     L8C8A                           ; 8C76
        dey                                     ; 8C78
        jsr     LDF80                           ; 8C79
        cmp     #$57                            ; 8C7C
        bne     L8C8A                           ; 8C7E
        dey                                     ; 8C80
        jsr     LDF80                           ; 8C81
        cmp     #$2C                            ; 8C84
        bne     L8C8A                           ; 8C86
        ldx     #$F0                            ; 8C88
L8C8A:  stx     $BF                             ; 8C8A
L8C8C:  jsr     L89D0                           ; 8C8C
        bne     L8C97                           ; 8C8F
L8C91:  jsr     L807C                           ; 8C91
        sbc     $60F5                           ; 8C94
L8C97:  and     #$20                            ; 8C97
        bne     L8C9F                           ; 8C99
        lda     #$FE                            ; 8C9B
        sta     $BF                             ; 8C9D
L8C9F:  lda     $B7                             ; 8C9F
        beq     L8C91                           ; 8CA1
        jsr     L8079                           ; 8CA3
        ora     $208D                           ; 8CA6
        .byte   $42                             ; 8CA9
        inc     $20,x                           ; 8CAA
        .byte   $9E                             ; 8CAC
        .byte   $8F                             ; 8CAD
        bne     L8CB5                           ; 8CAE
        jsr     L8077                           ; 8CB0
        .byte   $54                             ; 8CB3
        .byte   $80                             ; 8CB4
L8CB5:  lda     $90                             ; 8CB5
        cmp     #$55                            ; 8CB7
        beq     L8CD2                           ; 8CB9
        asl     a                               ; 8CBB
        php                                     ; 8CBC
        lsr     a                               ; 8CBD
        plp                                     ; 8CBE
        bcs     L8CEC                           ; 8CBF
        bit     $9D                             ; 8CC1
        bpl     L8CEB                           ; 8CC3
        lda     $90                             ; 8CC5
        beq     L8CEB                           ; 8CC7
        jsr     L8C45                           ; 8CC9
        jsr     L811B                           ; 8CCC
        jmp     L8CEB                           ; 8CCF

; ----------------------------------------------------------------------------
L8CD2:  lda     #$ED                            ; 8CD2
        ldy     #$8C                            ; 8CD4
        jsr     LAB1E                           ; 8CD6
        lda     #$00                            ; 8CD9
        sta     $C6                             ; 8CDB
L8CDD:  jsr     LEA87                           ; 8CDD
        jsr     LF142                           ; 8CE0
        cmp     #$41                            ; 8CE3
        beq     L8C8C                           ; 8CE5
        cmp     #$42                            ; 8CE7
        bne     L8CDD                           ; 8CE9
L8CEB:  clc                                     ; 8CEB
L8CEC:  rts                                     ; 8CEC

; ----------------------------------------------------------------------------
        ora     $5546                           ; 8CED
        jmp     L3A4C                           ; 8CF0

; ----------------------------------------------------------------------------
        jsr     L413C                           ; 8CF3
        rol     $5420,x                         ; 8CF6
        .byte   $52                             ; 8CF9
        eor     $4120,y                         ; 8CFA
        .byte   $47                             ; 8CFD
        eor     ($49,x)                         ; 8CFE
        lsr     $2020                           ; 8D00
        .byte   $3C                             ; 8D03
        .byte   $42                             ; 8D04
        rol     $5120,x                         ; 8D05
        eor     $49,x                           ; 8D08
        .byte   $54                             ; 8D0A
        ora     $A000                           ; 8D0B
        ora     ($20,x)                         ; 8D0E
        .byte   $80                             ; 8D10
        .byte   $DF                             ; 8D11
        cmp     #$2A                            ; 8D12
        beq     L8D1A                           ; 8D14
        cmp     #$3F                            ; 8D16
        bne     L8D25                           ; 8D18
L8D1A:  dey                                     ; 8D1A
        jsr     LDF80                           ; 8D1B
        cmp     #$3F                            ; 8D1E
        bne     L8D25                           ; 8D20
        jsr     L8B9C                           ; 8D22
L8D25:  jsr     L8B85                           ; 8D25
        jsr     L8AC6                           ; 8D28
        bmi     L8D4C                           ; 8D2B
        bit     $1F                             ; 8D2D
        bmi     L8D4C                           ; 8D2F
        ldy     #$00                            ; 8D31
        jsr     LDF80                           ; 8D33
        cmp     #$40                            ; 8D36
        bne     L8D4C                           ; 8D38
        lda     #$53                            ; 8D3A
        sta     ($BB),y                         ; 8D3C
        jsr     L8C2F                           ; 8D3E
        ldy     #$00                            ; 8D41
        lda     #$40                            ; 8D43
        sta     ($BB),y                         ; 8D45
        bcs     L8D53                           ; 8D47
        jsr     L8B9C                           ; 8D49
L8D4C:  lda     #$61                            ; 8D4C
        jsr     L8C31                           ; 8D4E
        bcc     L8D58                           ; 8D51
L8D53:  lda     #$85                            ; 8D53
L8D55:  sta     $90                             ; 8D55
        rts                                     ; 8D57

; ----------------------------------------------------------------------------
L8D58:  jsr     LDFA5                           ; 8D58
        lda     #$61                            ; 8D5B
        jsr     L80CB                           ; 8D5D
        jsr     L88D7                           ; 8D60
        jsr     LFFAE                           ; 8D63
        lda     $90                             ; 8D66
        beq     L8D6E                           ; 8D68
        lda     #$0A                            ; 8D6A
        bne     L8D55                           ; 8D6C
L8D6E:  jsr     L8F9E                           ; 8D6E
        bne     L8D78                           ; 8D71
        jsr     L8077                           ; 8D73
        eor     ($80),y                         ; 8D76
L8D78:  jsr     L8691                           ; 8D78
        txs                                     ; 8D7B
        jsr     L8E06                           ; 8D7C
        lda     $BF                             ; 8D7F
        cmp     #$FE                            ; 8D81
        beq     L8D88                           ; 8D83
        jmp     L8F62                           ; 8D85

; ----------------------------------------------------------------------------
L8D88:  ldy     $1F                             ; 8D88
        bmi     L8D9B                           ; 8D8A
        txa                                     ; 8D8C
        jsr     L823B                           ; 8D8D
L8D90:  iny                                     ; 8D90
        bne     L8D90                           ; 8D91
        bit     $DD00                           ; 8D93
        bvc     L8D9B                           ; 8D96
        jmp     L8F72                           ; 8D98

; ----------------------------------------------------------------------------
L8D9B:  ldx     #$04                            ; 8D9B
L8D9D:  jsr     L8047                           ; 8D9D
        jsr     L0115                           ; 8DA0
        tya                                     ; 8DA3
        clc                                     ; 8DA4
        adc     $AC                             ; 8DA5
        sta     $AC                             ; 8DA7
        bcc     L8DAD                           ; 8DA9
        inc     $AD                             ; 8DAB
L8DAD:  dec     L0200                           ; 8DAD
        php                                     ; 8DB0
        jsr     L8244                           ; 8DB1
        ldx     #$02                            ; 8DB4
        plp                                     ; 8DB6
        bne     L8D9D                           ; 8DB7
        lda     $AE                             ; 8DB9
        sta     $AC                             ; 8DBB
        lda     $AF                             ; 8DBD
        sta     $AD                             ; 8DBF
        lda     #$00                            ; 8DC1
        jmp     L8F99                           ; 8DC3

; ----------------------------------------------------------------------------
L8DC6:  ldx     $BF                             ; 8DC6
        jsr     LFB8E                           ; 8DC8
        cpx     #$FE                            ; 8DCB
        bne     L8DD9                           ; 8DCD
        lda     $AC                             ; 8DCF
        sbc     #$02                            ; 8DD1
        sta     $AC                             ; 8DD3
        bcs     L8DD9                           ; 8DD5
        dec     $AD                             ; 8DD7
L8DD9:  ldx     #$01                            ; 8DD9
L8DDB:  lda     $AE                             ; 8DDB
        sec                                     ; 8DDD
        sbc     $AC                             ; 8DDE
        tay                                     ; 8DE0
        lda     $AF                             ; 8DE1
        sbc     $AD                             ; 8DE3
        beq     L8DF5                           ; 8DE5
L8DE7:  lda     $AC                             ; 8DE7
        clc                                     ; 8DE9
        adc     $BF                             ; 8DEA
        sta     $AC                             ; 8DEC
        bcc     L8DF2                           ; 8DEE
        inc     $AD                             ; 8DF0
L8DF2:  inx                                     ; 8DF2
        bne     L8DDB                           ; 8DF3
L8DF5:  cpy     $BF                             ; 8DF5
        beq     L8DFB                           ; 8DF7
        bcs     L8DE7                           ; 8DF9
L8DFB:  lda     $BF                             ; 8DFB
        cmp     #$F0                            ; 8DFD
        beq     L8E03                           ; 8DFF
        iny                                     ; 8E01
        iny                                     ; 8E02
L8E03:  jmp     LFB8E                           ; 8E03

; ----------------------------------------------------------------------------
L8E06:  ldx     #$0E                            ; 8E06
        ldy     $1F                             ; 8E08
        bmi     L8E18                           ; 8E0A
        ldx     #$00                            ; 8E0C
        ldy     #$05                            ; 8E0E
        lda     $BF                             ; 8E10
        cmp     #$F0                            ; 8E12
        bne     L8E18                           ; 8E14
        ldy     #$0F                            ; 8E16
L8E18:  jsr     L88FE                           ; 8E18
        jsr     L8DC6                           ; 8E1B
        stx     L0200                           ; 8E1E
        sty     L0201                           ; 8E21
        lda     $C3                             ; 8E24
        sta     $0202                           ; 8E26
        lda     $C4                             ; 8E29
        sta     $0203                           ; 8E2B
        ldy     #$3F                            ; 8E2E
L8E30:  lda     L8E3F,y                         ; 8E30
        sta     $FF,y                           ; 8E33
        dey                                     ; 8E36
        bne     L8E30                           ; 8E37
        sty     $22                             ; 8E39
        lda     #$02                            ; 8E3B
        sta     $23                             ; 8E3D
L8E3F:  rts                                     ; 8E3F

; ----------------------------------------------------------------------------
        inc     $01                             ; 8E40
        lda     ($AC),y                         ; 8E42
        sta     $29                             ; 8E44
        iny                                     ; 8E46
        lda     ($AC),y                         ; 8E47
        sta     $2A                             ; 8E49
        iny                                     ; 8E4B
        lda     ($AC),y                         ; 8E4C
        sta     $2B                             ; 8E4E
        dec     $01                             ; 8E50
        jmp     L907E                           ; 8E52

; ----------------------------------------------------------------------------
        inc     $01                             ; 8E55
        ldy     #$00                            ; 8E57
L8E59:  lda     ($AC),y                         ; 8E59
        sta     L0200,x                         ; 8E5B
        iny                                     ; 8E5E
        inx                                     ; 8E5F
        bne     L8E59                           ; 8E60
        dec     $01                             ; 8E62
        rts                                     ; 8E64

; ----------------------------------------------------------------------------
L8E65:  lda     #$0A                            ; 8E65
        sta     $32                             ; 8E67
        lsr     a                               ; 8E69
        sta     $31                             ; 8E6A
        jsr     L03A1                           ; 8E6C
        jsr     L0600                           ; 8E6F
        jsr     L03AC                           ; 8E72
        lda     ($30),y                         ; 8E75
        bne     L8E84                           ; 8E77
        ldx     $0501                           ; 8E79
        dex                                     ; 8E7C
        stx     $81                             ; 8E7D
        tya                                     ; 8E7F
        sta     $80                             ; 8E80
        beq     L8E8C                           ; 8E82
L8E84:  lda     #$02                            ; 8E84
        jsr     LDE41                           ; 8E86
        jsr     LF121                           ; 8E89
L8E8C:  ldy     #$01                            ; 8E8C
L8E8E:  lda     $80,y                           ; 8E8E
        sta     ($30),y                         ; 8E91
        dey                                     ; 8E93
        bpl     L8E8E                           ; 8E94
        jsr     L0300                           ; 8E96
        inc     $B6                             ; 8E99
        lda     $81                             ; 8E9B
        sta     $0B                             ; 8E9D
        lda     $80                             ; 8E9F
        cmp     $0A                             ; 8EA1
        beq     L8E65                           ; 8EA3
        sta     $0A                             ; 8EA5
        lda     #$01                            ; 8EA7
        bit     $03A7                           ; 8EA9
        bpl     L8EB1                           ; 8EAC
        jmp     L99B5                           ; 8EAE

; ----------------------------------------------------------------------------
L8EB1:  jmp     LF418                           ; 8EB1

; ----------------------------------------------------------------------------
        ldx     #$01                            ; 8EB4
        stx     $82                             ; 8EB6
        stx     $83                             ; 8EB8
        jsr     L036C                           ; 8EBA
        tax                                     ; 8EBD
        ldy     $02FC                           ; 8EBE
        bne     L8ECF                           ; 8EC1
        dex                                     ; 8EC3
        cpx     $02FA                           ; 8EC4
        bcc     L8ECF                           ; 8EC7
        sty     $1800                           ; 8EC9
        jmp     LEB4B                           ; 8ECC

; ----------------------------------------------------------------------------
L8ECF:  jsr     L03AC                           ; 8ECF
        lda     #$05                            ; 8ED2
        sta     $0189                           ; 8ED4
        lda     $03A7                           ; 8ED7
        asl     a                               ; 8EDA
        lda     #$08                            ; 8EDB
        bcc     L8EE1                           ; 8EDD
        lda     #$06                            ; 8EDF
L8EE1:  sta     $69                             ; 8EE1
        ldx     #$74                            ; 8EE3
L8EE5:  lda     $F574,x                         ; 8EE5
        bcc     L8EED                           ; 8EE8
        lda     L9774,x                         ; 8EEA
L8EED:  sta     $02FF,x                         ; 8EED
        lda     $0161,x                         ; 8EF0
        sta     $05FF,x                         ; 8EF3
        dex                                     ; 8EF6
        bne     L8EE5                           ; 8EF7
        lda     #$60                            ; 8EF9
        bcs     L8F00                           ; 8EFB
        sta     $0364                           ; 8EFD
L8F00:  sta     $0374                           ; 8F00
        jsr     LDF93                           ; 8F03
        asl     a                               ; 8F06
        tax                                     ; 8F07
        lda     $06,x                           ; 8F08
        sta     $0A                             ; 8F0A
        lda     $07,x                           ; 8F0C
        sta     $0B                             ; 8F0E
        bit     $03A7                           ; 8F10
        bpl     L8F24                           ; 8F13
        cli                                     ; 8F15
        jsr     LD048                           ; 8F16
        lda     $0A                             ; 8F19
        sta     $80                             ; 8F1B
        lda     $0B                             ; 8F1D
        sta     $81                             ; 8F1F
        jsr     LEF90                           ; 8F21
L8F24:  lda     #$40                            ; 8F24
        sta     $02F9                           ; 8F26
        lda     #$B0                            ; 8F29
        ldx     #$02                            ; 8F2B
        jsr     L0387                           ; 8F2D
        jsr     L03AC                           ; 8F30
        cli                                     ; 8F33
L8F34:  lda     $0A                             ; 8F34
        beq     L8F4B                           ; 8F36
        sta     $08                             ; 8F38
        lda     #$E0                            ; 8F3A
        sta     $01                             ; 8F3C
L8F3E:  lda     $01                             ; 8F3E
        bmi     L8F3E                           ; 8F40
        cmp     #$02                            ; 8F42
        bcc     L8F34                           ; 8F44
        ldx     #$02                            ; 8F46
        jmp     LE60A                           ; 8F48

; ----------------------------------------------------------------------------
L8F4B:  ldx     #$09                            ; 8F4B
L8F4D:  lda     $04F3,x                         ; 8F4D
        sta     L0200,x                         ; 8F50
        dex                                     ; 8F53
        bne     L8F4D                           ; 8F54
        jmp     L0201                           ; 8F56

; ----------------------------------------------------------------------------
        jsr     LDBA5                           ; 8F59
        jsr     LEEF4                           ; 8F5C
        jmp     LD227                           ; 8F5F

; ----------------------------------------------------------------------------
L8F62:  ldx     #$BA                            ; 8F62
        txs                                     ; 8F64
        jsr     L8244                           ; 8F65
        lda     L0200                           ; 8F68
        sta     $12                             ; 8F6B
        jsr     L8188                           ; 8F6D
        bpl     L8F76                           ; 8F70
L8F72:  lda     #$55                            ; 8F72
        bne     L8F99                           ; 8F74
L8F76:  sta     $10                             ; 8F76
        jsr     L8188                           ; 8F78
        sta     $0F                             ; 8F7B
        lda     $AC                             ; 8F7D
        sta     $0C                             ; 8F7F
        lda     $AD                             ; 8F81
        sta     $0D                             ; 8F83
        jsr     L902B                           ; 8F85
        bne     L8F8D                           ; 8F88
L8F8A:  jsr     L8FA8                           ; 8F8A
L8F8D:  jsr     L8047                           ; 8F8D
        jsr     L9066                           ; 8F90
        dec     $12                             ; 8F93
        bne     L8F8A                           ; 8F95
        lda     #$00                            ; 8F97
L8F99:  sta     $90                             ; 8F99
        jmp     L8721                           ; 8F9B

; ----------------------------------------------------------------------------
L8F9E:  ldx     #$9F                            ; 8F9E
        ldy     #$00                            ; 8FA0
        jsr     L9FA2                           ; 8FA2
        cmp     #$41                            ; 8FA5
        rts                                     ; 8FA7

; ----------------------------------------------------------------------------
L8FA8:  ldy     $11                             ; 8FA8
        tya                                     ; 8FAA
        dey                                     ; 8FAB
        clc                                     ; 8FAC
        adc     $0F                             ; 8FAD
        cmp     $13                             ; 8FAF
        bcc     L8FC4                           ; 8FB1
        cpy     #$01                            ; 8FB3
        bne     L8FBD                           ; 8FB5
        and     #$01                            ; 8FB7
        eor     #$01                            ; 8FB9
        bpl     L8FC4                           ; 8FBB
L8FBD:  ldx     $14                             ; 8FBD
        inc     $14                             ; 8FBF
        lda     L904A,x                         ; 8FC1
L8FC4:  sta     $0F                             ; 8FC4
        bne     L8FE8                           ; 8FC6
L8FC8:  inc     $10                             ; 8FC8
        lda     $10                             ; 8FCA
        cmp     #$12                            ; 8FCC
        beq     L8FC8                           ; 8FCE
        lda     $AC                             ; 8FD0
        ldx     $AD                             ; 8FD2
        cpy     #$01                            ; 8FD4
        bne     L8FDD                           ; 8FD6
        jsr     L9006                           ; 8FD8
        beq     L8FE2                           ; 8FDB
L8FDD:  ldy     $13                             ; 8FDD
        jsr     L9002                           ; 8FDF
L8FE2:  sta     $0C                             ; 8FE2
        stx     $0D                             ; 8FE4
        beq     L902B                           ; 8FE6
L8FE8:  ldx     $AD                             ; 8FE8
        lda     $AC                             ; 8FEA
        cpy     #$01                            ; 8FEC
        beq     L9006                           ; 8FEE
        lda     $0F                             ; 8FF0
        lsr     a                               ; 8FF2
        bcc     L9001                           ; 8FF3
        adc     #$08                            ; 8FF5
        ldx     $13                             ; 8FF7
        cpx     #$13                            ; 8FF9
        adc     #$00                            ; 8FFB
        cpx     #$15                            ; 8FFD
        adc     #$00                            ; 8FFF
L9001:  tay                                     ; 9001
L9002:  ldx     $0D                             ; 9002
        lda     $0C                             ; 9004
L9006:  clc                                     ; 9006
        adc     #$F0                            ; 9007
        bcc     L900C                           ; 9009
        inx                                     ; 900B
L900C:  dey                                     ; 900C
        bne     L9006                           ; 900D
        sta     $AC                             ; 900F
        stx     $AD                             ; 9011
        rts                                     ; 9013

; ----------------------------------------------------------------------------
L9014:  ldx     $10                             ; 9014
        lda     #$00                            ; 9016
        cpx     #$12                            ; 9018
        adc     #$00                            ; 901A
        cpx     #$19                            ; 901C
        adc     #$00                            ; 901E
        cpx     #$1F                            ; 9020
        adc     #$00                            ; 9022
        tax                                     ; 9024
        lda     L9042,x                         ; 9025
        sta     $13                             ; 9028
        rts                                     ; 902A

; ----------------------------------------------------------------------------
L902B:  jsr     L9014                           ; 902B
        ldx     $0F                             ; 902E
        bne     L903B                           ; 9030
        cmp     $12                             ; 9032
        lda     L9046,x                         ; 9034
        ldx     #$07                            ; 9037
        bcc     L903D                           ; 9039
L903B:  ldx     #$02                            ; 903B
L903D:  sta     $14                             ; 903D
        stx     $11                             ; 903F
        rts                                     ; 9041

; ----------------------------------------------------------------------------
L9042:  ora     $13,x                           ; 9042
        .byte   $12                             ; 9044
        .byte   $11                             ; 9045
L9046:  brk                                     ; 9046
        .byte   $07                             ; 9047
        .byte   $0E                             ; 9048
        .byte   $15                             ; 9049
L904A:  ora     ($02,x)                         ; 904A
        .byte   $03                             ; 904C
        .byte   $04                             ; 904D
        ora     $06                             ; 904E
        brk                                     ; 9050
        .byte   $02                             ; 9051
        .byte   $04                             ; 9052
        asl     $01                             ; 9053
        .byte   $03                             ; 9055
        ora     L0000                           ; 9056
        .byte   $03                             ; 9058
        asl     $02                             ; 9059
        ora     $01                             ; 905B
        .byte   $04                             ; 905D
        brk                                     ; 905E
        .byte   $04                             ; 905F
        ora     ($05,x)                         ; 9060
        .byte   $02                             ; 9062
        asl     $03                             ; 9063
        brk                                     ; 9065
L9066:  ldy     #$00                            ; 9066
        sty     $22                             ; 9068
        sty     $15                             ; 906A
        sty     $2C                             ; 906C
        iny                                     ; 906E
        sty     $23                             ; 906F
        lda     #$50                            ; 9071
        sta     $2E                             ; 9073
        ldy     #$BE                            ; 9075
        sty     $2D                             ; 9077
L9079:  ldy     $2C                             ; 9079
        jmp     L0100                           ; 907B

; ----------------------------------------------------------------------------
L907E:  iny                                     ; 907E
        sty     $2C                             ; 907F
        ldy     $2D                             ; 9081
        lda     $29                             ; 9083
        jsr     L90CD                           ; 9085
        lda     $2A                             ; 9088
        asl     $29                             ; 908A
        rol     a                               ; 908C
        asl     $29                             ; 908D
        rol     a                               ; 908F
        jsr     L90CD                           ; 9090
        lda     $2A                             ; 9093
        lsr     $2B                             ; 9095
        ror     a                               ; 9097
        lsr     $2B                             ; 9098
        ror     a                               ; 909A
        lsr     a                               ; 909B
        lsr     a                               ; 909C
        jsr     L90CD                           ; 909D
        lda     $2B                             ; 90A0
        jsr     L90CD                           ; 90A2
        sty     $2D                             ; 90A5
        dec     $2E                             ; 90A7
        bne     L9079                           ; 90A9
        ldx     $15                             ; 90AB
        lda     L90E0,x                         ; 90AD
        sta     ($22),y                         ; 90B0
        iny                                     ; 90B2
        sta     ($22),y                         ; 90B3
        lda     $0F                             ; 90B5
        sta     $01BB                           ; 90B7
        lda     $10                             ; 90BA
        sta     $01BC                           ; 90BC
        ldy     #$01                            ; 90BF
        sty     $23                             ; 90C1
        ldy     #$BB                            ; 90C3
        jsr     L8246                           ; 90C5
        inc     $23                             ; 90C8
        jmp     L8244                           ; 90CA

; ----------------------------------------------------------------------------
L90CD:  and     #$3F                            ; 90CD
        tax                                     ; 90CF
        eor     $15                             ; 90D0
        stx     $15                             ; 90D2
        tax                                     ; 90D4
        lda     L90E0,x                         ; 90D5
        sta     ($22),y                         ; 90D8
        iny                                     ; 90DA
        bne     L90DF                           ; 90DB
        inc     $23                             ; 90DD
L90DF:  rts                                     ; 90DF

; ----------------------------------------------------------------------------
L90E0:  eor     #$56                            ; 90E0
        .byte   $4B                             ; 90E2
        .byte   $5A                             ; 90E3
        sta     L9BAA,y                         ; 90E4
        lda     $5D4E                           ; 90E7
        .byte   $53                             ; 90EA
        adc     $9E                             ; 90EB
        .byte   $B2                             ; 90ED
        ldx     $B5                             ; 90EE
        adc     #$76                            ; 90F0
        .byte   $6B                             ; 90F2
        .byte   $7A                             ; 90F3
        lda     $BBCE,y                         ; 90F4
        .byte   $D3                             ; 90F7
        ror     $7392                           ; 90F8
        sta     $C9,x                           ; 90FB
        dec     $CB,x                           ; 90FD
        .byte   $DA                             ; 90FF
        lsr     a                               ; 9100
        eor     $5B4D,y                         ; 9101
        txs                                     ; 9104
        .byte   $AB                             ; 9105
        sta     $52AE,x                         ; 9106
        lsr     $6655,x                         ; 9109
        lda     $B3                             ; 910C
        lda     #$B6                            ; 910E
        ror     a                               ; 9110
        adc     $7B6D,y                         ; 9111
        tsx                                     ; 9114
        .byte   $D2                             ; 9115
        lda     $72D5,x                         ; 9116
        .byte   $93                             ; 9119
        adc     $96,x                           ; 911A
        dex                                     ; 911C
        cmp     $DBCD,y                         ; 911D
        lda     #$07                            ; 9120
        jsr     L037A                           ; 9122
        ldx     #$03                            ; 9125
L9127:  lda     $0700,x                         ; 9127
        sta     $C7,x                           ; 912A
        dex                                     ; 912C
        bpl     L9127                           ; 912D
        stx     $02AF                           ; 912F
        cli                                     ; 9132
        jsr     LD042                           ; 9133
        sei                                     ; 9136
        jsr     L0478                           ; 9137
        ldx     #$64                            ; 913A
L913C:  lda     $F574,x                         ; 913C
        sta     $02FF,x                         ; 913F
        dex                                     ; 9142
        bne     L913C                           ; 9143
        lda     #$60                            ; 9145
        sta     $0364                           ; 9147
L914A:  lda     #$01                            ; 914A
        sta     $0189                           ; 914C
        ldy     #$BB                            ; 914F
        jsr     L0164                           ; 9151
        lda     #$07                            ; 9154
        jsr     L037A                           ; 9156
        lda     $01BB                           ; 9159
        sta     $0F                             ; 915C
        lda     $01BC                           ; 915E
        beq     L9191                           ; 9161
        sta     $0E                             ; 9163
        cmp     $22                             ; 9165
        beq     L9172                           ; 9167
        lda     #$B0                            ; 9169
        sta     $04                             ; 916B
        cli                                     ; 916D
L916E:  lda     $04                             ; 916E
        bmi     L916E                           ; 9170
L9172:  sei                                     ; 9172
        lda     #$55                            ; 9173
        sta     $01BB                           ; 9175
        lda     #$D4                            ; 9178
        sta     $01BC                           ; 917A
        lda     #$AD                            ; 917D
        sta     $01BD                           ; 917F
        lda     $1C0C                           ; 9182
        ora     #$0E                            ; 9185
        sta     $1C0C                           ; 9187
        jsr     L0314                           ; 918A
        dec     $C7                             ; 918D
        bne     L914A                           ; 918F
L9191:  cli                                     ; 9191
        jsr     LD042                           ; 9192
        jmp     LC194                           ; 9195

; ----------------------------------------------------------------------------
        lda     #$01                            ; 9198
        sta     $80                             ; 919A
        lda     #$00                            ; 919C
        sta     $81                             ; 919E
L91A0:  lda     $81                             ; 91A0
        sta     $C1                             ; 91A2
        lda     $80                             ; 91A4
        sta     $C0                             ; 91A6
        jsr     L0550                           ; 91A8
L91AB:  jsr     L0548                           ; 91AB
        php                                     ; 91AE
        jsr     L051E                           ; 91AF
        plp                                     ; 91B2
        beq     L91A0                           ; 91B3
        dec     $C2                             ; 91B5
        bne     L91AB                           ; 91B7
        lda     $C1                             ; 91B9
        sta     $81                             ; 91BB
        lda     $C0                             ; 91BD
        sta     $80                             ; 91BF
        jsr     L0550                           ; 91C1
L91C4:  jsr     L0548                           ; 91C4
        lda     ($6D),y                         ; 91C7
        eor     $EFE9,x                         ; 91C9
        sta     ($6D),y                         ; 91CC
        ldy     $6F                             ; 91CE
        lda     ($6D),y                         ; 91D0
        sec                                     ; 91D2
        sbc     #$01                            ; 91D3
        sta     ($6D),y                         ; 91D5
        jsr     L051E                           ; 91D7
        dec     $C2                             ; 91DA
        bne     L91C4                           ; 91DC
        ldy     #$00                            ; 91DE
        sty     $0F                             ; 91E0
        jsr     L0380                           ; 91E2
        lda     #$CA                            ; 91E5
        jsr     L04F2                           ; 91E7
        lda     $C0                             ; 91EA
        jsr     L03B8                           ; 91EC
        lda     $C1                             ; 91EF
        jsr     L03B8                           ; 91F1
        ldy     #$13                            ; 91F4
        lda     $C9                             ; 91F6
        sta     ($6D),y                         ; 91F8
        iny                                     ; 91FA
        lda     $CA                             ; 91FB
        sta     ($6D),y                         ; 91FD
        iny                                     ; 91FF
        lda     $C8                             ; 9200
        sta     ($6D),y                         ; 9202
        iny                                     ; 9204
        lda     #$FF                            ; 9205
        sta     ($6D),y                         ; 9207
        ldy     #$1C                            ; 9209
        lda     $C7                             ; 920B
        sta     ($6D),y                         ; 920D
        jmp     L0380                           ; 920F

; ----------------------------------------------------------------------------
        pha                                     ; 9212
        ldy     $0261                           ; 9213
        sty     $0F                             ; 9216
        jsr     L0383                           ; 9218
        lda     #$07                            ; 921B
        sta     $6E                             ; 921D
        lda     $0267                           ; 921F
        sta     $6D                             ; 9222
        ldy     #$02                            ; 9224
        lda     $C1                             ; 9226
        sta     ($6D),y                         ; 9228
        dey                                     ; 922A
        lda     $C0                             ; 922B
        sta     ($6D),y                         ; 922D
        dey                                     ; 922F
        pla                                     ; 9230
        sta     ($6D),y                         ; 9231
        tya                                     ; 9233
        ldy     #$1D                            ; 9234
L9236:  sta     ($6D),y                         ; 9236
        dey                                     ; 9238
        cpy     #$13                            ; 9239
        bne     L9236                           ; 923B
        rts                                     ; 923D

; ----------------------------------------------------------------------------
        lda     $81                             ; 923E
        clc                                     ; 9240
        adc     #$02                            ; 9241
        cmp     $C3                             ; 9243
        bcc     L925A                           ; 9245
        and     #$01                            ; 9247
        eor     #$01                            ; 9249
        bne     L925A                           ; 924B
L924D:  inc     $80                             ; 924D
        lda     $80                             ; 924F
        cmp     #$12                            ; 9251
        beq     L924D                           ; 9253
        jsr     L0554                           ; 9255
        lda     #$00                            ; 9258
L925A:  sta     $81                             ; 925A
        cmp     #$24                            ; 925C
        bcc     L9279                           ; 925E
        jsr     L03B6                           ; 9260
        lda     #$72                            ; 9263
        jmp     LC1C8                           ; 9265

; ----------------------------------------------------------------------------
        lda     $80                             ; 9268
        asl     a                               ; 926A
        asl     a                               ; 926B
        tay                                     ; 926C
        jmp     LEFD2                           ; 926D

; ----------------------------------------------------------------------------
        ldx     $C7                             ; 9270
        stx     $C2                             ; 9272
        jsr     LF24B                           ; 9274
        sta     $C3                             ; 9277
L9279:  rts                                     ; 9279

; ----------------------------------------------------------------------------
        cli                                     ; 927A
        jsr     LD042                           ; 927B
        lda     #$82                            ; 927E
        ldx     #$12                            ; 9280
        ldy     #$09                            ; 9282
        stx     $C0                             ; 9284
        sty     $C1                             ; 9286
        jsr     L04F2                           ; 9288
L928B:  jsr     L0380                           ; 928B
        jsr     L036C                           ; 928E
        sta     $0F                             ; 9291
        beq     L929C                           ; 9293
        lda     #$07                            ; 9295
        jsr     L037A                           ; 9297
        bne     L928B                           ; 929A
L929C:  jmp     L0471                           ; 929C

; ----------------------------------------------------------------------------
        lda     #$08                            ; 929F
        sta     $1800                           ; 92A1
        lda     #$0A                            ; 92A4
        sta     $022A                           ; 92A6
        jsr     LC1EE                           ; 92A9
        jsr     LC398                           ; 92AC
        jsr     LC320                           ; 92AF
        jsr     LC3CA                           ; 92B2
        lda     #$00                            ; 92B5
        sta     $86                             ; 92B7
        jsr     LC49D                           ; 92B9
        bmi     L9327                           ; 92BC
L92BE:  ldy     #$00                            ; 92BE
        lda     ($94),y                         ; 92C0
        and     #$0F                            ; 92C2
        cmp     #$0A                            ; 92C4
        beq     L92CB                           ; 92C6
        jmp     LC835                           ; 92C8

; ----------------------------------------------------------------------------
L92CB:  jsr     LC8B6                           ; 92CB
        ldy     #$01                            ; 92CE
        inc     $86                             ; 92D0
        lda     ($94),y                         ; 92D2
        sta     $80                             ; 92D4
        iny                                     ; 92D6
        lda     ($94),y                         ; 92D7
        sta     $81                             ; 92D9
        ldy     #$1C                            ; 92DB
        lda     ($94),y                         ; 92DD
        sta     $C0                             ; 92DF
L92E1:  lda     $80                             ; 92E1
        jsr     LF24B                           ; 92E3
        sta     $C1                             ; 92E6
L92E8:  lda     $80                             ; 92E8
        asl     a                               ; 92EA
        asl     a                               ; 92EB
        tay                                     ; 92EC
        jsr     LEFD2                           ; 92ED
        jsr     LEF62                           ; 92F0
        dec     $C0                             ; 92F3
        beq     L9316                           ; 92F5
        lda     $81                             ; 92F7
        clc                                     ; 92F9
        adc     #$02                            ; 92FA
        cmp     $C1                             ; 92FC
        bcc     L9310                           ; 92FE
        and     #$01                            ; 9300
        eor     #$01                            ; 9302
        bne     L9310                           ; 9304
L9306:  inc     $80                             ; 9306
        lda     $80                             ; 9308
        cmp     #$12                            ; 930A
        beq     L9306                           ; 930C
        lda     #$00                            ; 930E
L9310:  sta     $81                             ; 9310
        beq     L92E1                           ; 9312
        bne     L92E8                           ; 9314
L9316:  lda     #$90                            ; 9316
        ldx     #$04                            ; 9318
        stx     $F9                             ; 931A
        jsr     LD57D                           ; 931C
        jsr     LD599                           ; 931F
        jsr     LC48B                           ; 9322
        bpl     L92BE                           ; 9325
L9327:  jmp     LC872                           ; 9327

; ----------------------------------------------------------------------------
L932A:  jsr     L80C9                           ; 932A
        bcs     L935B                           ; 932D
        lda     #$44                            ; 932F
        ldx     #$30                            ; 9331
        jsr     L88D7                           ; 9333
        jsr     LFFAE                           ; 9336
        lda     #$06                            ; 9339
        ldx     #$F8                            ; 933B
        ldy     #$DF                            ; 933D
        jsr     LFFBD                           ; 933F
        jsr     LF68F                           ; 9342
        lda     #$61                            ; 9345
        jsr     L8C31                           ; 9347
        jsr     L8C45                           ; 934A
        jsr     L82AD                           ; 934D
        bcs     L935B                           ; 9350
        jsr     LF642                           ; 9352
        jsr     L807A                           ; 9355
        and     $1880,y                         ; 9358
L935B:  rts                                     ; 935B

; ----------------------------------------------------------------------------
        rts                                     ; 935C

; ----------------------------------------------------------------------------
        lda     #$08                            ; 935D
        sta     $1800                           ; 935F
        lda     #$7A                            ; 9362
        sta     $1802                           ; 9364
        lda     #$0A                            ; 9367
        sta     $022A                           ; 9369
        jsr     LC1EE                           ; 936C
        jsr     LC398                           ; 936F
        jsr     LC320                           ; 9372
        jsr     LC3CA                           ; 9375
        jsr     LC49D                           ; 9378
        jsr     LC194                           ; 937B
        jsr     L03A1                           ; 937E
        ldy     #$1F                            ; 9381
L9383:  lda     ($94),y                         ; 9383
        jsr     L03B8                           ; 9385
        dey                                     ; 9388
        dey                                     ; 9389
        bpl     L9383                           ; 938A
        ldy     #$02                            ; 938C
        lda     ($94),y                         ; 938E
        sta     $0F                             ; 9390
        dey                                     ; 9392
        lda     ($94),y                         ; 9393
        sta     $0E                             ; 9395
        sty     $1C                             ; 9397
        dey                                     ; 9399
        lda     ($94),y                         ; 939A
        cmp     #$82                            ; 939C
        php                                     ; 939E
        ldy     #$1C                            ; 939F
        lda     ($94),y                         ; 93A1
        sta     $8C                             ; 93A3
        iny                                     ; 93A5
        lda     ($94),y                         ; 93A6
        sta     $8D                             ; 93A8
        ldx     #$0C                            ; 93AA
L93AC:  lda     $0364,x                         ; 93AC
        sta     $01,x                           ; 93AF
        dex                                     ; 93B1
        bpl     L93AC                           ; 93B2
        cli                                     ; 93B4
L93B5:  lda     $01                             ; 93B5
        ora     $02                             ; 93B7
        ora     $03                             ; 93B9
        bmi     L93B5                           ; 93BB
        jmp     L0403                           ; 93BD

; ----------------------------------------------------------------------------
        .byte   $80                             ; 93C0
        .byte   $80                             ; 93C1
        .byte   $80                             ; 93C2
        brk                                     ; 93C3
        brk                                     ; 93C4
        brk                                     ; 93C5
        brk                                     ; 93C6
        .byte   $12                             ; 93C7
        asl     $1112                           ; 93C8
        .byte   $12                             ; 93CB
        .byte   $03                             ; 93CC
        tsx                                     ; 93CD
        stx     $033D                           ; 93CE
        dey                                     ; 93D1
        sty     $02AF                           ; 93D2
        iny                                     ; 93D5
        sty     $11                             ; 93D6
        iny                                     ; 93D8
        sty     $1C                             ; 93D9
        lda     #$20                            ; 93DB
        sta     $1C07                           ; 93DD
        jsr     LC100                           ; 93E0
        sei                                     ; 93E3
        ldx     $0205                           ; 93E4
        lda     #$04                            ; 93E7
        sta     $0189                           ; 93E9
L93EC:  jsr     L0162                           ; 93EC
        inc     $0189                           ; 93EF
        dex                                     ; 93F2
        bne     L93EC                           ; 93F3
        lda     $0208                           ; 93F5
        sta     $03A7                           ; 93F8
        jmp     (L0206)                         ; 93FB

; ----------------------------------------------------------------------------
        jsr     L05BC                           ; 93FE
L9401:  jsr     L036C                           ; 9401
        bmi     L9412                           ; 9404
        sta     $026C                           ; 9406
        ldx     #$45                            ; 9409
        txs                                     ; 940B
        jsr     L03AC                           ; 940C
        jmp     LC194                           ; 940F

; ----------------------------------------------------------------------------
L9412:  tax                                     ; 9412
        jsr     L0371                           ; 9413
        sta     $0E                             ; 9416
        sta     $08                             ; 9418
        jsr     L0371                           ; 941A
        sta     $09                             ; 941D
        sta     $0F                             ; 941F
        txa                                     ; 9421
        cmp     #$E0                            ; 9422
        bne     L942D                           ; 9424
        ldx     #$01                            ; 9426
        jsr     L0387                           ; 9428
        bcc     L9401                           ; 942B
L942D:  cmp     #$80                            ; 942D
        bne     L9434                           ; 942F
        jmp     L060D                           ; 9431

; ----------------------------------------------------------------------------
L9434:  lda     #$B0                            ; 9434
        jmp     L05AD                           ; 9436

; ----------------------------------------------------------------------------
        ldy     #$00                            ; 9439
        sty     $0189                           ; 943B
        dey                                     ; 943E
        jsr     L0164                           ; 943F
        lda     $FF                             ; 9442
        sty     $FF                             ; 9444
        rts                                     ; 9446

; ----------------------------------------------------------------------------
        sta     $0189                           ; 9447
        jmp     L0162                           ; 944A

; ----------------------------------------------------------------------------
        lda     #$90                            ; 944D
        bit     L80A9                           ; 944F
        ldx     #$04                            ; 9452
        stx     $F9                             ; 9454
        pha                                     ; 9456
        lda     $11                             ; 9457
        bne     L9460                           ; 9459
        lda     #$B0                            ; 945B
        jsr     L0396                           ; 945D
L9460:  pla                                     ; 9460
        sta     $11                             ; 9461
        sei                                     ; 9463
        jsr     LD57D                           ; 9464
        jsr     L03AC                           ; 9467
        cli                                     ; 946A
        jsr     LD599                           ; 946B
        sei                                     ; 946E
        lda     $1801                           ; 946F
        and     #$DF                            ; 9472
L9474:  sta     $1801                           ; 9474
        clc                                     ; 9477
        rts                                     ; 9478

; ----------------------------------------------------------------------------
        lda     #$20                            ; 9479
        ora     $1801                           ; 947B
        bne     L9474                           ; 947E
        lda     #$00                            ; 9480
        bit     $FFA9                           ; 9482
        sty     $10                             ; 9485
        tay                                     ; 9487
        and     #$0F                            ; 9488
        tax                                     ; 948A
        tya                                     ; 948B
        lsr     a                               ; 948C
        lsr     a                               ; 948D
        lsr     a                               ; 948E
        lsr     a                               ; 948F
        tay                                     ; 9490
        lda     $03EF,x                         ; 9491
        ldx     #$00                            ; 9494
        stx     $1800                           ; 9496
L9499:  ldx     $1800                           ; 9499
        bne     L9499                           ; 949C
        sta     $1800                           ; 949E
        asl     a                               ; 94A1
        and     #$0F                            ; 94A2
        sta     $1800                           ; 94A4
        lda     $03EF,y                         ; 94A7
        sta     $1800                           ; 94AA
        asl     a                               ; 94AD
        and     #$0F                            ; 94AE
        sta     $1800                           ; 94B0
        ldy     $10                             ; 94B3
        lda     #$08                            ; 94B5
        iny                                     ; 94B7
        sta     $1800                           ; 94B8
        rts                                     ; 94BB

; ----------------------------------------------------------------------------
        .byte   $0F                             ; 94BC
        .byte   $07                             ; 94BD
        ora     $0B05                           ; 94BE
        .byte   $03                             ; 94C1
        ora     #$01                            ; 94C2
        asl     $0C06                           ; 94C4
        .byte   $04                             ; 94C7
        asl     a                               ; 94C8
        .byte   $02                             ; 94C9
        php                                     ; 94CA
        brk                                     ; 94CB
        jsr     L03A1                           ; 94CC
        ldx     $43                             ; 94CF
        stx     $C3                             ; 94D1
        lda     #$FF                            ; 94D3
L94D5:  sta     $07DF,x                         ; 94D5
        dex                                     ; 94D8
        bne     L94D5                           ; 94D9
        stx     $C2                             ; 94DB
        lda     $43                             ; 94DD
        jsr     L03B8                           ; 94DF
L94E2:  dec     $C2                             ; 94E2
        bmi     L94E9                           ; 94E4
L94E6:  jmp     L05A7                           ; 94E6

; ----------------------------------------------------------------------------
L94E9:  ldx     #$FF                            ; 94E9
        txs                                     ; 94EB
L94EC:  dex                                     ; 94EC
        beq     L94E6                           ; 94ED
        jsr     LF556                           ; 94EF
L94F2:  bvc     L94F2                           ; 94F2
        clv                                     ; 94F4
        lda     $1C01                           ; 94F5
        cmp     $24                             ; 94F8
        bne     L94EC                           ; 94FA
L94FC:  bvc     L94FC                           ; 94FC
        clv                                     ; 94FE
        lda     $1C01                           ; 94FF
        iny                                     ; 9502
        sta     $0700,y                         ; 9503
        cpy     #$03                            ; 9506
        bne     L94FC                           ; 9508
        asl     a                               ; 950A
        tax                                     ; 950B
        lda     $0702                           ; 950C
        and     #$0F                            ; 950F
        rol     a                               ; 9511
        tay                                     ; 9512
        txa                                     ; 9513
        lsr     a                               ; 9514
        lsr     a                               ; 9515
        lsr     a                               ; 9516
        tax                                     ; 9517
        lda     $F8C0,x                         ; 9518
        ora     $F8A0,y                         ; 951B
        tax                                     ; 951E
        stx     $54                             ; 951F
        cpx     $43                             ; 9521
        bcs     L94E2                           ; 9523
        lda     $07E0,x                         ; 9525
        bpl     L94E2                           ; 9528
        txa                                     ; 952A
        sta     $07E0,x                         ; 952B
        jsr     LF556                           ; 952E
        ldy     #$40                            ; 9531
L9533:  bvc     L9533                           ; 9533
        clv                                     ; 9535
        lda     $1C01                           ; 9536
        lsr     a                               ; 9539
        sta     $0741,y                         ; 953A
L953D:  bvc     L953D                           ; 953D
        clv                                     ; 953F
        lda     $1C01                           ; 9540
        ror     a                               ; 9543
        sta     $0700,y                         ; 9544
        and     #$1F                            ; 9547
        sta     $063D,y                         ; 9549
L954C:  bvc     L954C                           ; 954C
        clv                                     ; 954E
        lda     $1C01                           ; 954F
        tax                                     ; 9552
        ror     a                               ; 9553
        lsr     a                               ; 9554
        lsr     a                               ; 9555
        lsr     a                               ; 9556
        sta     $0782,y                         ; 9557
L955A:  bvc     L955A                           ; 955A
        clv                                     ; 955C
        lda     $1C01                           ; 955D
        sta     $067E,y                         ; 9560
        asl     a                               ; 9563
        txa                                     ; 9564
        rol     a                               ; 9565
        and     #$1F                            ; 9566
        sta     $06BF,y                         ; 9568
L956B:  bvc     L956B                           ; 956B
        clv                                     ; 956D
        lda     $1C01                           ; 956E
        pha                                     ; 9571
        and     #$1F                            ; 9572
        sta     $05BF,y                         ; 9574
        dey                                     ; 9577
        bpl     L9533                           ; 9578
        ldx     #$FF                            ; 957A
        txs                                     ; 957C
        ldx     #$40                            ; 957D
L957F:  lda     $0741,x                         ; 957F
        lsr     a                               ; 9582
        ror     $0700,x                         ; 9583
        lsr     a                               ; 9586
        sta     $0741,x                         ; 9587
        lda     $0700,x                         ; 958A
        ror     a                               ; 958D
        lsr     a                               ; 958E
        lsr     a                               ; 958F
        lsr     a                               ; 9590
        sta     $0700,x                         ; 9591
        lda     $067E,x                         ; 9594
        lsr     a                               ; 9597
        ror     $01BF,x                         ; 9598
        lsr     a                               ; 959B
        and     #$1F                            ; 959C
        sta     $067E,x                         ; 959E
        lda     $01BF,x                         ; 95A1
        ror     a                               ; 95A4
        lsr     a                               ; 95A5
        lsr     a                               ; 95A6
        lsr     a                               ; 95A7
        pha                                     ; 95A8
        dex                                     ; 95A9
        bpl     L957F                           ; 95AA
        lda     $54                             ; 95AC
        jsr     L03B8                           ; 95AE
L95B1:  lda     $1800                           ; 95B1
        lsr     a                               ; 95B4
        bcs     L95B1                           ; 95B5
        lda     #$00                            ; 95B7
        sta     $1800                           ; 95B9
        nop                                     ; 95BC
        nop                                     ; 95BD
        lda     #$08                            ; 95BE
        sta     $1800                           ; 95C0
        bit     $80                             ; 95C3
        lda     #$00                            ; 95C5
        sta     $1800                           ; 95C7
        nop                                     ; 95CA
        lda     #$08                            ; 95CB
        sta     $1800                           ; 95CD
        ldx     #$3F                            ; 95D0
        lda     #$00                            ; 95D2
        sta     $1800                           ; 95D4
        ldy     $0783,x                         ; 95D7
        lda     $0618,y                         ; 95DA
        sta     $1800                           ; 95DD
        asl     a                               ; 95E0
        and     #$0F                            ; 95E1
        sta     $1800                           ; 95E3
        ldy     $063E,x                         ; 95E6
        lda     $0618,y                         ; 95E9
        sta     $1800                           ; 95EC
        asl     a                               ; 95EF
        and     #$0F                            ; 95F0
        sta     $1800                           ; 95F2
        ldy     $067F,x                         ; 95F5
        lda     $0618,y                         ; 95F8
        sta     $1800                           ; 95FB
        asl     a                               ; 95FE
        and     #$0F                            ; 95FF
        sta     $1800                           ; 9601
        ldy     $06C0,x                         ; 9604
        lda     $0618,y                         ; 9607
        sta     $1800                           ; 960A
        asl     a                               ; 960D
        and     #$0F                            ; 960E
        sta     $1800                           ; 9610
        ldy     L05C0,x                         ; 9613
        lda     $0618,y                         ; 9616
        sta     $1800                           ; 9619
        asl     a                               ; 961C
        and     #$0F                            ; 961D
        sta     $1800                           ; 961F
        ldy     $01C0,x                         ; 9622
        lda     $0618,y                         ; 9625
        sta     $1800                           ; 9628
        asl     a                               ; 962B
        and     #$0F                            ; 962C
        sta     $1800                           ; 962E
        ldy     $0700,x                         ; 9631
        lda     $0618,y                         ; 9634
        sta     $1800                           ; 9637
        asl     a                               ; 963A
        and     #$0F                            ; 963B
        sta     $1800                           ; 963D
        ldy     $0741,x                         ; 9640
        lda     $0618,y                         ; 9643
        sta     $1800                           ; 9646
        asl     a                               ; 9649
        and     #$0F                            ; 964A
        sta     $1800                           ; 964C
        lda     #$08                            ; 964F
        dex                                     ; 9651
        bmi     L965A                           ; 9652
        sta     $1800                           ; 9654
        jmp     L0506                           ; 9657

; ----------------------------------------------------------------------------
L965A:  sta     $1800                           ; 965A
        ldx     $0782                           ; 965D
        lda     $F8C0,x                         ; 9660
        ldx     $063D                           ; 9663
        ora     $F8A0,x                         ; 9666
        jsr     L03B8                           ; 9669
        dec     $C3                             ; 966C
        beq     L9673                           ; 966E
        jmp     L041D                           ; 9670

; ----------------------------------------------------------------------------
L9673:  jsr     L03B6                           ; 9673
        jmp     LF418                           ; 9676

; ----------------------------------------------------------------------------
        jsr     L0385                           ; 9679
        jsr     L036C                           ; 967C
        sta     $8C                             ; 967F
        lda     #$00                            ; 9681
        sta     L0206                           ; 9683
        beq     L96CC                           ; 9686
        ldx     #$3C                            ; 9688
L968A:  lda     $05C8,x                         ; 968A
        sta     L0600,x                         ; 968D
        dex                                     ; 9690
        bpl     L968A                           ; 9691
        rts                                     ; 9693

; ----------------------------------------------------------------------------
        inc     $0207                           ; 9694
        jsr     L036C                           ; 9697
        sta     $8D                             ; 969A
        ldx     #$03                            ; 969C
        jmp     L031A                           ; 969E

; ----------------------------------------------------------------------------
        jsr     L0383                           ; 96A1
        jsr     L03B3                           ; 96A4
        ldy     #$00                            ; 96A7
L96A9:  lda     $0700,y                         ; 96A9
        jsr     L03B8                           ; 96AC
        bne     L96A9                           ; 96AF
        jmp     L0334                           ; 96B1

; ----------------------------------------------------------------------------
        .byte   $FF                             ; 96B4
        asl     $070F                           ; 96B5
        .byte   $FF                             ; 96B8
        asl     a                               ; 96B9
        .byte   $0B                             ; 96BA
        .byte   $03                             ; 96BB
        .byte   $FF                             ; 96BC
        .byte   $FF                             ; 96BD
        ora     $FF05                           ; 96BE
        brk                                     ; 96C1
        ora     #$01                            ; 96C2
        .byte   $FF                             ; 96C4
        asl     $0C                             ; 96C5
        .byte   $04                             ; 96C7
        .byte   $FF                             ; 96C8
        .byte   $02                             ; 96C9
        php                                     ; 96CA
        .byte   $FF                             ; 96CB
L96CC:  jmp     L0456                           ; 96CC

; ----------------------------------------------------------------------------
        lda     #$B0                            ; 96CF
        jsr     L0385                           ; 96D1
        plp                                     ; 96D4
        bne     L96CC                           ; 96D5
        lda     $0E                             ; 96D7
        sta     $18                             ; 96D9
        lda     $0F                             ; 96DB
        sta     $19                             ; 96DD
        lda     $1C07                           ; 96DF
        ldy     #$01                            ; 96E2
        sty     $1C05                           ; 96E4
        sta     $1C07                           ; 96E7
        lda     $18                             ; 96EA
        ldx     $19                             ; 96EC
L96EE:  sta     $0E                             ; 96EE
        stx     $0F                             ; 96F0
        jsr     L0383                           ; 96F2
        ldy     #$FF                            ; 96F5
        lda     $0700                           ; 96F7
        bne     L96FF                           ; 96FA
        ldy     $0701                           ; 96FC
L96FF:  dey                                     ; 96FF
        sty     $C0                             ; 9700
        tya                                     ; 9702
        jsr     L03B8                           ; 9703
        ldy     #$02                            ; 9706
L9708:  lda     $0700,y                         ; 9708
        jsr     L03B8                           ; 970B
        dec     $C0                             ; 970E
        bne     L9708                           ; 9710
        ldx     $0701                           ; 9712
        lda     $0700                           ; 9715
        bne     L96EE                           ; 9718
        jsr     L03B8                           ; 971A
        jsr     L03AC                           ; 971D
        cli                                     ; 9720
        rts                                     ; 9721

; ----------------------------------------------------------------------------
        jsr     L06C4                           ; 9722
        jsr     L05C0                           ; 9725
        lda     #$00                            ; 9728
        sta     $1800                           ; 972A
        nop                                     ; 972D
        nop                                     ; 972E
        lda     #$08                            ; 972F
        sta     $1800                           ; 9731
        bit     $80                             ; 9734
        lda     #$00                            ; 9736
        sta     $1800                           ; 9738
        nop                                     ; 973B
        lda     #$08                            ; 973C
        sta     $1800                           ; 973E
        ldy     #$50                            ; 9741
L9743:  lda     #$00                            ; 9743
        sta     $1800                           ; 9745
        ldx     $0146,y                         ; 9748
        stx     $1800                           ; 974B
        lda     $0674,x                         ; 974E
        sta     $1800                           ; 9751
        asl     a                               ; 9754
        and     #$0F                            ; 9755
        sta     $1800                           ; 9757
        ldx     $0700,y                         ; 975A
        stx     $1800                           ; 975D
        lda     $0674,x                         ; 9760
        sta     $1800                           ; 9763
        asl     a                               ; 9766
        and     #$0F                            ; 9767
        sta     $1800                           ; 9769
        ldx     $0751,y                         ; 976C
        stx     $1800                           ; 976F
        .byte   $BD                             ; 9772
        .byte   $74                             ; 9773
L9774:  asl     $8D                             ; 9774
        brk                                     ; 9776
        clc                                     ; 9777
        asl     a                               ; 9778
        and     #$0F                            ; 9779
        sta     $1800                           ; 977B
        ldx     $07A2,y                         ; 977E
        stx     $1800                           ; 9781
        lda     $0674,x                         ; 9784
        sta     $1800                           ; 9787
        asl     a                               ; 978A
        and     #$0F                            ; 978B
        sta     $1800                           ; 978D
        lda     #$08                            ; 9790
        sta     $1800                           ; 9792
        dey                                     ; 9795
        bpl     L9743                           ; 9796
        lda     $0196                           ; 9798
        bne     L97BC                           ; 979B
        lda     $0F                             ; 979D
        clc                                     ; 979F
        adc     #$02                            ; 97A0
        cmp     $15                             ; 97A2
        bcc     L97AC                           ; 97A4
        and     #$01                            ; 97A6
        eor     #$01                            ; 97A8
        beq     L97C2                           ; 97AA
L97AC:  sta     $0F                             ; 97AC
        lda     $8C                             ; 97AE
        bne     L97B4                           ; 97B0
        dec     $8D                             ; 97B2
L97B4:  dec     $8C                             ; 97B4
        lda     $8C                             ; 97B6
        ora     $8D                             ; 97B8
        bne     L97BF                           ; 97BA
L97BC:  jmp     LEB4B                           ; 97BC

; ----------------------------------------------------------------------------
L97BF:  jmp     L0459                           ; 97BF

; ----------------------------------------------------------------------------
L97C2:  ldx     #$02                            ; 97C2
L97C4:  lda     $1C00                           ; 97C4
        sec                                     ; 97C7
        rol     a                               ; 97C8
        and     #$03                            ; 97C9
        eor     $1C00                           ; 97CB
        sta     $1C00                           ; 97CE
        ldy     #$0A                            ; 97D1
L97D3:  lda     #$C7                            ; 97D3
        sec                                     ; 97D5
L97D6:  sbc     #$01                            ; 97D6
        bcs     L97D6                           ; 97D8
        dey                                     ; 97DA
        bne     L97D3                           ; 97DB
        dex                                     ; 97DD
        bne     L97C4                           ; 97DE
        inc     $0E                             ; 97E0
        inc     $22                             ; 97E2
        lda     $0E                             ; 97E4
        cmp     #$12                            ; 97E6
        beq     L97C2                           ; 97E8
        jsr     L06C4                           ; 97EA
        lda     #$00                            ; 97ED
        beq     L97AC                           ; 97EF
        ora     $13,x                           ; 97F1
        .byte   $12                             ; 97F3
        ora     ($60),y                         ; 97F4
        rti                                     ; 97F6

; ----------------------------------------------------------------------------
        jsr     L0000                           ; 97F7
        ora     ($02,x)                         ; 97FA
        .byte   $FF                             ; 97FC
        .byte   $03                             ; 97FD
        .byte   $04                             ; 97FE
        .byte   $FF                             ; 97FF
        .byte   $FF                             ; 9800
        .byte   $FF                             ; 9801
        ora     $06                             ; 9802
        .byte   $FF                             ; 9804
        .byte   $07                             ; 9805
        php                                     ; 9806
        .byte   $FF                             ; 9807
        .byte   $FF                             ; 9808
        ora     #$0A                            ; 9809
        .byte   $0B                             ; 980B
        .byte   $FF                             ; 980C
        .byte   $0C                             ; 980D
        ora     LFFFF                           ; 980E
        .byte   $FF                             ; 9811
        .byte   $FF                             ; 9812
        .byte   $FF                             ; 9813
        .byte   $FF                             ; 9814
        asl     $FF0F                           ; 9815
        .byte   $FF                             ; 9818
        jsr     L2221                           ; 9819
        .byte   $FF                             ; 981C
        .byte   $23                             ; 981D
        bit     $FF                             ; 981E
        .byte   $FF                             ; 9820
        .byte   $FF                             ; 9821
        and     $26                             ; 9822
        .byte   $FF                             ; 9824
        .byte   $27                             ; 9825
        plp                                     ; 9826
        .byte   $FF                             ; 9827
        .byte   $FF                             ; 9828
        and     #$2A                            ; 9829
        .byte   $2B                             ; 982B
        cpx     #$1F                            ; 982C
        adc     #$00                            ; 982E
        tay                                     ; 9830
        lda     $1C00                           ; 9831
        and     #$9F                            ; 9834
        ora     $0529,y                         ; 9836
        sta     $1C00                           ; 9839
        lda     $0525,y                         ; 983C
        sta     $15                             ; 983F
        rts                                     ; 9841

; ----------------------------------------------------------------------------
        bit     $FF2D                           ; 9842
        rol     $FF2F                           ; 9845
        .byte   $FF                             ; 9848
        rti                                     ; 9849

; ----------------------------------------------------------------------------
        eor     ($42,x)                         ; 984A
        .byte   $FF                             ; 984C
        .byte   $43                             ; 984D
        .byte   $44                             ; 984E
        .byte   $FF                             ; 984F
        .byte   $FF                             ; 9850
        .byte   $FF                             ; 9851
        .byte   $FF                             ; 9852
        .byte   $FF                             ; 9853
        .byte   $FF                             ; 9854
        eor     $46                             ; 9855
        .byte   $FF                             ; 9857
        .byte   $FF                             ; 9858
        .byte   $47                             ; 9859
        pha                                     ; 985A
        eor     #$FF                            ; 985B
        lsr     a                               ; 985D
        .byte   $4B                             ; 985E
        .byte   $FF                             ; 985F
        .byte   $FF                             ; 9860
        .byte   $FF                             ; 9861
        jmp     LFF4D                           ; 9862

; ----------------------------------------------------------------------------
        lsr     $FF4F                           ; 9865
        .byte   $FF                             ; 9868
        rts                                     ; 9869

; ----------------------------------------------------------------------------
        adc     ($62,x)                         ; 986A
        .byte   $FF                             ; 986C
        .byte   $63                             ; 986D
        .byte   $FF                             ; 986E
        .byte   $FF                             ; 986F
        .byte   $FF                             ; 9870
        .byte   $FF                             ; 9871
        .byte   $FF                             ; 9872
        .byte   $FF                             ; 9873
        .byte   $FF                             ; 9874
        .byte   $FF                             ; 9875
        .byte   $FF                             ; 9876
        .byte   $FF                             ; 9877
        .byte   $FF                             ; 9878
        .byte   $64                             ; 9879
        adc     $66                             ; 987A
        .byte   $FF                             ; 987C
        .byte   $67                             ; 987D
        pla                                     ; 987E
        .byte   $FF                             ; 987F
        .byte   $FF                             ; 9880
        .byte   $FF                             ; 9881
        adc     #$6A                            ; 9882
        .byte   $FF                             ; 9884
        .byte   $6B                             ; 9885
        .byte   $6C,$FF,$FF                     ; 9886 jmp ($FFFF) - data, not code

; ----------------------------------------------------------------------------
        adc     $6F6E                           ; 9889
        lda     $1C0C                           ; 988C
        ora     #$0E                            ; 988F
        sta     $1C0C                           ; 9891
        lda     #$03                            ; 9894
        sta     $8F                             ; 9896
L9898:  jsr     L0639                           ; 9898
        bcs     L98EE                           ; 989B
        ldx     #$03                            ; 989D
L989F:  bvc     L989F                           ; 989F
        clv                                     ; 98A1
        lda     $1C01                           ; 98A2
        lda     #$00                            ; 98A5
        dex                                     ; 98A7
        bne     L989F                           ; 98A8
        ldy     #$4F                            ; 98AA
L98AC:  bvc     L98AC                           ; 98AC
        clv                                     ; 98AE
        ldx     $1C01                           ; 98AF
        eor     $04E4,x                         ; 98B2
        sta     $0146,y                         ; 98B5
L98B8:  bvc     L98B8                           ; 98B8
        clv                                     ; 98BA
        ldx     $1C01                           ; 98BB
        eor     $04E4,x                         ; 98BE
        sta     $0700,y                         ; 98C1
L98C4:  bvc     L98C4                           ; 98C4
        clv                                     ; 98C6
        ldx     $1C01                           ; 98C7
        eor     $04E4,x                         ; 98CA
        sta     $0751,y                         ; 98CD
L98D0:  bvc     L98D0                           ; 98D0
        clv                                     ; 98D2
        ldx     $1C01                           ; 98D3
        eor     $04E4,x                         ; 98D6
        sta     $07A2,y                         ; 98D9
        dey                                     ; 98DC
        bpl     L98AC                           ; 98DD
L98DF:  bvc     L98DF                           ; 98DF
        clv                                     ; 98E1
        ldx     $1C01                           ; 98E2
        eor     $04E4,x                         ; 98E5
        beq     L98F0                           ; 98E8
        dec     $8F                             ; 98EA
        bpl     L9898                           ; 98EC
L98EE:  lda     #$6F                            ; 98EE
L98F0:  sta     $0196                           ; 98F0
        sta     $0750                           ; 98F3
        sta     $07A1                           ; 98F6
        sta     $07F2                           ; 98F9
        lda     $1C0C                           ; 98FC
        and     #$FD                            ; 98FF
        sta     $1C0C                           ; 9901
        rts                                     ; 9904

; ----------------------------------------------------------------------------
        lda     #$07                            ; 9905
        sta     $31                             ; 9907
L9909:  jsr     L0684                           ; 9909
L990C:  bvc     L990C                           ; 990C
        clv                                     ; 990E
        lda     $1C01                           ; 990F
        cmp     $24                             ; 9912
        bne     L9909                           ; 9914
L9916:  bvc     L9916                           ; 9916
        clv                                     ; 9918
        lda     $1C01                           ; 9919
        iny                                     ; 991C
        sta     ($30),y                         ; 991D
        cpy     #$03                            ; 991F
        bne     L9916                           ; 9921
        asl     a                               ; 9923
        tax                                     ; 9924
        lda     $0702                           ; 9925
        and     #$0F                            ; 9928
        rol     a                               ; 992A
        tay                                     ; 992B
        txa                                     ; 992C
        lsr     a                               ; 992D
        lsr     a                               ; 992E
        lsr     a                               ; 992F
        tax                                     ; 9930
        lda     $F8C0,x                         ; 9931
        ora     $F8A0,y                         ; 9934
        tax                                     ; 9937
        stx     $54                             ; 9938
        cpx     $0F                             ; 993A
        bne     L9909                           ; 993C
        beq     L9950                           ; 993E
        brk                                     ; 9940
        ora     (L0000,x)                       ; 9941
        ora     ($02,x)                         ; 9943
        .byte   $03                             ; 9945
        .byte   $02                             ; 9946
        .byte   $03                             ; 9947
        brk                                     ; 9948
        ora     (L0000,x)                       ; 9949
        ora     ($02,x)                         ; 994B
        .byte   $03                             ; 994D
        .byte   $02                             ; 994E
        .byte   $03                             ; 994F
L9950:  ldx     #$64                            ; 9950
L9952:  lda     $1C00                           ; 9952
        bpl     L9970                           ; 9955
        dey                                     ; 9957
        bne     L9952                           ; 9958
        dex                                     ; 995A
        bne     L9952                           ; 995B
        sec                                     ; 995D
        rts                                     ; 995E

; ----------------------------------------------------------------------------
        .byte   $04                             ; 995F
        .byte   $04                             ; 9960
        ora     $04                             ; 9961
        ora     $06                             ; 9963
        .byte   $07                             ; 9965
        asl     $07                             ; 9966
        .byte   $04                             ; 9968
        ora     $04                             ; 9969
        ora     $06                             ; 996B
        .byte   $07                             ; 996D
        asl     $07                             ; 996E
L9970:  lda     $1C01                           ; 9970
        clv                                     ; 9973
        ldy     #$00                            ; 9974
        clc                                     ; 9976
        rts                                     ; 9977

; ----------------------------------------------------------------------------
        ora     #$08                            ; 9978
        ora     #$0A                            ; 997A
        .byte   $0B                             ; 997C
        asl     a                               ; 997D
        .byte   $0B                             ; 997E
        php                                     ; 997F
        php                                     ; 9980
        ora     #$08                            ; 9981
        ora     #$0A                            ; 9983
        .byte   $0B                             ; 9985
        asl     a                               ; 9986
        .byte   $0B                             ; 9987
        php                                     ; 9988
        ora     #$08                            ; 9989
        ora     #$0A                            ; 998B
        .byte   $0B                             ; 998D
        asl     a                               ; 998E
        .byte   $0B                             ; 998F
        ldx     $0E                             ; 9990
        lda     #$00                            ; 9992
        cpx     #$12                            ; 9994
        adc     #$00                            ; 9996
        cpx     #$19                            ; 9998
        adc     #$00                            ; 999A
        jmp     L0560                           ; 999C

; ----------------------------------------------------------------------------
        .byte   $FF                             ; 999F
        .byte   $0C                             ; 99A0
        ora     $0D0C                           ; 99A1
        asl     $0E0F                           ; 99A4
        .byte   $0F                             ; 99A7
        .byte   $0C                             ; 99A8
        ora     $0D0C                           ; 99A9
        asl     $0E0F                           ; 99AC
        .byte   $0F                             ; 99AF
        sei                                     ; 99B0
        lda     #$D8                            ; 99B1
        .byte   $8D                             ; 99B3
        .byte   $01                             ; 99B4
L99B5:  rti                                     ; 99B5

; ----------------------------------------------------------------------------
        lda     $4C                             ; 99B6
        ldx     $028B                           ; 99B8
L99BB:  sta     $0B                             ; 99BB
        jsr     L0536                           ; 99BD
        lda     L0300                           ; 99C0
        bne     L99C8                           ; 99C3
        ldy     $0301                           ; 99C5
L99C8:  sty     $10                             ; 99C8
        dey                                     ; 99CA
        tya                                     ; 99CB
        jsr     L0547                           ; 99CC
        ldy     #$02                            ; 99CF
L99D1:  lda     L0300,y                         ; 99D1
        jsr     L0547                           ; 99D4
        bne     L99D1                           ; 99D7
        ldx     $0301                           ; 99D9
        lda     L0300                           ; 99DC
        bne     L99BB                           ; 99DF
        jsr     L0547                           ; 99E1
        cli                                     ; 99E4
        rts                                     ; 99E5

; ----------------------------------------------------------------------------
        stx     $0C                             ; 99E6
        ldx     #$00                            ; 99E8
        lda     #$80                            ; 99EA
        jsr     LFF54                           ; 99EC
        ldy     #$FF                            ; 99EF
        lda     $02                             ; 99F1
        cmp     #$02                            ; 99F3
        rts                                     ; 99F5

; ----------------------------------------------------------------------------
        rts                                     ; 99F6

; ----------------------------------------------------------------------------
        sty     $11                             ; 99F7
        tay                                     ; 99F9
        and     #$0F                            ; 99FA
        tax                                     ; 99FC
        tya                                     ; 99FD
        lsr     a                               ; 99FE
        lsr     a                               ; 99FF
        lsr     a                               ; 9A00
        lsr     a                               ; 9A01
        tay                                     ; 9A02
        lda     L058B,x                         ; 9A03
        tax                                     ; 9A06
        lda     #$D0                            ; 9A07
        sta     $4001                           ; 9A09
        lda     #$01                            ; 9A0C
L9A0E:  bit     $4001                           ; 9A0E
        bne     L9A0E                           ; 9A11
        stx     $4001                           ; 9A13
        txa                                     ; 9A16
        asl     a                               ; 9A17
        and     #$0F                            ; 9A18
        pha                                     ; 9A1A
        pha                                     ; 9A1B
        sta     $4001                           ; 9A1C
        pla                                     ; 9A1F
        pla                                     ; 9A20
        lda     L058B,y                         ; 9A21
        sta     $4001                           ; 9A24
        asl     a                               ; 9A27
        and     #$0F                            ; 9A28
        pha                                     ; 9A2A
        ldy     $11                             ; 9A2B
        iny                                     ; 9A2D
        sta     $4001                           ; 9A2E
        pla                                     ; 9A31
        lda     #$D8                            ; 9A32
        dec     $10                             ; 9A34
        nop                                     ; 9A36
        sta     $4001                           ; 9A37
        rts                                     ; 9A3A

; ----------------------------------------------------------------------------
        .byte   $0F                             ; 9A3B
        .byte   $07                             ; 9A3C
        ora     $0B05                           ; 9A3D
        .byte   $03                             ; 9A40
        ora     #$01                            ; 9A41
        asl     $0C06                           ; 9A43
        .byte   $04                             ; 9A46
        asl     a                               ; 9A47
        .byte   $02                             ; 9A48
        php                                     ; 9A49
        brk                                     ; 9A4A
        lda     #$D0                            ; 9A4B
        sta     $4001                           ; 9A4D
        lda     #$01                            ; 9A50
L9A52:  bit     $4001                           ; 9A52
        bne     L9A52                           ; 9A55
        pha                                     ; 9A57
        pla                                     ; 9A58
        pha                                     ; 9A59
        pla                                     ; 9A5A
        lda     $4001                           ; 9A5B
        asl     a                               ; 9A5E
        pha                                     ; 9A5F
        pla                                     ; 9A60
        nop                                     ; 9A61
        nop                                     ; 9A62
        bit     $02                             ; 9A63
        ora     $4001                           ; 9A65
        asl     a                               ; 9A68
        asl     a                               ; 9A69
        asl     a                               ; 9A6A
        asl     a                               ; 9A6B
        sta     $BD                             ; 9A6C
        pha                                     ; 9A6E
        pla                                     ; 9A6F
        nop                                     ; 9A70
        nop                                     ; 9A71
        nop                                     ; 9A72
        nop                                     ; 9A73
        nop                                     ; 9A74
        lda     $4001                           ; 9A75
        asl     a                               ; 9A78
        pha                                     ; 9A79
        pla                                     ; 9A7A
        bit     $02                             ; 9A7B
        nop                                     ; 9A7D
        nop                                     ; 9A7E
        ora     $4001                           ; 9A7F
        and     #$0F                            ; 9A82
        ora     $BD                             ; 9A84
        ldx     #$D8                            ; 9A86
        stx     $4001                           ; 9A88
        rts                                     ; 9A8B

; ----------------------------------------------------------------------------
        ldy     #$00                            ; 9A8C
L9A8E:  jsr     L059B                           ; 9A8E
        sta     $0400,y                         ; 9A91
        iny                                     ; 9A94
        bne     L9A8E                           ; 9A95
        rts                                     ; 9A97

; ----------------------------------------------------------------------------
        sei                                     ; 9A98
        ldy     #$D8                            ; 9A99
        sty     $4001                           ; 9A9B
L9A9E:  dey                                     ; 9A9E
        nop                                     ; 9A9F
        bne     L9A9E                           ; 9AA0
        rts                                     ; 9AA2

; ----------------------------------------------------------------------------
        rts                                     ; 9AA3

; ----------------------------------------------------------------------------
        jsr     L05E8                           ; 9AA4
        lda     $A9                             ; 9AA7
        and     #$0F                            ; 9AA9
        tax                                     ; 9AAB
        stx     $50                             ; 9AAC
        lda     $D1,x                           ; 9AAE
        asl     a                               ; 9AB0
        tay                                     ; 9AB1
        lda     #$01                            ; 9AB2
        sta     $D1,x                           ; 9AB4
        lda     $0B,y                           ; 9AB6
        sta     $0D                             ; 9AB9
        lda     $0C,y                           ; 9ABB
        sta     $0E                             ; 9ABE
        lda     #$80                            ; 9AC0
        sta     $6D                             ; 9AC2
L9AC4:  jsr     L05DC                           ; 9AC4
        lda     $0400                           ; 9AC7
        beq     L9AFC                           ; 9ACA
        jsr     L0660                           ; 9ACC
        lda     $02A9                           ; 9ACF
        bne     L9AD7                           ; 9AD2
        dec     $02AA                           ; 9AD4
L9AD7:  dec     $02A9                           ; 9AD7
        ldy     $4D                             ; 9ADA
        sty     $0400                           ; 9ADC
        stx     $0401                           ; 9ADF
        lda     #$90                            ; 9AE2
        ldx     #$01                            ; 9AE4
        jsr     LFF54                           ; 9AE6
        sty     $0D                             ; 9AE9
        ldx     $0401                           ; 9AEB
        stx     $0E                             ; 9AEE
        ldx     $50                             ; 9AF0
        inc     $0249,x                         ; 9AF2
        bne     L9AC4                           ; 9AF5
        inc     $0250,x                         ; 9AF7
        bne     L9AC4                           ; 9AFA
L9AFC:  lda     $0401                           ; 9AFC
        sta     $BD                             ; 9AFF
        lda     $022B                           ; 9B01
        sta     $19                             ; 9B04
        sta     $1B                             ; 9B06
        lda     #$90                            ; 9B08
        sta     $09                             ; 9B0A
        sta     $0A                             ; 9B0C
        cli                                     ; 9B0E
        rts                                     ; 9B0F

; ----------------------------------------------------------------------------
        lda     $0D                             ; 9B10
        sta     $4D                             ; 9B12
        lda     #$03                            ; 9B14
        sta     $40                             ; 9B16
L9B18:  ldx     #$0A                            ; 9B18
        lda     $4D                             ; 9B1A
        cmp     #$29                            ; 9B1C
        bcc     L9B23                           ; 9B1E
        sbc     #$28                            ; 9B20
        inx                                     ; 9B22
L9B23:  asl     a                               ; 9B23
        sta     $31                             ; 9B24
        asl     a                               ; 9B26
        adc     $31                             ; 9B27
        adc     #$0A                            ; 9B29
        sta     $31                             ; 9B2B
        stx     $32                             ; 9B2D
        ldy     #$00                            ; 9B2F
        lda     ($31),y                         ; 9B31
        bne     L9B67                           ; 9B33
        lda     $4D                             ; 9B35
        ldx     $022B                           ; 9B37
        cmp     $022B                           ; 9B3A
        beq     L9B55                           ; 9B3D
        bcc     L9B5A                           ; 9B3F
        inc     $4D                             ; 9B41
        lda     $4D                             ; 9B43
        cmp     $022C                           ; 9B45
        bcc     L9B18                           ; 9B48
        dex                                     ; 9B4A
        stx     $4D                             ; 9B4B
        cpx     $90                             ; 9B4D
        bcc     L9B62                           ; 9B4F
L9B51:  dec     $40                             ; 9B51
        bne     L9B18                           ; 9B53
L9B55:  lda     #$72                            ; 9B55
        jsr     LFF3F                           ; 9B57
L9B5A:  dec     $4D                             ; 9B5A
        lda     $4D                             ; 9B5C
        cmp     $90                             ; 9B5E
        bcs     L9B18                           ; 9B60
L9B62:  inx                                     ; 9B62
        stx     $4D                             ; 9B63
        bne     L9B51                           ; 9B65
L9B67:  iny                                     ; 9B67
L9B68:  lda     ($31),y                         ; 9B68
        bne     L9B76                           ; 9B6A
        iny                                     ; 9B6C
        cpy     #$06                            ; 9B6D
        bcc     L9B68                           ; 9B6F
        lda     #$71                            ; 9B71
        jsr     LFF3F                           ; 9B73
L9B76:  pha                                     ; 9B76
        dey                                     ; 9B77
        tya                                     ; 9B78
        asl     a                               ; 9B79
        asl     a                               ; 9B7A
        asl     a                               ; 9B7B
        tax                                     ; 9B7C
        lda     #$01                            ; 9B7D
        sta     $4E                             ; 9B7F
        pla                                     ; 9B81
L9B82:  lsr     a                               ; 9B82
        bcs     L9B8A                           ; 9B83
        asl     $4E                             ; 9B85
        inx                                     ; 9B87
        bne     L9B82                           ; 9B88
L9B8A:  iny                                     ; 9B8A
        lda     ($31),y                         ; 9B8B
        eor     $4E                             ; 9B8D
        sta     ($31),y                         ; 9B8F
        stx     $4E                             ; 9B91
        ldy     #$00                            ; 9B93
        lda     ($31),y                         ; 9B95
        sec                                     ; 9B97
        sbc     #$01                            ; 9B98
        sta     ($31),y                         ; 9B9A
        rts                                     ; 9B9C

; ----------------------------------------------------------------------------
        jsr     L048D                           ; 9B9D
        inc     $08                             ; 9BA0
        lda     $08                             ; 9BA2
        cmp     $06                             ; 9BA4
        bcs     L9BAB                           ; 9BA6
        .byte   $4C                             ; 9BA8
        sei                                     ; 9BA9
L9BAA:  .byte   $F9                             ; 9BAA
L9BAB:  jmp     LF418                           ; 9BAB

; ----------------------------------------------------------------------------
        stx     $08                             ; 9BAE
        lda     #$24                            ; 9BB0
        sta     $06                             ; 9BB2
        lda     L0200,y                         ; 9BB4
        sta     $12                             ; 9BB7
        sta     $16                             ; 9BB9
        lda     L0201,y                         ; 9BBB
        sta     $13                             ; 9BBE
        sta     $17                             ; 9BC0
        sei                                     ; 9BC2
        lda     $22                             ; 9BC3
        bne     L9BCB                           ; 9BC5
        lda     #$C0                            ; 9BC7
        sta     $02                             ; 9BC9
L9BCB:  lda     #$E0                            ; 9BCB
        sta     $01                             ; 9BCD
        cli                                     ; 9BCF
L9BD0:  lda     $01                             ; 9BD0
        bmi     L9BD0                           ; 9BD2
        rts                                     ; 9BD4

; ----------------------------------------------------------------------------
        lda     #$20                            ; 9BD5
        sta     $0208                           ; 9BD7
        jsr     LC1E5                           ; 9BDA
        bne     L9BE2                           ; 9BDD
        jmp     LC1F3                           ; 9BDF

; ----------------------------------------------------------------------------
L9BE2:  sty     $027A                           ; 9BE2
        lda     #$A0                            ; 9BE5
        jsr     LC268                           ; 9BE7
        jsr     LC100                           ; 9BEA
        ldy     $027B                           ; 9BED
        cpy     $0274                           ; 9BF0
        bne     L9BF8                           ; 9BF3
        jmp     LEE46                           ; 9BF5

; ----------------------------------------------------------------------------
L9BF8:  ldx     #$00                            ; 9BF8
        stx     $07                             ; 9BFA
        inx                                     ; 9BFC
        jsr     L0411                           ; 9BFD
        jsr     LD042                           ; 9C00
        jmp     LEE56                           ; 9C03

; ----------------------------------------------------------------------------
        ldx     #$64                            ; 9C06
L9C08:  lda     $F574,x                         ; 9C08
        sta     $02FF,x                         ; 9C0B
        dex                                     ; 9C0E
        bne     L9C08                           ; 9C0F
        lda     #$20                            ; 9C11
        sta     $054B                           ; 9C13
        lda     #$60                            ; 9C16
        sta     $0364                           ; 9C18
        jsr     L036C                           ; 9C1B
        tax                                     ; 9C1E
        jsr     L058B                           ; 9C1F
        ldy     #$09                            ; 9C22
        jsr     L0411                           ; 9C24
        jmp     LC194                           ; 9C27

; ----------------------------------------------------------------------------
        lda     #$07                            ; 9C2A
        sta     $31                             ; 9C2C
        ldy     #$00                            ; 9C2E
        tya                                     ; 9C30
L9C31:  sta     ($30),y                         ; 9C31
        iny                                     ; 9C33
        bne     L9C31                           ; 9C34
        dey                                     ; 9C36
        sty     $0701                           ; 9C37
        sty     $3A                             ; 9C3A
        jsr     LF78F                           ; 9C3C
        lda     #$CE                            ; 9C3F
        sta     $1C0C                           ; 9C41
        lda     #$FF                            ; 9C44
        sta     $1C03                           ; 9C46
        sta     $1C01                           ; 9C49
        lda     #$00                            ; 9C4C
        sta     $C2                             ; 9C4E
        sta     $C0                             ; 9C50
        lda     $22                             ; 9C52
        sta     $18                             ; 9C54
L9C56:  lda     $C2                             ; 9C56
        sta     $19                             ; 9C58
        eor     $16                             ; 9C5A
        eor     $17                             ; 9C5C
        eor     $18                             ; 9C5E
        sta     $1A                             ; 9C60
        jsr     LF934                           ; 9C62
        ldx     #$00                            ; 9C65
        ldy     $C0                             ; 9C67
L9C69:  lda     $24,x                           ; 9C69
        sta     L0600,y                         ; 9C6B
        iny                                     ; 9C6E
        inx                                     ; 9C6F
        cpx     #$08                            ; 9C70
        bne     L9C69                           ; 9C72
        sty     $C0                             ; 9C74
        inc     $C2                             ; 9C76
        lda     $C2                             ; 9C78
        cmp     $43                             ; 9C7A
        bne     L9C56                           ; 9C7C
        lda     #$00                            ; 9C7E
        sta     $C0                             ; 9C80
L9C82:  lda     #$FF                            ; 9C82
        sta     $1C01                           ; 9C84
        ldx     #$05                            ; 9C87
L9C89:  bvc     L9C89                           ; 9C89
        clv                                     ; 9C8B
        dex                                     ; 9C8C
        bne     L9C89                           ; 9C8D
        ldx     #$08                            ; 9C8F
        ldy     $C0                             ; 9C91
L9C93:  bvc     L9C93                           ; 9C93
        clv                                     ; 9C95
        lda     L0600,y                         ; 9C96
        sta     $1C01                           ; 9C99
        iny                                     ; 9C9C
        dex                                     ; 9C9D
        bne     L9C93                           ; 9C9E
        sty     $C0                             ; 9CA0
        ldx     #$0B                            ; 9CA2
L9CA4:  bvc     L9CA4                           ; 9CA4
        clv                                     ; 9CA6
        lda     #$55                            ; 9CA7
        sta     $1C01                           ; 9CA9
        dex                                     ; 9CAC
        bne     L9CA4                           ; 9CAD
        ldx     #$05                            ; 9CAF
L9CB1:  bvc     L9CB1                           ; 9CB1
        clv                                     ; 9CB3
        lda     #$FF                            ; 9CB4
        sta     $1C01                           ; 9CB6
        dex                                     ; 9CB9
        bne     L9CB1                           ; 9CBA
        ldy     #$BB                            ; 9CBC
L9CBE:  bvc     L9CBE                           ; 9CBE
        clv                                     ; 9CC0
        lda     L0100,y                         ; 9CC1
        sta     $1C01                           ; 9CC4
        iny                                     ; 9CC7
        bne     L9CBE                           ; 9CC8
L9CCA:  bvc     L9CCA                           ; 9CCA
        clv                                     ; 9CCC
        lda     ($30),y                         ; 9CCD
        sta     $1C01                           ; 9CCF
        iny                                     ; 9CD2
        bne     L9CCA                           ; 9CD3
        ldx     #$08                            ; 9CD5
L9CD7:  bvc     L9CD7                           ; 9CD7
        clv                                     ; 9CD9
        lda     #$55                            ; 9CDA
        sta     $1C01                           ; 9CDC
        dex                                     ; 9CDF
        bne     L9CD7                           ; 9CE0
L9CE2:  bvc     L9CE2                           ; 9CE2
        dec     $C2                             ; 9CE4
        bne     L9C82                           ; 9CE6
        jmp     LFE00                           ; 9CE8

; ----------------------------------------------------------------------------
        lda     $08                             ; 9CEB
        cmp     $07                             ; 9CED
        bne     L9D35                           ; 9CEF
        lda     $43                             ; 9CF1
        sta     $C0                             ; 9CF3
L9CF5:  jsr     L036C                           ; 9CF5
        sta     $0A                             ; 9CF8
        lda     #$07                            ; 9CFA
        jsr     L037A                           ; 9CFC
        jsr     LF5E9                           ; 9CFF
        sta     $3A                             ; 9D02
        jsr     LF78F                           ; 9D04
L9D07:  lda     $0A                             ; 9D07
        asl     a                               ; 9D09
        asl     a                               ; 9D0A
        asl     a                               ; 9D0B
        tax                                     ; 9D0C
        jsr     LF556                           ; 9D0D
        ldy     #$08                            ; 9D10
L9D12:  bvc     L9D12                           ; 9D12
        clv                                     ; 9D14
        lda     $1C01                           ; 9D15
        cmp     L0600,x                         ; 9D18
        bne     L9D07                           ; 9D1B
        inx                                     ; 9D1D
        dey                                     ; 9D1E
        bne     L9D12                           ; 9D1F
        jsr     L0317                           ; 9D21
        dec     $C0                             ; 9D24
        bne     L9CF5                           ; 9D26
        jsr     L036C                           ; 9D28
        beq     L9D31                           ; 9D2B
        bpl     L9D33                           ; 9D2D
        lda     #$24                            ; 9D2F
L9D31:  sta     $06                             ; 9D31
L9D33:  sta     $07                             ; 9D33
L9D35:  rts                                     ; 9D35

; ----------------------------------------------------------------------------
        ora     ($08,x)                         ; 9D36
        .byte   $3A                             ; 9D38
        php                                     ; 9D39
        asl     a                               ; 9D3A
        brk                                     ; 9D3B
        .byte   $9C                             ; 9D3C
        .byte   $3A                             ; 9D3D
        .byte   $9E                             ; 9D3E
        .byte   $32                             ; 9D3F
        and     ($30),y                         ; 9D40
        sec                                     ; 9D42
        .byte   $3A                             ; 9D43
        .byte   $9F                             ; 9D44
        .byte   $32                             ; 9D45
        bit     $2C38                           ; 9D46
        .byte   $32                             ; 9D49
        bit     $2322                           ; 9D4A
        bmi     L9D71                           ; 9D4D
        .byte   $3A                             ; 9D4F
        .byte   $9F                             ; 9D50
        and     ($2C),y                         ; 9D51
        sec                                     ; 9D53
        bit     $3531                           ; 9D54
        bit     $4222                           ; 9D57
        and     $2045                           ; 9D5A
        .byte   $32                             ; 9D5D
        jsr     L2030                           ; 9D5E
        and     ($38),y                         ; 9D61
        jsr     L2036                           ; 9D63
        .byte   $22                             ; 9D66
        .byte   $3A                             ; 9D67
        ldy     #$32                            ; 9D68
        .byte   $3A                             ; 9D6A
        .byte   $9E                             ; 9D6B
        .byte   $32                             ; 9D6C
        and     ($31),y                         ; 9D6D
        and     (L0000),y                       ; 9D6F
L9D71:  brk                                     ; 9D71
        brk                                     ; 9D72
        jmp     L089E                           ; 9D73

; ----------------------------------------------------------------------------
        lda     #$16                            ; 9D76
        ldx     #$00                            ; 9D78
        ldy     #$10                            ; 9D7A
        jsr     LFFBD                           ; 9D7C
        lda     #$0F                            ; 9D7F
        sta     $B9                             ; 9D81
        jsr     LF3D5                           ; 9D83
        jsr     L81D5                           ; 9D86
        ldy     #$00                            ; 9D89
        sty     $1F                             ; 9D8B
        iny                                     ; 9D8D
        sty     $AE                             ; 9D8E
        lda     #$08                            ; 9D90
        sta     $AF                             ; 9D92
        lda     #$02                            ; 9D94
        pha                                     ; 9D96
        lda     #$A6                            ; 9D97
        pha                                     ; 9D99
        ldy     #$1F                            ; 9D9A
L9D9C:  lda     $0885,y                         ; 9D9C
        sta     $02A7,y                         ; 9D9F
        jsr     L8188                           ; 9DA2
        sta     $20,y                           ; 9DA5
        dey                                     ; 9DA8
        bpl     L9D9C                           ; 9DA9
        and     #$0F                            ; 9DAB
        cmp     #$02                            ; 9DAD
        beq     L9DB9                           ; 9DAF
        lda     #$0B                            ; 9DB1
        sta     $D011                           ; 9DB3
        jmp     L0334                           ; 9DB6

; ----------------------------------------------------------------------------
L9DB9:  jmp     L8124                           ; 9DB9

; ----------------------------------------------------------------------------
        jsr     LE3BF                           ; 9DBC
        ldx     $AE                             ; 9DBF
        ldy     $AF                             ; 9DC1
        stx     $2D                             ; 9DC3
        sty     $2E                             ; 9DC5
        lda     #$1B                            ; 9DC7
        sta     $D011                           ; 9DC9
        lda     #$00                            ; 9DCC
        jsr     LA871                           ; 9DCE
        cli                                     ; 9DD1
        jmp     LA7AE                           ; 9DD2

; ----------------------------------------------------------------------------
        ldy     #$00                            ; 9DD5
L9DD7:  lda     $09FB,y                         ; 9DD7
        sta     L8124,y                         ; 9DDA
        lda     $0AF9,y                         ; 9DDD
        sta     L8300,y                         ; 9DE0
        lda     $08E7,y                         ; 9DE3
        sta     $1000,y                         ; 9DE6
        iny                                     ; 9DE9
        bne     L9DD7                           ; 9DEA
        sty     $0205                           ; 9DEC
        jsr     L81F4                           ; 9DEF
        jsr     L08ED                           ; 9DF2
L9DF5:  jsr     LA560                           ; 9DF5
        lda     $0205                           ; 9DF8
        cmp     #$22                            ; 9DFB
        bne     L9DF5                           ; 9DFD
        ldy     #$00                            ; 9DFF
        sty     $93                             ; 9E01
        sty     $1F                             ; 9E03
L9E05:  cpy     #$10                            ; 9E05
        beq     L9E1D                           ; 9E07
        lda     L0206,y                         ; 9E09
        cmp     #$22                            ; 9E0C
        bne     L9E11                           ; 9E0E
        tax                                     ; 9E10
L9E11:  cpx     #$22                            ; 9E11
        bne     L9E17                           ; 9E13
        lda     #$A0                            ; 9E15
L9E17:  sta     $1006,y                         ; 9E17
        iny                                     ; 9E1A
        bne     L9E05                           ; 9E1B
L9E1D:  rts                                     ; 9E1D

; ----------------------------------------------------------------------------
        eor     $452D                           ; 9E1E
        ora     ($03,x)                         ; 9E21
        .byte   $3A                             ; 9E23
L9E24:  lda     #$24                            ; 9E24
        sta     $22                             ; 9E26
        lda     #$01                            ; 9E28
        ldx     #$22                            ; 9E2A
        ldy     #$00                            ; 9E2C
        sty     $C6                             ; 9E2E
        .byte   $20                             ; 9E30
        .byte   $BD                             ; 9E31
L9E32:  .byte   $FF                             ; 9E32
        ldy     #$60                            ; 9E33
        ldx     $BA                             ; 9E35
        cpx     #$08                            ; 9E37
        bcs     L9E3D                           ; 9E39
        ldx     #$08                            ; 9E3B
L9E3D:  jsr     LFFBA                           ; 9E3D
        jsr     LF3D5                           ; 9E40
        lda     $BA                             ; 9E43
        jsr     LFFB4                           ; 9E45
        lda     $B9                             ; 9E48
        jsr     LFF96                           ; 9E4A
        .byte   $A2                             ; 9E4D
L9E4E:  .byte   $03                             ; 9E4E
L9E4F:  jsr     LFFA5                           ; 9E4F
        sta     $C3                             ; 9E52
        jsr     LFFA5                           ; 9E54
        sta     $C4                             ; 9E57
        ldy     $90                             ; 9E59
        bne     L9E8D                           ; 9E5B
        dex                                     ; 9E5D
        bne     L9E4F                           ; 9E5E
        ldx     $C3                             ; 9E60
        tay                                     ; 9E62
        jsr     LBDCD                           ; 9E63
        lda     #$20                            ; 9E66
L9E68:  jsr     LE716                           ; 9E68
        ldx     $90                             ; 9E6B
        bne     L9E8D                           ; 9E6D
        jsr     LFFA5                           ; 9E6F
        bne     L9E68                           ; 9E72
        lda     #$0D                            ; 9E74
        jsr     LE716                           ; 9E76
        jsr     LFFE4                           ; 9E79
        beq     L9E87                           ; 9E7C
        cmp     #$03                            ; 9E7E
        beq     L9E8D                           ; 9E80
L9E82:  jsr     LFFE4                           ; 9E82
        beq     L9E82                           ; 9E85
L9E87:  ldx     #$02                            ; 9E87
        cmp     #$03                            ; 9E89
        bne     L9E4F                           ; 9E8B
L9E8D:  jmp     LF642                           ; 9E8D

; ----------------------------------------------------------------------------
L9E90:  rol     $508A                           ; 9E90
        ora     ($50,x)                         ; 9E93
        ora     ($02,x)                         ; 9E95
        bcs     L9E32                           ; 9E97
        brk                                     ; 9E99
        ora     L0000                           ; 9E9A
        ora     $09                             ; 9E9C
        .byte   $4B                             ; 9E9E
        txs                                     ; 9E9F
        .byte   $9B                             ; 9EA0
        ora     $F4                             ; 9EA1
        ora     $0C                             ; 9EA3
        .byte   $9F                             ; 9EA5
        .byte   $92                             ; 9EA6
        brk                                     ; 9EA7
        .byte   $03                             ; 9EA8
        brk                                     ; 9EA9
        .byte   $03                             ; 9EAA
        ora     $4B                             ; 9EAB
        txs                                     ; 9EAD
        .byte   $9B                             ; 9EAE
        ora     $F3                             ; 9EAF
        ora     $0C                             ; 9EB1
        bcs     L9E4E                           ; 9EB3
        brk                                     ; 9EB5
        ora     $46                             ; 9EB6
        ora     $09                             ; 9EB8
L9EBA:  cpy     $0294                           ; 9EBA
        and     ($03),y                         ; 9EBD
        adc     $8E                             ; 9EBF
        .byte   $02                             ; 9EC1
        .byte   $4F                             ; 9EC2
        .byte   $04                             ; 9EC3
        sta     $029B,x                         ; 9EC4
        sec                                     ; 9EC7
        .byte   $04                             ; 9EC8
        jsr     L0291                           ; 9EC9
        brk                                     ; 9ECC
        .byte   $04                             ; 9ECD
        sta     $029B,x                         ; 9ECE
        adc     #$04                            ; 9ED1
        jsr     L0291                           ; 9ED3
        .byte   $5A                             ; 9ED6
        ora     $CC                             ; 9ED7
        stx     $01,y                           ; 9ED9
        .byte   $13                             ; 9EDB
        .byte   $04                             ; 9EDC
        brk                                     ; 9EDD
        brk                                     ; 9EDE
        brk                                     ; 9EDF
        brk                                     ; 9EE0
        brk                                     ; 9EE1
        brk                                     ; 9EE2
        brk                                     ; 9EE3
        brk                                     ; 9EE4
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
L9FDE:  sta     $DE00                           ; 9FDE
        pla                                     ; 9FE1
        rti                                     ; 9FE2

; ----------------------------------------------------------------------------
        nop                                     ; 9FE3
        sta     $9E                             ; 9FE4
        pla                                     ; 9FE6
        sta     $DE00                           ; 9FE7
        lda     $9E                             ; 9FEA
        rts                                     ; 9FEC

; ----------------------------------------------------------------------------
        bpl     L9FEF                           ; 9FED
L9FEF:  php                                     ; 9FEF
        .byte   $10,$18,$20,$12,$EA,$EA,$EA,$EA ; 9FF0
        .byte   $4C,$4F,$41,$44,$45,$52,$00,$FF ; 9FF8
