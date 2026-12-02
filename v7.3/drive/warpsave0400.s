; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: warpsave0400.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0164           := $0164
L0314           := $0314
L036C           := $036C
L037A           := $037A
L0380           := $0380
L0383           := $0383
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
; warp save exec ($0400)
wsave_entry:
        lda     #$07                            ; 0400
        jsr     L037A                           ; 0402
        ldx     #$03                            ; 0405
L0407:  lda     $0700,x                         ; 0407
        sta     $C7,x                           ; 040A
        dex                                     ; 040C
        bpl     L0407                           ; 040D
        stx     $02AF                           ; 040F
        cli                                     ; 0412
        jsr     initdr                          ; 0413
        sei                                     ; 0416
        jsr     wsave_alloc                     ; 0417
        ldx     #$64                            ; 041A
L041C:  lda     wright,x                        ; 041C
        sta     $02FF,x                         ; 041F
        dex                                     ; 0422
        bne     L041C                           ; 0423
        lda     #$60                            ; 0425
        sta     $0364                           ; 0427
L042A:  lda     #$01                            ; 042A
        sta     $0189                           ; 042C
        ldy     #$BB                            ; 042F
        jsr     L0164                           ; 0431
        lda     #$07                            ; 0434
        jsr     L037A                           ; 0436
        lda     $01BB                           ; 0439
        sta     $0F                             ; 043C
        lda     $01BC                           ; 043E
        beq     L0471                           ; 0441
        sta     $0E                             ; 0443
        cmp     $22                             ; 0445
        beq     L0452                           ; 0447
        lda     #$B0                            ; 0449
        sta     $04                             ; 044B
        cli                                     ; 044D
L044E:  lda     $04                             ; 044E
        bmi     L044E                           ; 0450
L0452:  sei                                     ; 0452
        lda     #$55                            ; 0453
        sta     $01BB                           ; 0455
        lda     #$D4                            ; 0458
        sta     $01BC                           ; 045A
        lda     #$AD                            ; 045D
        sta     $01BD                           ; 045F
        lda     VIA2_PCR                        ; 0462
        ora     #$0E                            ; 0465
        sta     VIA2_PCR                        ; 0467
        jsr     L0314                           ; 046A
        dec     $C7                             ; 046D
        bne     L042A                           ; 046F
L0471:  cli                                     ; 0471
        jsr     initdr                          ; 0472
        jmp     endcmd                          ; 0475

; ----------------------------------------------------------------------------
; find a contiguous run of free blocks (interleave 2), allocate in BAM
wsave_alloc:
        lda     #$01                            ; 0478
        sta     $80                             ; 047A
        lda     #$00                            ; 047C
        sta     $81                             ; 047E
L0480:  lda     $81                             ; 0480
        sta     $C1                             ; 0482
        lda     $80                             ; 0484
        sta     $C0                             ; 0486
        jsr     L0550                           ; 0488
L048B:  jsr     L0548                           ; 048B
        php                                     ; 048E
        jsr     next_ts                         ; 048F
        plp                                     ; 0492
        beq     L0480                           ; 0493
        dec     $C2                             ; 0495
        bne     L048B                           ; 0497
        lda     $C1                             ; 0499
        sta     $81                             ; 049B
        lda     $C0                             ; 049D
        sta     $80                             ; 049F
        jsr     L0550                           ; 04A1
