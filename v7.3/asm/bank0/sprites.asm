.filenamespace bank0
//----------------------------------------------------------------------------
// V VIEW SPRITES (sprite editor)
//----------------------------------------------------------------------------
// Keys B M W I O R F 1-4 L S Q, see sprite_keys.
// ROM $969E-$99B0


// V: VIEW SPRITES
menu_view_sprites:
        lda     $087C                   // 969E
        ldx     $087D                   // 96A1
        bne     l96D8                   // 96A4
        lda     $0871                   // 96A6
        ora     #$20                    // 96A9
        tax                             // 96AB
        lda     $08A5                   // 96AC
        beq     l96D8                   // 96AF
        ldx     $0872                   // 96B1
        inx                             // 96B4
        inx                             // 96B5
        inx                             // 96B6
        stx     $8F                     // 96B7
        ldy     #$F8                    // 96B9
        sty     $8E                     // 96BB
        ldy     #$FF                    // 96BD
l96BF:
        iny                             // 96BF
        lsr                             // 96C0
        bcc     l96BF                   // 96C1
        jsr     $02B3                   // 96C3
        tay                             // 96C6
        ldx     $0871                   // 96C7
        lda     #$00                    // 96CA
l96CC:
        cpy     #$00                    // 96CC
        beq     l96D8                   // 96CE
        adc     #$3F                    // 96D0
        dey                             // 96D2
        bcc     l96CC                   // 96D3
        inx                             // 96D5
        bcs     l96CC                   // 96D6
l96D8:
        sta     $8E                     // 96D8
        stx     $8F                     // 96DA
        lda     #$C1                    // 96DC
        ldx     #$FE                    // 96DE
        sta     $0318                   // 96E0
        stx     $0319                   // 96E3
        ldx     #$0D                    // 96E6
l96E8:
        lda     vic_regs+$21,x          // 96E8
        sta     VIC_BG0,x               // 96EB
        dex                             // 96EE
        bne     l96E8                   // 96EF
        stx     $45                     // 96F1
        inx                             // 96F3
        stx     $46                     // 96F4
        lda     $0877                   // 96F6
        sta     $BA                     // 96F9
        jsr     s8876                   // 96FB
        jsr     e99B1                   // 96FE
l9701:
        ldx     #$FB                    // 9701
        txs                             // 9703
        jsr     s989C                   // 9704
l9707:
        jsr     s9827                   // 9707
        nop                             // 970A
l970B:
        jsr     e99B1                   // 970B
l970E:
        lda     #<l9701                 // 970E
        ldy     #>l9701                 // 9710
        jsr     s9C91                   // 9712
        cli                             // 9715
        lda     $C5                     // 9716
        cmp     #$2C                    // 9718
        beq     l9720                   // 971A
        cmp     #$2F                    // 971C
        bne     l9739                   // 971E
l9720:
        lsr                             // 9720
        lda     $8E                     // 9721
        bcs     l972F                   // 9723
        adc     #$40                    // 9725
        sta     $8E                     // 9727
        bcc     l9707                   // 9729
        inc     $8F                     // 972B
        bcs     l9707                   // 972D
l972F:
        sbc     #$40                    // 972F
        sta     $8E                     // 9731
        bcs     l9707                   // 9733
        dec     $8F                     // 9735
        bcc     l9707                   // 9737
l9739:
        jsr     GETIN                   // 9739
        ldx     #$0D                    // 973C
l973E:
        cmp     sprite_keys,x           // 973E
        beq     l9748                   // 9741
        dex                             // 9743
        bpl     l973E                   // 9744
        bmi     l970E                   // 9746
l9748:
        txa                             // 9748
        asl                             // 9749
        tax                             // 974A
        lda     #>(l970B-1)             // 974B
        pha                             // 974D
        lda     #<(l970B-1)             // 974E
        pha                             // 9750
        lda     sprite_handlers+1,x     // 9751
        pha                             // 9754
        lda     sprite_handlers,x       // 9755
        pha                             // 9758
        ldy     #$3E                    // 9759
        ldx     #$00                    // 975B
        stx     $02                     // 975D
        rts                             // 975F
sprite_keys:
        .text   "BMWIORF1234LSQ"        // 9760

