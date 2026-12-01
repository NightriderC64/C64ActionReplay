; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: warpload0400.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0383           := $0383
L0385           := $0385
L03AC           := $03AC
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
; warp load exec ($0400)
warp_entry:
        jmp     warp_load                       ; 0400

; ----------------------------------------------------------------------------
        lda     #$B0                            ; 0403
        jsr     L0385                           ; 0405
        plp                                     ; 0408
        bne     warp_entry                      ; 0409
        lda     $0E                             ; 040B
        sta     $18                             ; 040D
        lda     $0F                             ; 040F
        sta     $19                             ; 0411
; chain (sector by sector) loader exec ($0413)
chain_loader:
        lda     VIA2_T1LH                       ; 0413
        ldy     #$01                            ; 0416
        sty     VIA2_T1H                        ; 0418
        sta     VIA2_T1LH                       ; 041B
        lda     $18                             ; 041E
        ldx     $19                             ; 0420
L0422:  sta     $0E                             ; 0422
        stx     $0F                             ; 0424
        jsr     L0383                           ; 0426
        ldy     #$FF                            ; 0429
        lda     $0700                           ; 042B
        bne     L0433                           ; 042E
        ldy     $0701                           ; 0430
L0433:  dey                                     ; 0433
        sty     $C0                             ; 0434
        tya                                     ; 0436
        jsr     L03B8                           ; 0437
        ldy     #$02                            ; 043A
L043C:  lda     $0700,y                         ; 043C
        jsr     L03B8                           ; 043F
        dec     $C0                             ; 0442
        bne     L043C                           ; 0444
        ldx     $0701                           ; 0446
        lda     $0700                           ; 0449
        bne     L0422                           ; 044C
        jsr     L03B8                           ; 044E
        jsr     L03AC                           ; 0451
        cli                                     ; 0454
        rts                                     ; 0455

; ----------------------------------------------------------------------------
; read warp track sectors (interleave 2), send 80x4 6-bit values per sector
warp_load:
        jsr     zone_for_trk                    ; 0456
L0459:  jsr     warp_rdsec                      ; 0459
        lda     #$00                            ; 045C
        sta     VIA1_PB                         ; 045E
        nop                                     ; 0461
        nop                                     ; 0462
        lda     #$08                            ; 0463
        sta     VIA1_PB                         ; 0465
        bit     $80                             ; 0468
        lda     #$00                            ; 046A
        sta     VIA1_PB                         ; 046C
        nop                                     ; 046F
        lda     #$08                            ; 0470
        sta     VIA1_PB                         ; 0472
        ldy     #$50                            ; 0475
L0477:  lda     #$00                            ; 0477
        sta     VIA1_PB                         ; 0479
        ldx     $0146,y                         ; 047C
        stx     VIA1_PB                         ; 047F
        lda     tx2_tab,x                       ; 0482
        sta     VIA1_PB                         ; 0485
        asl     a                               ; 0488
        and     #$0F                            ; 0489
        sta     VIA1_PB                         ; 048B
        ldx     $0700,y                         ; 048E
        stx     VIA1_PB                         ; 0491
        lda     tx2_tab,x                       ; 0494
        sta     VIA1_PB                         ; 0497
        asl     a                               ; 049A
        and     #$0F                            ; 049B
        sta     VIA1_PB                         ; 049D
        ldx     $0751,y                         ; 04A0
        stx     VIA1_PB                         ; 04A3
        lda     tx2_tab,x                       ; 04A6
        sta     VIA1_PB                         ; 04A9
        asl     a                               ; 04AC
        and     #$0F                            ; 04AD
        sta     VIA1_PB                         ; 04AF
        ldx     $07A2,y                         ; 04B2
        stx     VIA1_PB                         ; 04B5
        lda     tx2_tab,x                       ; 04B8
        sta     VIA1_PB                         ; 04BB
        asl     a                               ; 04BE
        and     #$0F                            ; 04BF
        sta     VIA1_PB                         ; 04C1
        lda     #$08                            ; 04C4
        sta     VIA1_PB                         ; 04C6
        dey                                     ; 04C9
        bpl     L0477                           ; 04CA
        lda     $0196                           ; 04CC
        bne     warp_done                       ; 04CF
        lda     $0F                             ; 04D1
        clc                                     ; 04D3
        adc     #$02                            ; 04D4
        cmp     $15                             ; 04D6
        bcc     L04E0                           ; 04D8
        and     #$01                            ; 04DA
        eor     #$01                            ; 04DC
        beq     warp_step                       ; 04DE
L04E0:  sta     $0F                             ; 04E0
        lda     $8C                             ; 04E2
; decode table base (table interleaved with code, $04E4-$05E3)
warp_dectab:
        bne     L04E8                           ; 04E4
        dec     $8D                             ; 04E6
