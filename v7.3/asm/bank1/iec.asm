.filenamespace bank1
//----------------------------------------------------------------------------
// IEC helpers: TALK/LISTEN, open, error channel
//----------------------------------------------------------------------------
// ROM $897D-$89EB

e897D:
        jsr     UNTLK                   // 897D
        lda     #$6F                    // 8980
        sta     $B9                     // 8982
talk_sa:
        lda     $BA                     // 8984
        jsr     TALK                    // 8986
        lda     $B9                     // 8989
        jmp     TKSA                    // 898B
listen_sa:
        lda     $BA                     // 898E
        jsr     LISTEN                  // 8990
        lda     #$6F                    // 8993
        jmp     SECOND                  // 8995

// open and read the error channel
open_status:
        lda     #$08                    // 8998
        ldy     $B7                     // 899A
        beq     l89CD                   // 899C
        lda     #$09                    // 899E
        ldx     $BA                     // 89A0
        cpx     #$08                    // 89A2
        bcs     l89A8                   // 89A4
        ldx     #$08                    // 89A6
l89A8:
        lda     #$03                    // 89A8
        ldy     #$60                    // 89AA
        jsr     SETLFS                  // 89AC
        jsr     CLALL                   // 89AF
        jsr     s89D6                   // 89B2
        bcs     l89CD                   // 89B5
        jsr     bank_call+5             // 89B7
        .word   OPEN                    // 89BA -> kernal (cartridge off): OPEN
        jsr     talk_sa                 // 89BC
        jsr     ACPTR                   // 89BF
        sta     $AE                     // 89C2
        lda     $90                     // 89C4
        lsr                             // 89C6
        lsr                             // 89C7
        bcc     l89D0                   // 89C8
        jsr     $F704                   // 89CA
l89CD:
        jmp     $E1D1                   // 89CD
l89D0:
        jsr     ACPTR                   // 89D0
        sta     $AF                     // 89D3
l89D5:
        rts                             // 89D5
s89D6:
        lda     #$00                    // 89D6
        sta     $90                     // 89D8
        jsr     listen_sa               // 89DA
        lda     #$49                    // 89DD
        jsr     CIOUT                   // 89DF
        jsr     UNLSN                   // 89E2
        lda     $90                     // 89E5
        bpl     l89D5                   // 89E7
        jmp     k_err_devnp             // 89E9
