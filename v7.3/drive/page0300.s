; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: page0300.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0162           := $0162
L0164           := $0164
L0206           := $0206
L05A3           := $05A3
L05BD           := $05BD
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
; save SP, LED on, receive $0205 more pages into $0400.., JMP ($0206)
stage1: tsx                                     ; 0300
        stx     L033D                           ; 0301
        dey                                     ; 0304
        sty     $02AF                           ; 0305
        iny                                     ; 0308
        sty     $11                             ; 0309
        iny                                     ; 030B
        sty     $1C                             ; 030C
        lda     #$20                            ; 030E
        sta     VIA2_T1LH                       ; 0310
        jsr     setlds                          ; 0313
        sei                                     ; 0316
        ldx     $0205                           ; 0317
        lda     #$04                            ; 031A
        sta     $0189                           ; 031C
L031F:  jsr     L0162                           ; 031F
        inc     $0189                           ; 0322
        dex                                     ; 0325
        bne     L031F                           ; 0326
        lda     $0208                           ; 0328
        sta     sep_patch                       ; 032B
        jmp     (L0206)                         ; 032E

; ----------------------------------------------------------------------------
; LOAD exec ($0331): command loop
track_loader:
        jsr     L05BD                           ; 0331
; read cmd,T,S: $E0=read track, $80=read sector, else upload more code
cmd_loop:
        jsr     rx_byte                         ; 0334
        bmi     L0345                           ; 0337
        sta     $026C                           ; 0339
        .byte   $A2                             ; 033C
L033D:  eor     $9A                             ; 033D
        jsr     fast                            ; 033F
        jmp     endcmd                          ; 0342

; ----------------------------------------------------------------------------
L0345:  tax                                     ; 0345
        jsr     rx_byte2                        ; 0346
        sta     $0E                             ; 0349
        sta     $08                             ; 034B
        jsr     rx_byte2                        ; 034D
        sta     $09                             ; 0350
        sta     $0F                             ; 0352
        txa                                     ; 0354
        cmp     #$E0                            ; 0355
        bne     L0360                           ; 0357
        ldx     #$01                            ; 0359
        jsr     do_job                          ; 035B
        bcc     cmd_loop                        ; 035E
L0360:  cmp     #$80                            ; 0360
        bne     L0367                           ; 0362
        jmp     L0600                           ; 0364

; ----------------------------------------------------------------------------
L0367:  lda     #$B0                            ; 0367
        jmp     L05A3                           ; 0369

; ----------------------------------------------------------------------------
; receive one byte -> A
rx_byte:ldy     #$00                            ; 036C
        sty     $0189                           ; 036E
rx_byte2:
        dey                                     ; 0371
        jsr     L0164                           ; 0372
        lda     $FF                             ; 0375
        sty     $FF                             ; 0377
        rts                                     ; 0379

; ----------------------------------------------------------------------------
; receive 256 bytes to page A
rx_page_a:
        sta     $0189                           ; 037A
        jmp     L0162                           ; 037D

; ----------------------------------------------------------------------------
; A=$90 write job
job_90: lda     #$90                            ; 0380
        .byte   $2C                             ; 0382
; A=$80 read job
job_80: lda     #$80                            ; 0383
        ldx     #$04                            ; 0385
; X=buffer, A=job, run with 1MHz, back in fast mode
do_job: stx     $F9                             ; 0387
        pha                                     ; 0389
        lda     $11                             ; 038A
        bne     L0393                           ; 038C
        lda     #$B0                            ; 038E
        jsr     L0396                           ; 0390
L0393:  pla                                     ; 0393
        sta     $11                             ; 0394
L0396:  sei                                     ; 0396
        jsr     setjob_x                        ; 0397
        jsr     fast                            ; 039A
        cli                                     ; 039D
        jsr     watjob                          ; 039E
; 1571: 1 MHz (STA/BIT $1801 patched by separator)
slow:   sei                                     ; 03A1
        lda     VIA1_PA                         ; 03A2
        and     #$DF                            ; 03A5
; opcode byte overwritten with the separator: ',' = BIT (1541), $8D = STA (1571)
sep_patch:
        sta     VIA1_PA                         ; 03A7
        clc                                     ; 03AA
        rts                                     ; 03AB

; ----------------------------------------------------------------------------
; 1571: 2 MHz
fast:   lda     #$20                            ; 03AC
        ora     VIA1_PA                         ; 03AE
        bne     sep_patch                       ; 03B1
; send $00
tx_00:  lda     #$00                            ; 03B3
        .byte   $2C                             ; 03B5
; send $FF
tx_ff:  lda     #$FF                            ; 03B6
; send A (2-bit), ends with CLK low
tx_byte:sty     $10                             ; 03B8
        tay                                     ; 03BA
        and     #$0F                            ; 03BB
        tax                                     ; 03BD
        tya                                     ; 03BE
        lsr     a                               ; 03BF
        lsr     a                               ; 03C0
        lsr     a                               ; 03C1
        lsr     a                               ; 03C2
        tay                                     ; 03C3
        lda     tx_tab,x                        ; 03C4
        ldx     #$00                            ; 03C7
        stx     VIA1_PB                         ; 03C9
L03CC:  ldx     VIA1_PB                         ; 03CC
        bne     L03CC                           ; 03CF
        sta     VIA1_PB                         ; 03D1
        asl     a                               ; 03D4
        and     #$0F                            ; 03D5
        sta     VIA1_PB                         ; 03D7
        lda     tx_tab,y                        ; 03DA
        sta     VIA1_PB                         ; 03DD
        asl     a                               ; 03E0
        and     #$0F                            ; 03E1
        sta     VIA1_PB                         ; 03E3
        ldy     $10                             ; 03E6
        lda     #$08                            ; 03E8
        iny                                     ; 03EA
        sta     VIA1_PB                         ; 03EB
        rts                                     ; 03EE

; ----------------------------------------------------------------------------
tx_tab: .byte   $0F,$07,$0D,$05,$0B,$03,$09,$01 ; 03EF
        .byte   $0E,$06,$0C,$04,$0A,$02,$08,$00 ; 03F7
        .byte   $20                             ; 03FF