L04A4:  jsr     L0548                           ; 04A4
        lda     ($6D),y                         ; 04A7
        eor     $EFE9,x                         ; 04A9
        sta     ($6D),y                         ; 04AC
        ldy     $6F                             ; 04AE
        lda     ($6D),y                         ; 04B0
        sec                                     ; 04B2
        sbc     #$01                            ; 04B3
        sta     ($6D),y                         ; 04B5
        jsr     next_ts                         ; 04B7
        dec     $C2                             ; 04BA
        bne     L04A4                           ; 04BC
        ldy     #$00                            ; 04BE
        sty     $0F                             ; 04C0
        jsr     L0380                           ; 04C2
        lda     #$CA                            ; 04C5
        jsr     wsave_direntry                  ; 04C7
        lda     $C0                             ; 04CA
        jsr     L03B8                           ; 04CC
        lda     $C1                             ; 04CF
        jsr     L03B8                           ; 04D1
        ldy     #$13                            ; 04D4
        lda     $C9                             ; 04D6
        sta     ($6D),y                         ; 04D8
        iny                                     ; 04DA
        lda     $CA                             ; 04DB
        sta     ($6D),y                         ; 04DD
        iny                                     ; 04DF
        lda     $C8                             ; 04E0
        sta     ($6D),y                         ; 04E2
        iny                                     ; 04E4
        lda     #$FF                            ; 04E5
        sta     ($6D),y                         ; 04E7
        ldy     #$1C                            ; 04E9
        lda     $C7                             ; 04EB
        sta     ($6D),y                         ; 04ED
        jmp     L0380                           ; 04EF

; ----------------------------------------------------------------------------
; create directory entry, type $CA (locked, type $0A = warp file)
wsave_direntry:
        pha                                     ; 04F2
        ldy     $0261                           ; 04F3
        sty     $0F                             ; 04F6
        jsr     L0383                           ; 04F8
        lda     #$07                            ; 04FB
        sta     $6E                             ; 04FD
        lda     $0267                           ; 04FF
        sta     $6D                             ; 0502
        ldy     #$02                            ; 0504
        lda     $C1                             ; 0506
        sta     ($6D),y                         ; 0508
        dey                                     ; 050A
        lda     $C0                             ; 050B
        sta     ($6D),y                         ; 050D
        dey                                     ; 050F
        pla                                     ; 0510
        sta     ($6D),y                         ; 0511
        tya                                     ; 0513
        ldy     #$1D                            ; 0514
L0516:  sta     ($6D),y                         ; 0516
        dey                                     ; 0518
        cpy     #$13                            ; 0519
        bne     L0516                           ; 051B
        rts                                     ; 051D

; ----------------------------------------------------------------------------
; next sector, interleave 2, skip track 18; error 72 (DISK FULL) past track 35
next_ts:lda     $81                             ; 051E
        clc                                     ; 0520
        adc     #$02                            ; 0521
        cmp     $C3                             ; 0523
        bcc     L053A                           ; 0525
        and     #$01                            ; 0527
        eor     #$01                            ; 0529
        bne     L053A                           ; 052B
L052D:  inc     $80                             ; 052D
        lda     $80                             ; 052F
        cmp     #$12                            ; 0531
        beq     L052D                           ; 0533
        jsr     L0554                           ; 0535
        lda     #$00                            ; 0538
L053A:  sta     $81                             ; 053A
        cmp     #$24                            ; 053C
        bcc     L0559                           ; 053E
        jsr     L03B6                           ; 0540
        lda     #$72                            ; 0543
        jmp     cmderr                          ; 0545

; ----------------------------------------------------------------------------
L0548:  lda     $80                             ; 0548
        asl     a                               ; 054A
        asl     a                               ; 054B
        tay                                     ; 054C
        jmp     setbam                          ; 054D

; ----------------------------------------------------------------------------
L0550:  ldx     $C7                             ; 0550
        stx     $C2                             ; 0552
L0554:  jsr     maxsec                          ; 0554
        sta     $C3                             ; 0557
L0559:  rts                                     ; 0559

; ----------------------------------------------------------------------------
wsave_dir:
        cli                                     ; 055A
        jsr     initdr                          ; 055B
        lda     #$82                            ; 055E
        ldx     #$12                            ; 0560
        ldy     #$09                            ; 0562
        stx     $C0                             ; 0564
        sty     $C1                             ; 0566
        jsr     wsave_direntry                  ; 0568
L056B:  jsr     L0380                           ; 056B
        jsr     L036C                           ; 056E
        sta     $0F                             ; 0571
        beq     L057C                           ; 0573
        lda     #$07                            ; 0575
        jsr     L037A                           ; 0577
        bne     L056B                           ; 057A
L057C:  jmp     L0471                           ; 057C

; ----------------------------------------------------------------------------
