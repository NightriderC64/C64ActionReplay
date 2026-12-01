; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: load0400.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L031A           := $031A
L0334           := $0334
L036C           := $036C
L0383           := $0383
L0385           := $0385
L03A1           := $03A1
L03B3           := $03B3
L03B6           := $03B6
L03B8           := $03B8
VIA1_PB         := $1800
VIA1_PA         := $1801
VIA1_DDRB       := $1802
VIA2_PB         := $1C00
VIA2_PA         := $1C01
VIA2_T1H        := $1C05
VIA2_T1LH       := $1C07
VIA2_PCR        := $1C0C
wright_1571     := $9774
job_ok_1571     := $99B5
setlds          := $C100
endcmd          := $C194
cmderr          := $C1C8
parse           := $C1EE
optsch          := $C320
fs1set          := $C398
alldrs          := $C3CA
ffre            := $C48B
ffst            := $C49D
sc15            := $C835
sc30            := $C872
deldir          := $C8B6
initdr          := $D042
initdr_6        := $D048
frechn          := $D227
setjob_x        := $D57D
watjob          := $D599
clsdir          := $DBA5
gethdr          := $DE3E
gethdr_a        := $DE41
getact          := $DF93
cmder2          := $E60A
dskint_tables   := $EB4B
mapout          := $EEF4
wused           := $EF62
wfree           := $EF90
setbam          := $EFD2
nxtts_1         := $F121
maxsec          := $F24B
job_ok          := $F418
srch_sync       := $F556
wright          := $F574
chksum          := $F5E9
gcr_hdr         := $F82B
gcr_tab_hi      := $F8A0
gcr_tab_lo      := $F8C0
; ----------------------------------------------------------------------------
; $E0 job: read all sectors of a track, send in rotation order
read_track:
        jsr     L03A1                           ; 0400
        ldx     $43                             ; 0403
        stx     $C3                             ; 0405
        lda     #$07                            ; 0407
        sta     $31                             ; 0409
        lda     #$FF                            ; 040B
L040D:  sta     $07DF,x                         ; 040D
        dex                                     ; 0410
        bne     L040D                           ; 0411
        lda     #$7F                            ; 0413
        sta     $C2                             ; 0415
        lda     $43                             ; 0417
        jsr     L03B8                           ; 0419
L041C:  dec     $C2                             ; 041C
        bne     L0423                           ; 041E
L0420:  jmp     track_end                       ; 0420

; ----------------------------------------------------------------------------
L0423:  ldx     #$FF                            ; 0423
        txs                                     ; 0425
L0426:  dex                                     ; 0426
        beq     L0420                           ; 0427
        jsr     srch_sync                       ; 0429
L042C:  bvc     L042C                           ; 042C
        clv                                     ; 042E
        lda     VIA2_PA                         ; 042F
        cmp     $24                             ; 0432
        bne     L0426                           ; 0434
        iny                                     ; 0436
L0437:  bvc     L0437                           ; 0437
        clv                                     ; 0439
        lda     VIA2_PA                         ; 043A
        sta     ($30),y                         ; 043D
        iny                                     ; 043F
        cpy     #$04                            ; 0440
        bne     L0437                           ; 0442
        ldy     #$02                            ; 0444
        jsr     gcr_hdr                         ; 0446
        ldx     $54                             ; 0449
        cpx     $43                             ; 044B
        bcs     L041C                           ; 044D
        lda     $07E0,x                         ; 044F
        bpl     L041C                           ; 0452
        txa                                     ; 0454
        sta     $07E0,x                         ; 0455
        jsr     srch_sync                       ; 0458
        ldy     #$40                            ; 045B
L045D:  bvc     L045D                           ; 045D
        clv                                     ; 045F
        lda     VIA2_PA                         ; 0460
        lsr     a                               ; 0463
        sta     $0741,y                         ; 0464