// RTS dispatch table (address - 1)
sprite_handlers:
        .word   e9820-1                 // 976E
        .word   e97F7-1                 // 9770
        .word   l97E1-1                 // 9772
        .word   l97DF-1                 // 9774
        .word   l97D5-1                 // 9776
        .word   e979A-1                 // 9778
        .word   l97BB-1                 // 977A
        .word   e9960-1                 // 977C
        .word   e9978-1                 // 977E
        .word   e9970-1                 // 9780
        .word   e9974-1                 // 9782
        .word   e9A11-1                 // 9784
        .word   l99E1+1-1               // 9786
        .word   e978A-1                 // 9788
e978A:
        jsr     s8863                   // 978A
        lda     $8E                     // 978D
        ldx     $8F                     // 978F
        sta     $087C                   // 9791
        stx     $087D                   // 9794
        jmp     e800C                   // 9797
e979A:
        ldx     #$00                    // 979A
l979C:
        ldy     #$03                    // 979C
l979E:
        lda     #$01                    // 979E
l97A0:
        ror     $0900,x                 // 97A0
        bit     $45                     // 97A3
        bpl     l97AD                   // 97A5
        php                             // 97A7
        ror     $0900,x                 // 97A8
        rol                             // 97AB
        plp                             // 97AC
l97AD:
        rol                             // 97AD
        bcc     l97A0                   // 97AE
        pha                             // 97B0
        inx                             // 97B1
        dey                             // 97B2
        bne     l979E                   // 97B3
        cpx     #$3F                    // 97B5
        bcc     l979C                   // 97B7
        bcs     l97C1                   // 97B9
l97BB:
        lda     ($C1),y                 // 97BB
        pha                             // 97BD
        dey                             // 97BE
        bpl     l97BB                   // 97BF
l97C1:
        ldy     #$3C                    // 97C1
l97C3:
        pla                             // 97C3
        sta     ($C1),y                 // 97C4
        pla                             // 97C6
        sta     $0901,y                 // 97C7
        pla                             // 97CA
        sta     $0902,y                 // 97CB
        dey                             // 97CE
        dey                             // 97CF
        dey                             // 97D0
        bpl     l97C3                   // 97D1
        bmi     l97EC                   // 97D3
l97D5:
        lda     $0800,y                 // 97D5
        sta     ($C1),y                 // 97D8
        dey                             // 97DA
        bpl     l97D5                   // 97DB
        bmi     l97EC                   // 97DD
l97DF:
        dec     $02                     // 97DF
l97E1:
        lda     ($C1),y                 // 97E1
        eor     #$FF                    // 97E3
        and     $02                     // 97E5
        sta     ($C1),y                 // 97E7
        dey                             // 97E9
        bpl     l97E1                   // 97EA
l97EC:
        ldy     #$3E                    // 97EC
l97EE:
        lda     ($C1),y                 // 97EE
        jsr     $02A7                   // 97F0
        dey                             // 97F3
        bpl     l97EE                   // 97F4
        rts                             // 97F6
e97F7:
        lda     $45                     // 97F7
        eor     #$FE                    // 97F9
l97FB:
        sta     $45                     // 97FB
        sta     $D01C                   // 97FD
        ldx     #$0B                    // 9800
        ldy     #$20                    // 9802
        and     #$FF                    // 9804
        bpl     l9814                   // 9806
        jsr     print_at                // 9808
        .text   "MULTCOL"               // 980B
        .byte   $00                     // 9812
        rts                             // 9813
l9814:
        jsr     print_at                // 9814
        .text   "STANDRD"               // 9817
        .byte   $00                     // 981E
        rts                             // 981F
e9820:
        lda     $8F                     // 9820
        clc                             // 9822
        adc     #$40                    // 9823
        sta     $8F                     // 9825
s9827:
        dec     $8F                     // 9827
        ldy     #$40                    // 9829
l982B:
        jsr     $02B3                   // 982B
        sta     $0800,y                 // 982E
        iny                             // 9831
        bne     l982B                   // 9832
        inc     $8F                     // 9834
l9836:
        jsr     $02B3                   // 9836
        cpy     #$40                    // 9839
        bcs     l9840                   // 983B
        sta     $0800,y                 // 983D
l9840:
        sta     ($C1),y                 // 9840
        iny                             // 9842
        bne     l9836                   // 9843
        ldx     #$0B                    // 9845
        ldy     #$0F                    // 9847
        jsr     s9D87                   // 9849
        lda     $8F                     // 984C
        sta     $02                     // 984E
        ldx     $8E                     // 9850
        jsr     s987A                   // 9852
        asl     $02                     // 9855
        rol                             // 9857
        asl     $02                     // 9858
        rol                             // 985A
        and     #$03                    // 985B
        eor     #$03                    // 985D
        clc                             // 985F
        adc     #$30                    // 9860
        sta     $05C3                   // 9862
        ldy     #$00                    // 9865
        lda     $8F                     // 9867
        cmp     #$0A                    // 9869
        bcc     l9875                   // 986B
        ldx     #$30                    // 986D
