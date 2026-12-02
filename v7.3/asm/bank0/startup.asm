.filenamespace bank0
//----------------------------------------------------------------------------
// Reset and the start menu
//----------------------------------------------------------------------------
// F1 CONFIGURE MEMORY, F3 NORMAL RESET, F5 UTILITIES (bank 3), F7 INSTALL FASTLOAD (bank 1).
// ROM $8060-$8186


// A=0: cold start
cold_start:
        lda     #$00                    // 8060
.label warm_start = * + 1
        bit     $01A9                   // 8062
        sta     $0200                   // 8065
        sei                             // 8068
        ldx     #$FF                    // 8069
        txs                             // 806B
        cld                             // 806C
        tax                             // 806D
        beq     l8073                   // 806E
        jsr     s8560                   // 8070
l8073:
        jsr     k_ioinit                // 8073
        ldx     #$00                    // 8076
        lda     CIA1_PRB                // 8078
        and     #$04                    // 807B
        beq     l8089                   // 807D
        lda     CIA1_PRB                // 807F
        and     #$20                    // 8082
        bne     l808C                   // 8084
        jmp     l813E                   // 8086
l8089:
        jmp     l8187                   // 8089
l808C:
        jsr     s8150                   // 808C
        jsr     k_cint                  // 808F
        cli                             // 8092
        jsr     b_initv                 // 8093
        jsr     b_initcz                // 8096
        jsr     print_title             // 8099
        lda     #$37                    // 809C
        sta     $01                     // 809E
        sta     $C0                     // 80A0
        ldx     $0200                   // 80A2
        bne     l80AE                   // 80A5
        inx                             // 80A7
        jsr     s8572                   // 80A8
        jmp     start_menu              // 80AB
l80AE:
        jsr     s9DE8                   // 80AE
        jsr     print_menu              // 80B1
        jmp     warm_start              // 80B4

// M: monitor (bank 1)
menu_monitor:
        lda     $DFED                   // 80B7
        ldx     $0878                   // 80BA
        jsr     bank_call+1             // 80BD
        .word   $801E                   // 80C0 -> bank 1: jt_monitor
l80C2:
        bcs     l80CB                   // 80C2
        sei                             // 80C4
        ldx     #$FB                    // 80C5
        txs                             // 80C7
        jmp     menu_restart            // 80C8
l80CB:
        jmp     e800C                   // 80CB
start_menu:
        jsr     print_title             // 80CE
        jsr     print_inline_y          // 80D1
        .byte   $0D,$0D,$0D,$01,$0A     // 80D4
        .text   "F1*CONFIGURE MEMORY"   // 80D9
        .byte   $0D,$0D,$01,$0A         // 80EC
        .text   "F3*NORMAL RESET"       // 80F0
        .byte   $0D,$0D,$01,$0A         // 80FF
        .text   "F5*UTILITIES"          // 8103
        .byte   $0D,$0D,$01,$0A         // 810F
        .text   "F7*INSTALL FASTLOAD"   // 8113
        .byte   $00                     // 8126
l8127:
        cli                             // 8127
        jsr     wait_key                // 8128
        ldx     #$01                    // 812B
        cmp     #$85                    // 812D
        beq     l8183                   // 812F
        dex                             // 8131
        cmp     #$86                    // 8132
        beq     l8183                   // 8134
        cmp     #$87                    // 8136
        beq     l814B                   // 8138
        cmp     #$88                    // 813A
        bne     l8127                   // 813C
l813E:
        ldx     #$01                    // 813E
        jsr     s8572                   // 8140
        jsr     s8560                   // 8143
        jsr     bank_call+1             // 8146
        .word   $8009                   // 8149 -> bank 1: jt_cold
l814B:
        jsr     bank_call+3             // 814B
        .word   $8021                   // 814E -> bank 3: jt_utilities
s8150:
        lda     #$00                    // 8150
        tay                             // 8152
l8153:
        sta.abs $0002,y                 // 8153
        sta     $0201,y                 // 8156
        sta     $0300,y                 // 8159
        iny                             // 815C
        bne     l8153                   // 815D
        ldx     #$3C                    // 815F
        ldy     #$03                    // 8161
        stx     $B2                     // 8163
        sty     $B3                     // 8165
        lda     #$A0                    // 8167
        sta     $0284                   // 8169
        sta     $C2                     // 816C
        lda     #$08                    // 816E
        sta     $0282                   // 8170
        lsr                             // 8173
        sta     $0288                   // 8174
        ldy     #$1F                    // 8177
l8179:
        lda     $FD30,y                 // 8179
        sta     $0314,y                 // 817C
        dey                             // 817F
        bpl     l8179                   // 8180
        rts                             // 8182
l8183:
        bit     $C5                     // 8183
        bvc     l8183                   // 8185
