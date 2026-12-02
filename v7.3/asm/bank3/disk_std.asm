.filenamespace bank3
//----------------------------------------------------------------------------
// Backup: DISK SAVE - STANDARD
//----------------------------------------------------------------------------
// Saves the frozen program with the kernal SAVE in two parts plus a restore part;
// the code that does it runs at $0347.
// ROM $88AA-$8979

backup_disk_std:
        jsr     input_name              // 88AA
        ldy     #$B9                    // 88AD
l88AF:
        lda     rom_88C1-1,y            // 88AF
        sta     $0346,y                 // 88B2
        dey                             // 88B5
        bne     l88AF                   // 88B6
        jsr     $0347                   // 88B8
        jsr     print_cr                // 88BB
        jmp     show_status             // 88BE
// ---- code copied to $0347 before use (185 bytes) ----
rom_88C1:
        .pseudopc $0347 {
        lda     $AF                     // 0347
        sec                             // 0349
        sbc     #$D0                    // 034A
        bcc     r347_0372               // 034C
        tax                             // 034E
        stx     $FD                     // 034F
        inx                             // 0351
        stx     $03CA                   // 0352
        jsr     r347_0388               // 0355
        lda     $AE                     // 0358
        clc                             // 035A
        adc     #$50                    // 035B
        sta     $AE                     // 035D
        lda     $FD                     // 035F
        adc     #$08                    // 0361
        sta     $AF                     // 0363
        jsr     r347_0372               // 0365
        jsr     r347_0388               // 0368
        jsr     r347_03F1               // 036B
        ldy     #$D0                    // 036E
        bne     r347_0376               // 0370
r347_0372:
        ldx     $AE                     // 0372
        ldy     $AF                     // 0374
r347_0376:
        lda     #$01                    // 0376
        sta     $AC                     // 0378
        lda     #$08                    // 037A
        sta     $AD                     // 037C
        lda     #$AC                    // 037E
        dec     $01                     // 0380
        jsr     SAVE                    // 0382
        inc     $01                     // 0385
        rts                             // 0387
r347_0388:
        ldy     #$3A                    // 0388
r347_038A:
        lda     $080C,y                 // 038A
        pha                             // 038D
        lda     $03C5,y                 // 038E
        sta     $080C,y                 // 0391
        pla                             // 0394
        sta     $03C5,y                 // 0395
        dey                             // 0398
        bne     r347_038A               // 0399
        lda     #$47                    // 039B
        sta     $22                     // 039D
        lda     #$08                    // 039F
        sta     $23                     // 03A1
        lda     #$D0                    // 03A3
        sta     $25                     // 03A5
        sty     $24                     // 03A7
        sei                             // 03A9
        ldx     $FD                     // 03AA
        inx                             // 03AC
        inc     $01                     // 03AD
r347_03AF:
        lda     ($22),y                 // 03AF
        pha                             // 03B1
        lda     ($24),y                 // 03B2
        sta     ($22),y                 // 03B4
        pla                             // 03B6
        sta     ($24),y                 // 03B7
        iny                             // 03B9
        bne     r347_03AF               // 03BA
        inc     $23                     // 03BC
        inc     $25                     // 03BE
        dex                             // 03C0
        bne     r347_03AF               // 03C1
        dec     $01                     // 03C3
        rts                             // 03C5
        .byte   $78                     // 03C6
        .byte   $E6                     // 03C7
        .byte   $01                     // 03C8
        .byte   $A2                     // 03C9
        .byte   $20                     // 03CA
        .byte   $A0                     // 03CB
        .byte   $00                     // 03CC
        .byte   $B9                     // 03CD
        .byte   $47                     // 03CE
        .byte   $08                     // 03CF
        .byte   $99                     // 03D0
        .byte   $00                     // 03D1
        .byte   $D0                     // 03D2
        .byte   $C8                     // 03D3
        .byte   $D0                     // 03D4
        .byte   $F7                     // 03D5
        .byte   $EE                     // 03D6
        .byte   $16                     // 03D7
        .byte   $08                     // 03D8
        .byte   $EE                     // 03D9
        .byte   $19                     // 03DA
        .byte   $08                     // 03DB
        .byte   $CA                     // 03DC
        .byte   $D0                     // 03DD
        .byte   $EE                     // 03DE
        .byte   $C6                     // 03DF
        .byte   $01                     // 03E0
        .byte   $20                     // 03E1
        .byte   $38                     // 03E2
        .byte   $08                     // 03E3
        .byte   $C8                     // 03E4
        .byte   $84                     // 03E5
        .byte   $B9                     // 03E6
        .byte   $A9                     // 03E7
        .byte   $08                     // 03E8
        .byte   $48                     // 03E9
        .byte   $A9                     // 03EA
        .byte   $0C                     // 03EB
        .byte   $48                     // 03EC
        .byte   $8A                     // 03ED
        .byte   $4C                     // 03EE
        .byte   $D5                     // 03EF
        .byte   $FF                     // 03F0
r347_03F1:
        lda     $BB                     // 03F1
        bne     r347_03F7               // 03F3
        dec     $BC                     // 03F5
r347_03F7:
        dec     $BB                     // 03F7
        inc     $B7                     // 03F9
        lda     #$31                    // 03FB
        sta     ($BB),y                 // 03FD
        rts                             // 03FF
        }
