; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: save0400.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0300           := $0300
L036C           := $036C
L0387           := $0387
L03A1           := $03A1
L03AC           := $03AC
L0600           := $0600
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
; E0 job (buffer 1): runs in the job loop with head on track $08
save_job:
        lda     #$0A                            ; 0400
        sta     $32                             ; 0402
        lsr     a                               ; 0404
        sta     $31                             ; 0405
        jsr     L03A1                           ; 0407
; receive one 256-byte block from the C64 into $0500
save_rx:jsr     L0600                           ; 040A
        jsr     L03AC                           ; 040D
; $0500[0] = blocks left after this one (0 = last), $0500[1] = last block size
save_link:
        lda     ($30),y                         ; 0410
        bne     save_next                       ; 0412
; last block: link = 00, (size-1)
save_last:
        ldx     $0501                           ; 0414
        dex                                     ; 0417
        stx     $81                             ; 0418
        tya                                     ; 041A
        sta     $80                             ; 041B
        beq     save_write                      ; 041D
; allocate next T/S (nxtts) for the link
save_next:
        lda     #$02                            ; 041F
        jsr     gethdr_a                        ; 0421
        jsr     nxtts_1                         ; 0424
; store link in $0500[0..1], write sector ($0300 = ROM write routine copy)
save_write:
        ldy     #$01                            ; 0427
L0429:  lda     $80,y                           ; 0429
        sta     ($30),y                         ; 042C
        dey                                     ; 042E
        bpl     L0429                           ; 042F
        jsr     L0300                           ; 0431
        inc     $B6                             ; 0434
        lda     $81                             ; 0436
        sta     $0B                             ; 0438
; next sector on the same track -> loop inside the job
save_sametrk:
        lda     $80                             ; 043A
        cmp     $0A                             ; 043C
        beq     save_job                        ; 043E
        sta     $0A                             ; 0440
; track change: end job (status 1)
save_jobend:
        lda     #$01                            ; 0442
        bit     $03A7                           ; 0444
        bpl     L044C                           ; 0447
        jmp     job_ok_1571                     ; 0449

; ----------------------------------------------------------------------------
L044C:  jmp     job_ok                          ; 044C

; ----------------------------------------------------------------------------
; SAVE exec ($044F)
save_entry:
        ldx     #$01                            ; 044F
        stx     $82                             ; 0451
        stx     $83                             ; 0453
; receive block count; check free blocks ($02FA/$02FC)
save_count:
        jsr     L036C                           ; 0455
        tax                                     ; 0458
        ldy     $02FC                           ; 0459
        bne     save_ok                         ; 045C
        dex                                     ; 045E
        cpx     $02FA                           ; 045F
        bcc     save_ok                         ; 0462
; DISK FULL: release CLK+DATA, re-init DOS (no file closed!)
save_full:
        sty     VIA1_PB                         ; 0464
        jmp     dskint_tables                   ; 0467

; ----------------------------------------------------------------------------
; enough space: CLK stays low
save_ok:jsr     L03AC                           ; 046A
        lda     #$05                            ; 046D
        sta     $0189                           ; 046F
        lda     $03A7                           ; 0472
        asl     a                               ; 0475
        lda     #$08                            ; 0476
        bcc     L047C                           ; 0478
        lda     #$06                            ; 047A
L047C:  sta     $69                             ; 047C
; copy ROM write routine to $0300, receiver $0162.. to $0600
save_patch:
        ldx     #$74                            ; 047E
L0480:  lda     wright,x                        ; 0480
        bcc     L0488                           ; 0483
        lda     wright_1571,x                   ; 0485
L0488:  sta     $02FF,x                         ; 0488
        lda     $0161,x                         ; 048B
        sta     $05FF,x                         ; 048E
        dex                                     ; 0491
        bne     L0480                           ; 0492
        lda     #$60                            ; 0494
        bcs     L049B                           ; 0496
        sta     $0364                           ; 0498
L049B:  sta     $0374                           ; 049B
; T/S of the block OPEN allocated -> job 2 header ($0A/$0B)
save_firstts:
        jsr     getact                          ; 049E
        asl     a                               ; 04A1
        tax                                     ; 04A2
        lda     $06,x                           ; 04A3
        sta     $0A                             ; 04A5
        lda     $07,x                           ; 04A7
        sta     $0B                             ; 04A9
        bit     $03A7                           ; 04AB
        bpl     save_seek                       ; 04AE
        cli                                     ; 04B0
        jsr     initdr_6                        ; 04B1
        lda     $0A                             ; 04B4
        sta     $80                             ; 04B6
        lda     $0B                             ; 04B8
        sta     $81                             ; 04BA
        jsr     wfree                           ; 04BC
; seek track, then run the E0 job track by track
save_seek:
        lda     #$40                            ; 04BF
        sta     $02F9                           ; 04C1
        lda     #$B0                            ; 04C4
        ldx     #$02                            ; 04C6
        jsr     L0387                           ; 04C8
        jsr     L03AC                           ; 04CB
        cli                                     ; 04CE
; loop: $0A = next track (0 = done)
save_trkloop:
        lda     $0A                             ; 04CF
        beq     save_close                      ; 04D1
        sta     $08                             ; 04D3
        lda     #$E0                            ; 04D5
        sta     $01                             ; 04D7
L04D9:  lda     $01                             ; 04D9
        bmi     L04D9                           ; 04DB
        cmp     #$02                            ; 04DD
        bcc     save_trkloop                    ; 04DF
; job error >= 2: error message, idle
save_error:
        ldx     #$02                            ; 04E1
        jmp     cmder2                          ; 04E3

; ----------------------------------------------------------------------------
; copy stub to $0201: JSR clsdir / JSR mapout / JMP frechn
save_close:
        ldx     #$09                            ; 04E6
L04E8:  lda     L04F3,x                         ; 04E8
        sta     $0200,x                         ; 04EB
        dex                                     ; 04EE
        bne     L04E8                           ; 04EF
        .byte   $4C                             ; 04F1
        .byte   $01                             ; 04F2
L04F3:  .byte   $02                             ; 04F3
; the 9-byte close stub (runs at $0201)
save_stub:
        jsr     clsdir                          ; 04F4
        jsr     mapout                          ; 04F7
        jmp     frechn                          ; 04FA

; ----------------------------------------------------------------------------