L04E8:  dec     $8C                             ; 04E8
        lda     $8C                             ; 04EA
        ora     $8D                             ; 04EC
        bne     L04F3                           ; 04EE
; count done or read error: re-init DOS
warp_done:
        jmp     dskint_tables                   ; 04F0

; ----------------------------------------------------------------------------
L04F3:  jmp     L0459                           ; 04F3

; ----------------------------------------------------------------------------
; step to next track (skip 18)
warp_step:
        ldx     #$02                            ; 04F6
L04F8:  lda     VIA2_PB                         ; 04F8
        sec                                     ; 04FB
        rol     a                               ; 04FC
        and     #$03                            ; 04FD
        eor     VIA2_PB                         ; 04FF
        sta     VIA2_PB                         ; 0502
        ldy     #$0A                            ; 0505
L0507:  lda     #$C7                            ; 0507
        sec                                     ; 0509
L050A:  sbc     #$01                            ; 050A
        bcs     L050A                           ; 050C
        dey                                     ; 050E
        bne     L0507                           ; 050F
        dex                                     ; 0511
        bne     L04F8                           ; 0512
        inc     $0E                             ; 0514
        inc     $22                             ; 0516
        lda     $0E                             ; 0518
        cmp     #$12                            ; 051A
        beq     warp_step                       ; 051C
        jsr     zone_for_trk                    ; 051E
        lda     #$00                            ; 0521
        beq     L04E0                           ; 0523
L0525:  .byte   $15,$13,$12,$11                 ; 0525
L0529:  .byte   $60,$40,$20,$00,$00,$01,$02,$FF ; 0529
        .byte   $03,$04,$FF,$FF,$FF,$05,$06,$FF ; 0531
        .byte   $07,$08,$FF,$FF,$09,$0A,$0B,$FF ; 0539
        .byte   $0C,$0D,$FF,$FF,$FF,$FF,$FF,$FF ; 0541
        .byte   $0E,$0F,$FF,$FF,$20,$21,$22,$FF ; 0549
        .byte   $23,$24,$FF,$FF,$FF,$25,$26,$FF ; 0551
        .byte   $27,$28,$FF,$FF,$29,$2A,$2B     ; 0559
; ----------------------------------------------------------------------------
; speed zone / sectors per track
set_zone:
        cpx     #$1F                            ; 0560
        adc     #$00                            ; 0562
        tay                                     ; 0564
        lda     VIA2_PB                         ; 0565
        and     #$9F                            ; 0568
        ora     L0529,y                         ; 056A
        sta     VIA2_PB                         ; 056D
        lda     L0525,y                         ; 0570
        sta     $15                             ; 0573
        rts                                     ; 0575

; ----------------------------------------------------------------------------
        .byte   $2C,$2D,$FF,$2E,$2F,$FF,$FF,$40 ; 0576
        .byte   $41,$42,$FF,$43,$44,$FF,$FF,$FF ; 057E
        .byte   $FF,$FF,$FF,$45,$46,$FF,$FF,$47 ; 0586
        .byte   $48,$49,$FF,$4A,$4B,$FF,$FF,$FF ; 058E
        .byte   $4C,$4D,$FF,$4E,$4F,$FF,$FF,$60 ; 0596
        .byte   $61,$62,$FF,$63,$FF,$FF,$FF,$FF ; 059E
        .byte   $FF,$FF,$FF,$FF,$FF,$FF,$FF,$64 ; 05A6
        .byte   $65,$66,$FF,$67,$68,$FF,$FF,$FF ; 05AE
        .byte   $69,$6A,$FF,$6B,$6C,$FF,$FF,$6D ; 05B6
        .byte   $6E,$6F                         ; 05BE
; ----------------------------------------------------------------------------
; read one warp sector: 320 disk bytes -> 320 6-bit values, XOR chain checksum
warp_rdsec:
        lda     VIA2_PCR                        ; 05C0
        ora     #$0E                            ; 05C3
        sta     VIA2_PCR                        ; 05C5
        lda     #$03                            ; 05C8
        sta     $8F                             ; 05CA
L05CC:  jsr     find_hdr                        ; 05CC
        bcs     L0622                           ; 05CF
        ldx     #$03                            ; 05D1
L05D3:  bvc     L05D3                           ; 05D3
        clv                                     ; 05D5
        lda     VIA2_PA                         ; 05D6
        lda     #$00                            ; 05D9
        dex                                     ; 05DB
        bne     L05D3                           ; 05DC
        ldy     #$4F                            ; 05DE
L05E0:  bvc     L05E0                           ; 05E0
        clv                                     ; 05E2
        ldx     VIA2_PA                         ; 05E3
        eor     warp_dectab,x                   ; 05E6
        sta     $0146,y                         ; 05E9
L05EC:  bvc     L05EC                           ; 05EC
        clv                                     ; 05EE
        ldx     VIA2_PA                         ; 05EF
        eor     warp_dectab,x                   ; 05F2
        sta     $0700,y                         ; 05F5