l986F:
        dey                             // 986F
        bne     l986F                   // 9870
        dex                             // 9872
        bne     l986F                   // 9873
l9875:
        sty     $C6                     // 9875
        jmp     SCNKEY                  // 9877
s987A:
        pha                             // 987A
        lda     #$24                    // 987B
        jsr     CHROUT                  // 987D
        pla                             // 9880
        jsr     s9885                   // 9881
        txa                             // 9884
s9885:
        pha                             // 9885
        lsr                             // 9886
        lsr                             // 9887
        lsr                             // 9888
        lsr                             // 9889
        jsr     s9890                   // 988A
        pla                             // 988D
        and     #$0F                    // 988E
s9890:
        clc                             // 9890
        adc     #$30                    // 9891
        cmp     #$3A                    // 9893
        bcc     l9899                   // 9895
        adc     #$06                    // 9897
l9899:
        jmp     CHROUT                  // 9899
s989C:
        jsr     k_clrscr                // 989C
        ldy     #$22                    // 989F
        sei                             // 98A1
l98A2:
        lda     vic_regs-1,y            // 98A2
        sta     $CFFF,y                 // 98A5
        dey                             // 98A8
        bne     l98A2                   // 98A9
l98AB:
        lda     #$A0                    // 98AB
        sta     $0400,y                 // 98AD
        sta     $0440,y                 // 98B0
        iny                             // 98B3
        bne     l98AB                   // 98B4
        jsr     s9962                   // 98B6
        ldx     #$07                    // 98B9
l98BB:
        txa                             // 98BB
        clc                             // 98BC
        adc     #$20                    // 98BD
        sta     $07F8,x                 // 98BF
        dex                             // 98C2
        bpl     l98BB                   // 98C3
        ldx     #$08                    // 98C5
        ldy     #$11                    // 98C7
        jsr     print_at                // 98C9
        .byte   $90                     // 98CC
        .text   "^^^^^^"                // 98CD
        .byte   $0D,$0D,$0D             // 98D3
        .text   " B*BANK: 1"            // 98D6
        .byte   $01,$0A                 // 98E0
        .text   "M*MODE:"               // 98E2
        .byte   $0D,$0D                 // 98E9
        .text   " <  >*SCROLL"          // 98EB
        .byte   $01,$08                 // 98F7
        .text   "1 TO 4*COLOURS"        // 98F9
        .byte   $0D,$0D,$0D,$01,$09     // 9907
        .text   "L*LOAD    W*WIPE"      // 990C
        .byte   $0D,$01,$09             // 991C
        .text   "S*SAVE    I*INVERSE"   // 991F
        .byte   $0D,$01,$09             // 9932
        .text   "O*OOPS    R*MIRROR"    // 9935
        .byte   $0D,$01,$09             // 9947
        .text   "Q*QUIT    F*FLIP"      // 994A
        .byte   $00                     // 995A
        lda     $45                     // 995B
        jmp     l97FB                   // 995D
e9960:
        inc     $46                     // 9960
s9962:
        lda     $46                     // 9962
        ldx     #$00                    // 9964
l9966:
        sta     $D840,x                 // 9966
        sta     $D800,x                 // 9969
        inx                             // 996C
        bne     l9966                   // 996D
        rts                             // 996F
e9970:
        inc     $D025                   // 9970
        rts                             // 9973
e9974:
        inc     $D026                   // 9974
        rts                             // 9977
e9978:
        ldx     #$07                    // 9978
l997A:
        inc     $D027,x                 // 997A
        dex                             // 997D
        bpl     l997A                   // 997E
        rts                             // 9980
// VIC register values $D000-$D02E
vic_regs:
        .byte   $80,$80,$20,$48,$48,$48,$70,$48// 9981
        .byte   $A0,$3C,$E8,$48,$10,$48,$38,$48// 9989
        .byte   $C0,$1B,$99,$00,$00,$FE,$C8,$10// 9991
        .byte   $15,$7F,$F0,$00,$FE,$10,$00,$00// 9999
        .byte   $00,$07,$00,$00,$01,$06,$05,$02// 99A1
        .byte   $00,$00,$00,$00,$00,$00,$00,$00// 99A9
