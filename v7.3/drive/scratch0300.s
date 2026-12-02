; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: scratch0300.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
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
; @S fast scratch (M-E $0300 + S:name)
scr_entry:
        lda     #$08                            ; 0300
        sta     VIA1_PB                         ; 0302
        lda     #$0A                            ; 0305
        sta     $022A                           ; 0307
        jsr     parse                           ; 030A
        jsr     fs1set                          ; 030D
        jsr     optsch                          ; 0310
        jsr     alldrs                          ; 0313
        lda     #$00                            ; 0316
        sta     $86                             ; 0318
        jsr     ffst                            ; 031A
        bmi     L0388                           ; 031D
; type & $0F == $0A (warp file)? else regular scratch
scr_entry_loop:
        ldy     #$00                            ; 031F
        lda     ($94),y                         ; 0321
        and     #$0F                            ; 0323
        cmp     #$0A                            ; 0325
        beq     L032C                           ; 0327
        jmp     sc15                            ; 0329

; ----------------------------------------------------------------------------
L032C:  jsr     deldir                          ; 032C
        ldy     #$01                            ; 032F
        inc     $86                             ; 0331
        lda     ($94),y                         ; 0333
        sta     $80                             ; 0335
        iny                                     ; 0337
        lda     ($94),y                         ; 0338
        sta     $81                             ; 033A
        ldy     #$1C                            ; 033C
        lda     ($94),y                         ; 033E
        sta     $C0                             ; 0340
; free blocks by computed positions (interleave 2), not by following links
scr_free:
        lda     $80                             ; 0342
        jsr     maxsec                          ; 0344
        sta     $C1                             ; 0347
L0349:  lda     $80                             ; 0349
        asl     a                               ; 034B
        asl     a                               ; 034C
        tay                                     ; 034D
        jsr     setbam                          ; 034E
        jsr     wused                           ; 0351
        dec     $C0                             ; 0354
        beq     scr_wbam                        ; 0356
        lda     $81                             ; 0358
        clc                                     ; 035A
        adc     #$02                            ; 035B
        cmp     $C1                             ; 035D
        bcc     L0371                           ; 035F
        and     #$01                            ; 0361
        eor     #$01                            ; 0363
        bne     L0371                           ; 0365
L0367:  inc     $80                             ; 0367
        lda     $80                             ; 0369
        cmp     #$12                            ; 036B
        beq     L0367                           ; 036D
        lda     #$00                            ; 036F
L0371:  sta     $81                             ; 0371
        beq     scr_free                        ; 0373
        bne     L0349                           ; 0375
; write BAM
scr_wbam:
        lda     #$90                            ; 0377
        ldx     #$04                            ; 0379
        stx     $F9                             ; 037B
        jsr     setjob_x                        ; 037D
        jsr     watjob                          ; 0380
        jsr     ffre                            ; 0383
        bpl     scr_entry_loop                  ; 0386
L0388:  jmp     sc30                            ; 0388

; ----------------------------------------------------------------------------