L05F8:  bvc     L05F8                           ; 05F8
        clv                                     ; 05FA
        ldx     VIA2_PA                         ; 05FB
        eor     warp_dectab,x                   ; 05FE
        sta     $0751,y                         ; 0601
L0604:  bvc     L0604                           ; 0604
        clv                                     ; 0606
        ldx     VIA2_PA                         ; 0607
        eor     warp_dectab,x                   ; 060A
        sta     $07A2,y                         ; 060D
        dey                                     ; 0610
        bpl     L05E0                           ; 0611
L0613:  bvc     L0613                           ; 0613
        clv                                     ; 0615
        ldx     VIA2_PA                         ; 0616
        eor     warp_dectab,x                   ; 0619
        beq     L0624                           ; 061C
        dec     $8F                             ; 061E
        bpl     L05CC                           ; 0620
L0622:  lda     #$6F                            ; 0622
L0624:  sta     $0196                           ; 0624
        sta     $0750                           ; 0627
        sta     $07A1                           ; 062A
        sta     $07F2                           ; 062D
        lda     VIA2_PCR                        ; 0630
        and     #$FD                            ; 0633
        sta     VIA2_PCR                        ; 0635
        rts                                     ; 0638

; ----------------------------------------------------------------------------
find_hdr:
        lda     #$07                            ; 0639
        sta     $31                             ; 063B
L063D:  jsr     L0675                           ; 063D
L0640:  bvc     L0640                           ; 0640
        clv                                     ; 0642
        lda     VIA2_PA                         ; 0643
        cmp     $24                             ; 0646
        bne     L063D                           ; 0648
        iny                                     ; 064A
L064B:  bvc     L064B                           ; 064B
        clv                                     ; 064D
        lda     VIA2_PA                         ; 064E
        sta     ($30),y                         ; 0651
        iny                                     ; 0653
        cpy     #$04                            ; 0654
        bne     L064B                           ; 0656
        ldy     #$02                            ; 0658
        jsr     gcr_hdr                         ; 065A
        ldx     $54                             ; 065D
        cpx     $0F                             ; 065F
        bne     L063D                           ; 0661
        beq     L0675                           ; 0663
tx2_tab:.byte   $00,$01,$00,$01,$02,$03,$02,$03 ; 0665
        .byte   $00,$01,$00,$01,$02,$03,$02,$03 ; 066D
; ----------------------------------------------------------------------------
L0675:  ldx     #$64                            ; 0675
L0677:  lda     VIA2_PB                         ; 0677
        bpl     L0695                           ; 067A
        dey                                     ; 067C
        bne     L0677                           ; 067D
        dex                                     ; 067F
        bne     L0677                           ; 0680
        sec                                     ; 0682
        rts                                     ; 0683

; ----------------------------------------------------------------------------
        .byte   $04,$04,$05,$04,$05,$06,$07,$06 ; 0684
        .byte   $07,$04,$05,$04,$05,$06,$07,$06 ; 068C
        .byte   $07                             ; 0694
; ----------------------------------------------------------------------------
L0695:  lda     VIA2_PA                         ; 0695
        clv                                     ; 0698
        ldy     #$00                            ; 0699
        clc                                     ; 069B
        rts                                     ; 069C

; ----------------------------------------------------------------------------
        .byte   $09,$08,$09,$0A,$0B,$0A,$0B,$08 ; 069D
        .byte   $08,$09,$08,$09,$0A,$0B,$0A,$0B ; 06A5
        .byte   $08,$09,$08,$09,$0A,$0B,$0A,$0B ; 06AD
; ----------------------------------------------------------------------------
zone_for_trk:
        ldx     $0E                             ; 06B5
        lda     #$00                            ; 06B7
        cpx     #$12                            ; 06B9
        adc     #$00                            ; 06BB
        cpx     #$19                            ; 06BD
        adc     #$00                            ; 06BF
        jmp     set_zone                        ; 06C1

; ----------------------------------------------------------------------------
        .byte   $FF,$0C,$0D,$0C,$0D,$0E,$0F,$0E ; 06C4
        .byte   $0F,$0C,$0D,$0C,$0D,$0E,$0F,$0E ; 06CC
        .byte   $0F                             ; 06D4
; from here on: bytes of the following ROM data (1581 code), not used
overlap_1581:
        .byte   $78,$A9,$D8,$8D,$01,$40,$A5,$4C ; 06D5
        .byte   $AE,$8B,$02,$85,$0B,$20,$36,$05 ; 06DD
        .byte   $AD,$00,$03,$D0,$03,$AC,$01,$03 ; 06E5
        .byte   $84,$10,$88,$98,$20,$72,$05,$A0 ; 06ED
        .byte   $02,$B9,$00,$03,$20,$72,$05,$D0 ; 06F5
        .byte   $F8,$AE,$01                     ; 06FD
