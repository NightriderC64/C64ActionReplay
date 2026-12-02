.filenamespace bank0
//----------------------------------------------------------------------------
// L TURBO LINKER and K SPRITE KILLER
//----------------------------------------------------------------------------
// ROM $8FF1-$90F1


// L: TURBO LINKER
menu_linker:
        jsr     s9D11                   // 8FF1
        jsr     bank_call+1             // 8FF4
        .word   $8024                   // 8FF7 -> bank 1: jt_tape_load
        jsr     print_inline_y          // 8FF9
        .byte   $0D,$4F,$4B,$0D,$00     // 8FFC
        jmp     l9168                   // 9001

// K: SPRITE KILLER
menu_sprite_killer:
        jsr     print_inline_y          // 9004
        .text   "COLLISION TYPE: A*SPRITE/SPRITE"// 9007
        .byte   $0D,$01,$10             // 9026
        .text   "B*SPRITE/BKGRND"       // 9029
        .byte   $0D,$01,$10             // 9038
        .text   "C*BOTH"                // 903B
        .byte   $00                     // 9041
        ldx     #$43                    // 9042
        jsr     s9DBB                   // 9044
        ldy     #$1E                    // 9047
        sty     $A0                     // 9049
        sty     $A1                     // 904B
        ldx     #$04                    // 904D
        dec     $FB                     // 904F
        beq     l9061                   // 9051
        inc     $A0                     // 9053
        inc     $A1                     // 9055
        ldx     #$02                    // 9057
        dec     $FB                     // 9059
        beq     l9061                   // 905B
        dec     $A1                     // 905D
        ldx     #$06                    // 905F
l9061:
        txa                             // 9061
        eor     #$FF                    // 9062
        and     $088C                   // 9064
        sta     $088C                   // 9067
        sta     $088A                   // 906A
        ldx     #$06                    // 906D
l906F:
        lda     l90D0+2,x               // 906F
        sta     $3F,x                   // 9072
        dex                             // 9074
        bne     l906F                   // 9075
        stx     $8D                     // 9077
        stx     $8E                     // 9079
        lda     #$04                    // 907B
        sta     $8F                     // 907D
        jsr     s8816                   // 907F
        lda     #$92                    // 9082
        ldy     #$90                    // 9084
        jsr     s882B                   // 9086
        jsr     s88BD                   // 9089
l908C:
        jsr     s90D9                   // 908C
        jmp     press_key               // 908F
e9092:
        inc     $01                     // 9092
l9094:
        ldy     #$01                    // 9094
l9096:
        inc     $8E                     // 9096
        bne     l909E                   // 9098
        inc     $8F                     // 909A
        beq     l90D0                   // 909C
l909E:
        lda     ($8E),y                 // 909E
        cmp     $A0                     // 90A0
        beq     l90A8                   // 90A2
        cmp     $A1                     // 90A4
        bne     l9096                   // 90A6
l90A8:
        iny                             // 90A8
        lda     ($8E),y                 // 90A9
        cmp     #$D0                    // 90AB
        bne     l9094                   // 90AD
        ldy     #$00                    // 90AF
        lda     ($8E),y                 // 90B1
        ldx     #$02                    // 90B3
l90B5:
        cmp     $40,x                   // 90B5
        beq     l90BE                   // 90B7
        dex                             // 90B9
        bpl     l90B5                   // 90BA
        bmi     l9094                   // 90BC
l90BE:
        inc     $8D                     // 90BE
        lda     $43,x                   // 90C0
        sta     ($8E),y                 // 90C2
        iny                             // 90C4
        lda     #$00                    // 90C5
        sta     ($8E),y                 // 90C7
        iny                             // 90C9
        lda     #$EA                    // 90CA
        sta     ($8E),y                 // 90CC
        bne     l9094                   // 90CE
l90D0:
        dec     $01                     // 90D0
        rts                             // 90D2
        .byte   $AD,$AE,$AC,$A9,$A2,$A0 // 90D3
s90D9:
        jsr     print_inline_y          // 90D9
        .byte   $0D                     // 90DC
        .text   "OCCURRENCES: "         // 90DD
        .byte   $00                     // 90EA
        ldx     $8D                     // 90EB
        lda     #$00                    // 90ED
        jmp     b_linprt                // 90EF
