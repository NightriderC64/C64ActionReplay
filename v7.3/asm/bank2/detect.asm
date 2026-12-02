.filenamespace bank2
//----------------------------------------------------------------------------
// Drive type detection
//----------------------------------------------------------------------------
// M-R $FFFE and $1801.
// ROM $89D1-$8A2E


// M-R $FFFE: 0 -> no fastload, $03 -> 1581; else M-R $1801 -> 1541/1571.
// Result in $1F (and A): $80 1581, $40 1571, $20 1541, 0 none
detect_drive:
        ldy     #$00                    // 89D1
        sty     $1F                     // 89D3
        lda     $BA                     // 89D5
        cmp     #$08                    // 89D7
        bcc     l8A0B                   // 89D9
        cmp     #$0C                    // 89DB
        bcs     l8A0B                   // 89DD
        lda     #$FE                    // 89DF
        ldy     #$FF                    // 89E1
        jsr     mem_read_byte           // 89E3
        beq     l8A0B                   // 89E6
        cmp     #$03                    // 89E8
        beq     l8A09                   // 89EA
        lda     #$01                    // 89EC
        ldy     #$18                    // 89EE
        jsr     mem_read_byte           // 89F0
        tay                             // 89F3
        beq     l8A04                   // 89F4
        and     #$DF                    // 89F6
        sta     $1E                     // 89F8
        iny                             // 89FA
        beq     l8A04                   // 89FB
        tya                             // 89FD
        and     #$78                    // 89FE
        cmp     #$38                    // 8A00
        beq     l8A07                   // 8A02
l8A04:
        sec                             // 8A04
        ror     $1F                     // 8A05
l8A07:
        ror     $1F                     // 8A07
l8A09:
        ror     $1F                     // 8A09
l8A0B:
        lda     $1F                     // 8A0B
        rts                             // 8A0D

// M-R A/Y, 1 byte, return it
mem_read_byte:
        pha                             // 8A0E
        jsr     send_mr                 // 8A0F
        pla                             // 8A12
        bcc     l8A1A                   // 8A13
        pla                             // 8A15
        pla                             // 8A16
        lda     #$00                    // 8A17
        rts                             // 8A19
l8A1A:
        jsr     CIOUT                   // 8A1A
        tya                             // 8A1D
        ldx     #$01                    // 8A1E
        jsr     ciout_ax                // 8A20
        jsr     UNLSN                   // 8A23
        jsr     talk_cmd_byte           // 8A26
        pha                             // 8A29
        jsr     UNTLK                   // 8A2A
        pla                             // 8A2D
        rts                             // 8A2E
