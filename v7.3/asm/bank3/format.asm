.filenamespace bank3
//----------------------------------------------------------------------------
// F5 FORMAT and the DOS command helpers
//----------------------------------------------------------------------------
// Asks for DISK NAME and ID NUMBER and sends N:name,id through the bank 2 wedge.
// ROM $8067-$80E6


// F5 FORMAT: N:name,id
format_disk:
        lda     #$4E                    // 8067
        sta     $033C                   // 8069
        lda     #$3A                    // 806C
        sta     $033D                   // 806E
        jsr     print_inline            // 8071
        .text   "DISK NAME:"            // 8074
        .byte   $A0                     // 807E
        ldx     #$0B                    // 807F
        ldy     #$1A                    // 8081
        jsr     bank_call               // 8083
        .word   $805D                   // 8086 -> bank 0
        bne     l808D                   // 8088
        jmp     menu_restart            // 808A
l808D:
        sta     $FB                     // 808D
        tay                             // 808F
        dey                             // 8090
l8091:
        lda     ($BB),y                 // 8091
        sta     $033E,y                 // 8093
        dey                             // 8096
        bpl     l8091                   // 8097
        jsr     print_inline            // 8099
        .text   "ID NUMBER:"            // 809C
        .byte   $A0                     // 80A6
        ldx     #$0B                    // 80A7
        ldy     #$0C                    // 80A9
        jsr     bank_call               // 80AB
        .word   $805D                   // 80AE -> bank 0
        ldx     $FB                     // 80B0
        tay                             // 80B2
        beq     l80C8                   // 80B3
        lda     #$2C                    // 80B5
        sta     $033E,x                 // 80B7
        inx                             // 80BA
        ldy     #$00                    // 80BB
l80BD:
        lda     ($BB),y                 // 80BD
        sta     $033E,x                 // 80BF
        inx                             // 80C2
        iny                             // 80C3
        cpy     #$02                    // 80C4
        bne     l80BD                   // 80C6
l80C8:
        inx                             // 80C8
        inx                             // 80C9
        txa                             // 80CA
        ldx     #$3C                    // 80CB
        ldy     #$03                    // 80CD
        jsr     SETNAM                  // 80CF
        lda     #$00                    // 80D2
        sta     $9D                     // 80D4

// send the name at $033C to the bank 2 @ wedge, wait for a key
send_wedge_cmd:
        jsr     bank_call+2             // 80D6
        .word   $810F                   // 80D9 -> bank 2: jt_wedge
        jsr     UNLSN                   // 80DB
        jmp     press_key               // 80DE

// empty command -> the wedge prints the drive status
show_status:
        lda     #$00                    // 80E1
        sta     $B7                     // 80E3
        beq     send_wedge_cmd          // 80E5
