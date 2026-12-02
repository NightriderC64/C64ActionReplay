.filenamespace bank0
//----------------------------------------------------------------------------
// Keyboard, screen swap and bank 0 service routines
//----------------------------------------------------------------------------
// ROM $87EC-$88F5

s87EC:
        sei                             // 87EC
        ldx     #$2E                    // 87ED
l87EF:
        lda     $0890,x                 // 87EF
        sta     $D000,x                 // 87F2
        dex                             // 87F5
        bpl     l87EF                   // 87F6
        lda     CIA2_PRA                // 87F8
        and     #$FC                    // 87FB
        ora     $08D0                   // 87FD
        sta     CIA2_PRA                // 8800
        lda     $08A1                   // 8803
        ora     #$10                    // 8806
        sta     VIC_CR1                 // 8808
        lda     #$F0                    // 880B
        sta     VIC_IRQEN               // 880D
        lda     #$0F                    // 8810
        sta     VIC_IRQ                 // 8812
l8815:
        rts                             // 8815
s8816:
        jsr     s87EC                   // 8816
        jsr     s8876                   // 8819
        jsr     s8896                   // 881C
s881F:
        ldx     #$D8                    // 881F
l8821:
        lda     #<e88F6                 // 8821
        ldy     #>e88F6                 // 8823
        bne     s882B                   // 8825
l8827:
        lda     #<e8929                 // 8827
        ldy     #>e8929                 // 8829
s882B:
        sta     $0100                   // 882B
        lda     $A9                     // 882E
        pha                             // 8830
        lda     $AA                     // 8831
        pha                             // 8833
        lda     $0100                   // 8834
        sta     $A9                     // 8837
        sty     $AA                     // 8839
        sei                             // 883B
        ldy     #$00                    // 883C
l883E:
        lda     ($A9),y                 // 883E
        sta     $0100,y                 // 8840
        iny                             // 8843
        cpy     #$D0                    // 8844
        bne     l883E                   // 8846
        pla                             // 8848
        sta     $AA                     // 8849
        pla                             // 884B
        sta     $A9                     // 884C
        ldy     #$00                    // 884E
        jmp     $0100                   // 8850
l8853:
        jsr     s8876                   // 8853
        lda     #>(CRAM+$0800)          // 8856
        ldy     #$08                    // 8858
        bne     s8888                   // 885A
l885C:
        lda     #$08                    // 885C
        ldy     #>(CRAM+$0800)          // 885E
        jsr     s8888                   // 8860
s8863:
        lda     #>cram_page_9E          // 8863
        ldy     #$08                    // 8865
        jsr     s8885                   // 8867
        ldx     #$0E                    // 886A
l886C:
        lda     $08F0,x                 // 886C
        sta     $082D,x                 // 886F
        dex                             // 8872
        bpl     l886C                   // 8873
        rts                             // 8875
s8876:
        ldx     #$0E                    // 8876
l8878:
        lda     $082D,x                 // 8878
        sta     $08F0,x                 // 887B
        dex                             // 887E
        bpl     l8878                   // 887F
        lda     #$08                    // 8881
        ldy     #>cram_page_9E          // 8883
s8885:
        ldx     #$01                    // 8885
.label s8888 = * + 1
        bit     $02A2                   // 8887
        jmp     e8015                   // 888A
l888D:
        lda     #$02                    // 888D
        ldy     #>(CRAM+$0200)          // 888F
        ldx     #$08                    // 8891
l8893:
        jmp     e8012                   // 8893
s8896:
        lda     #$04                    // 8896
        ldy     #>(CRAM+$0400)          // 8898
        ldx     #$06                    // 889A
        bne     l8893                   // 889C

// F7 SCREEN
menu_f7_screen:
        jsr     s8816                   // 889E
        cli                             // 88A1
l88A2:
        jsr     GETIN                   // 88A2
        beq     l88A2                   // 88A5
        ldx     #$00                    // 88A7
        cmp     #$86                    // 88A9
        beq     l88B2                   // 88AB
        inx                             // 88AD
        cmp     #$87                    // 88AE
        bne     s88BD                   // 88B0
l88B2:
        lda     VIC_BORDER,x            // 88B2
        adc     #$00                    // 88B5
        sta     VIC_BORDER,x            // 88B7
        jmp     l88A2                   // 88BA
s88BD:
        jsr     s8896                   // 88BD
        jsr     s8863                   // 88C0
        ldx     #$0E                    // 88C3
l88C5:
        lda     VIC_BORDER,x            // 88C5
        sta     $08B0,x                 // 88C8
        dex                             // 88CB
        bpl     l88C5                   // 88CC
        jsr     k_ioinit                // 88CE
        jsr     $E5A0                   // 88D1
s88D4:
        lda     #$01                    // 88D4
        ldx     #$06                    // 88D6
        ldy     #$06                    // 88D8
        sta     $0286                   // 88DA
        stx     VIC_BORDER              // 88DD
        sty     VIC_BG0                 // 88E0
        jmp     l9DCF                   // 88E3
l88E6:
        lda     #$E3                    // 88E6
        pha                             // 88E8
        lda     #$7B                    // 88E9
        pha                             // 88EB
        php                             // 88EC
        lda     #$01                    // 88ED
        ldx     #$02                    // 88EF
        ldy     #$03                    // 88F1
        jmp     freeze_nmi+ULTIMAX      // 88F3 enter the freeze code like an NMI (ultimax)
