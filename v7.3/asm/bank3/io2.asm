.filenamespace bank3
//----------------------------------------------------------------------------
// I/O-2 area ($DFC3-$DFFF when mapped)
//----------------------------------------------------------------------------
// Code that must run from I/O-2 while switching banks, and the bank register table.
// ROM $9FC3-$9FFF

s9FC3:
        dec     $01                     // 9FC3
        jsr     s9FCB+$4000             // 9FC5
        inc     $01                     // 9FC8
        rts                             // 9FCA
s9FCB:
        jsr     k_openser               // 9FCB
        rts                             // 9FCE
e9FCF:
        pha                             // 9FCF
        lda     $DFF2                   // 9FD0
        sta     AR_CTRL                 // 9FD3
        pla                             // 9FD6
        sta     $DFF7                   // 9FD7
        sta     AR_CTRL                 // 9FDA
        rts                             // 9FDD
l9FDE:
        jsr     e9FCF+$4000             // 9FDE
        pla                             // 9FE1
        rti                             // 9FE2
        .byte   $EA,$85,$9E,$68,$20,$CF,$DF,$A5// 9FE3
        .byte   $9E,$60,$18,$00,$08,$10,$18,$20// 9FEB
        .byte   $1A,$EA,$EA,$EA,$EA     // 9FF3
        .text   "LOADER"                // 9FF8
        .byte   $00,$00                 // 9FFE
