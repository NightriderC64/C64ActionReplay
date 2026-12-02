; da65 V2.19 - Git 2fa92f9
; Created:    2026-12-01 19:23:19
; Input file: boot0150.bin
; Page:       1


        .setcpu "6502"

; ----------------------------------------------------------------------------
L0300           := $0300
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
; M-E entry: receive page $0300 and jump there
boot:   sei                                     ; 0150
        jsr     clk_busy                        ; 0151
        lda     #$7A                            ; 0154
        sta     VIA1_DDRB                       ; 0156
        jsr     chksum                          ; 0159
        jsr     rx_page                         ; 015C
        jmp     L0300                           ; 015F

; ----------------------------------------------------------------------------
; 2-bit receive of 256 bytes to $0300,Y ($0189 = page)
rx_page:ldy     #$00                            ; 0162
; receive starting with Y (Y=$FF: one byte to $00FF)
rx_y:   lda     #$00                            ; 0164
        sta     VIA1_PB                         ; 0166
L0169:  lda     VIA1_PB                         ; 0169
        bne     L0169                           ; 016C
        php                                     ; 016E
        lda     VIA1_PB                         ; 016F
        asl     a                               ; 0172
        plp                                     ; 0173
        eor     VIA1_PB                         ; 0174
        asl     a                               ; 0177
        asl     a                               ; 0178
        asl     a                               ; 0179
        nop                                     ; 017A
        nop                                     ; 017B
        nop                                     ; 017C
        eor     VIA1_PB                         ; 017D
        asl     a                               ; 0180
        nop                                     ; 0181
        nop                                     ; 0182
        nop                                     ; 0183
        eor     VIA1_PB                         ; 0184
        sta     L0300,y                         ; 0187
        iny                                     ; 018A
        bne     L0169                           ; 018B
; CLK low = drive busy
clk_busy:
        lda     #$08                            ; 018D
        sta     VIA1_PB                         ; 018F
        rts                                     ; 0192

; ----------------------------------------------------------------------------