L0467:  bvc     L0467                           ; 0467
        clv                                     ; 0469
        lda     VIA2_PA                         ; 046A
        ror     a                               ; 046D
        sta     $0700,y                         ; 046E
        and     #$1F                            ; 0471
        sta     $063D,y                         ; 0473
L0476:  bvc     L0476                           ; 0476
        clv                                     ; 0478
        lda     VIA2_PA                         ; 0479
        tax                                     ; 047C
        ror     a                               ; 047D
        lsr     a                               ; 047E
        lsr     a                               ; 047F
        lsr     a                               ; 0480
        sta     $0782,y                         ; 0481
L0484:  bvc     L0484                           ; 0484
        clv                                     ; 0486
        lda     VIA2_PA                         ; 0487
        sta     $067E,y                         ; 048A
        asl     a                               ; 048D
        txa                                     ; 048E
        rol     a                               ; 048F
        and     #$1F                            ; 0490
        sta     $06BF,y                         ; 0492
L0495:  bvc     L0495                           ; 0495
        clv                                     ; 0497
        lda     VIA2_PA                         ; 0498
        pha                                     ; 049B
        and     #$1F                            ; 049C
        sta     L05BF,y                         ; 049E
        dey                                     ; 04A1
        bpl     L045D                           ; 04A2
        ldx     #$FF                            ; 04A4
        txs                                     ; 04A6
        ldx     #$40                            ; 04A7
L04A9:  lda     $0741,x                         ; 04A9
        lsr     a                               ; 04AC
        ror     $0700,x                         ; 04AD
        lsr     a                               ; 04B0
        sta     $0741,x                         ; 04B1
        lda     $0700,x                         ; 04B4
        ror     a                               ; 04B7
        lsr     a                               ; 04B8
        lsr     a                               ; 04B9
        lsr     a                               ; 04BA
        sta     $0700,x                         ; 04BB
        lda     $067E,x                         ; 04BE
        lsr     a                               ; 04C1
        ror     $01BF,x                         ; 04C2
        lsr     a                               ; 04C5
        and     #$1F                            ; 04C6
        sta     $067E,x                         ; 04C8
        lda     $01BF,x                         ; 04CB
        ror     a                               ; 04CE
        lsr     a                               ; 04CF
        lsr     a                               ; 04D0
        lsr     a                               ; 04D1
        pha                                     ; 04D2
        dex                                     ; 04D3
        bpl     L04A9                           ; 04D4
        lda     $54                             ; 04D6
        jsr     L03B8                           ; 04D8
L04DB:  lda     VIA1_PB                         ; 04DB
        lsr     a                               ; 04DE
        bcs     L04DB                           ; 04DF
        lda     #$00                            ; 04E1
        sta     VIA1_PB                         ; 04E3
        nop                                     ; 04E6
        nop                                     ; 04E7
        lda     #$08                            ; 04E8
        sta     VIA1_PB                         ; 04EA
        bit     $80                             ; 04ED
        lda     #$00                            ; 04EF
        sta     VIA1_PB                         ; 04F1
        nop                                     ; 04F4
        lda     #$08                            ; 04F5
        sta     VIA1_PB                         ; 04F7
        ldx     #$3F                            ; 04FA
L04FC:  lda     #$00                            ; 04FC
        sta     VIA1_PB                         ; 04FE
        ldy     $0783,x                         ; 0501
        lda     $060B,y                         ; 0504
        sta     VIA1_PB                         ; 0507
        asl     a                               ; 050A
        and     #$0F                            ; 050B
        sta     VIA1_PB                         ; 050D
        ldy     $063E,x                         ; 0510
        lda     $060B,y                         ; 0513
        sta     VIA1_PB                         ; 0516
        asl     a                               ; 0519
        and     #$0F                            ; 051A
        sta     VIA1_PB                         ; 051C
        ldy     $067F,x                         ; 051F
        lda     $060B,y                         ; 0522
        sta     VIA1_PB                         ; 0525
        asl     a                               ; 0528
        and     #$0F                            ; 0529
        sta     VIA1_PB                         ; 052B
        ldy     $06C0,x                         ; 052E
        lda     $060B,y                         ; 0531
        sta     VIA1_PB                         ; 0534
        asl     a                               ; 0537
        and     #$0F                            ; 0538
        sta     VIA1_PB                         ; 053A
        ldy     L05C0,x                         ; 053D
        lda     $060B,y                         ; 0540
        sta     VIA1_PB                         ; 0543
        asl     a                               ; 0546
        and     #$0F                            ; 0547
        sta     VIA1_PB                         ; 0549
        ldy     $01C0,x                         ; 054C
        lda     $060B,y                         ; 054F
        sta     VIA1_PB                         ; 0552
        asl     a                               ; 0555
        and     #$0F                            ; 0556
        sta     VIA1_PB                         ; 0558
        ldy     $0700,x                         ; 055B
        lda     $060B,y                         ; 055E
        sta     VIA1_PB                         ; 0561
        asl     a                               ; 0564
        and     #$0F                            ; 0565
        sta     VIA1_PB                         ; 0567
        ldy     $0741,x                         ; 056A
        lda     $060B,y                         ; 056D
        sta     VIA1_PB                         ; 0570
        asl     a                               ; 0573
        and     #$0F                            ; 0574
        sta     VIA1_PB                         ; 0576
        lda     #$08                            ; 0579
        dex                                     ; 057B
        bmi     L0584                           ; 057C
        sta     VIA1_PB                         ; 057E
        jmp     L04FC                           ; 0581

; ----------------------------------------------------------------------------
L0584:  sta     VIA1_PB                         ; 0584
        ldx     $0782                           ; 0587
        lda     gcr_tab_lo,x                    ; 058A
        ldx     $063D                           ; 058D
        ora     gcr_tab_hi,x                    ; 0590
        jsr     L03B8                           ; 0593
        dec     $C3                             ; 0596
        beq     track_end                       ; 0598
        jmp     L0423                           ; 059A

; ----------------------------------------------------------------------------
; send $FF, end job
track_end:
        jsr     L03B6                           ; 059D
        jmp     job_ok                          ; 05A0

; ----------------------------------------------------------------------------
; unknown cmd: get 2 params ($8C/$8D) + 3 pages to $0400, exec $0400 (warp)
cmd_other:
        jsr     L0385                           ; 05A3
        jsr     L036C                           ; 05A6
        sta     $8C                             ; 05A9
        jsr     L036C                           ; 05AB
        sta     $8D                             ; 05AE
        ldx     #$03                            ; 05B0
        inc     $0207                           ; 05B2
        lda     #$00                            ; 05B5
        sta     $0206                           ; 05B7
        jmp     L031A                           ; 05BA

; ----------------------------------------------------------------------------
; copy sector reader to $0600 ($80 command)
install_rdsec:
        ldx     #$3C                            ; 05BD
L05BF:  .byte   $BD                             ; 05BF
L05C0:  cmp     #$05                            ; 05C0
        sta     $0600,x                         ; 05C2
        dex                                     ; 05C5
        bpl     L05BF                           ; 05C6
        rts                                     ; 05C8

; ----------------------------------------------------------------------------
        jsr     L0383                           ; 05C9
        jsr     L03B3                           ; 05CC
        ldy     #$00                            ; 05CF
L05D1:  lda     $0700,y                         ; 05D1
        jsr     L03B8                           ; 05D4
        bne     L05D1                           ; 05D7
        jmp     L0334                           ; 05D9

; ----------------------------------------------------------------------------
        .byte   $FF,$0E,$0F,$07,$FF,$0A,$0B,$03 ; 05DC
        .byte   $FF,$FF,$0D,$05,$FF,$00,$09,$01 ; 05E4
        .byte   $FF,$06,$0C,$04,$FF,$02,$08,$FF ; 05EC
