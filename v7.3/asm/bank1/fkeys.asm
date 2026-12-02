.filenamespace bank1
//----------------------------------------------------------------------------
// Function keys and line input
//----------------------------------------------------------------------------
// F1-F8 put the texts from fkey_texts into the keyboard buffer.
// ROM $87F5-$897C


// GETIN with function key texts
get_key_fkeys:
        lda     #$00                    // 87F5
        sta     $CA                     // 87F7
        lda     $D6                     // 87F9
        sta     $C9                     // 87FB
        tya                             // 87FD
        pha                             // 87FE
        txa                             // 87FF
        pha                             // 8800
        lda     $D0                     // 8801
        beq     l880B                   // 8803
        jmp     $E63A                   // 8805
l8808:
        jsr     k_scrout                // 8808
l880B:
        ldx     #$0D                    // 880B
l880D:
        lda     e87E8,x                 // 880D
        sta     $0210,x                 // 8810
        dex                             // 8813
        bpl     l880D                   // 8814
        jsr     $0210                   // 8816
        sta     $0292                   // 8819
        sei                             // 881C
        lda     $CF                     // 881D
        beq     l882D                   // 881F
        lda     $CE                     // 8821
        ldx     $0287                   // 8823
        ldy     #$00                    // 8826
        sty     $CF                     // 8828
        jsr     $EA13                   // 882A
l882D:
        jsr     $E5B4                   // 882D
        cmp     #$89                    // 8830
        bne     l8838                   // 8832
        ldx     #$08                    // 8834
        bne     l8884                   // 8836
l8838:
        cmp     #$83                    // 8838
        bne     l884D                   // 883A
        ldx     #$09                    // 883C
        bne     l8884                   // 883E
        nop                             // 8840
        nop                             // 8841
l8842:
        cmp     #$0D                    // 8842
        bne     l8808                   // 8844
        lda     $D3                     // 8846
        sta     $8E                     // 8848
        jmp     $E602                   // 884A
l884D:
        bit     $22                     // 884D
        bpl     l88A7                   // 884F
l8851:
        ldx     #$07                    // 8851
l8853:
        cmp     l889D+2,x               // 8853
        beq     l885D                   // 8856
        dex                             // 8858
        bne     l8853                   // 8859
        beq     l8842                   // 885B
l885D:
        cpx     #$03                    // 885D
        bcs     l8884                   // 885F
        ldy     #$05                    // 8861
        lda     ($D1),y                 // 8863
        cmp     #$22                    // 8865
        bne     l8884                   // 8867
        lda     #$20                    // 8869
l886B:
        dey                             // 886B
        sta     ($D1),y                 // 886C
        bne     l886B                   // 886E
        lda     #$25                    // 8870
        cpx     #$01                    // 8872
        beq     l8878                   // 8874
        lda     #$2F                    // 8876
l8878:
        sta     ($D1),y                 // 8878
        sta     $CE                     // 887A
        sty     $D3                     // 887C
        jsr     s890B                   // 887E
        jmp     l88CA                   // 8881
l8884:
        ldy     #$FF                    // 8884
l8886:
        iny                             // 8886
        lda     fkey_defaults,y         // 8887
        bne     l8886                   // 888A
        dex                             // 888C
        bne     l8886                   // 888D
l888F:
        iny                             // 888F
        lda     fkey_defaults,y         // 8890
        beq     l889B                   // 8893
        inx                             // 8895
        sta     $0276,x                 // 8896
        bne     l888F                   // 8899
l889B:
        stx     $C6                     // 889B
l889D:
        jmp     l880B                   // 889D
fkey_codes:
        .byte   $8A,$87,$85,$86,$88,$8C,$8B// 88A0
l88A7:
        ldx     $D6                     // 88A7
        bne     l88B3                   // 88A9
        cmp     #$91                    // 88AB
        beq     l88BB                   // 88AD
        cmp     #$13                    // 88AF
        beq     l88BB                   // 88B1
l88B3:
        cpx     #$18                    // 88B3
        bne     l88BF                   // 88B5
        cmp     #$11                    // 88B7
        bne     l88BF                   // 88B9
l88BB:
        stx     $8F                     // 88BB
        beq     l88C7                   // 88BD
l88BF:
        cmp     #$87                    // 88BF
        beq     l88D0                   // 88C1
        cmp     #$88                    // 88C3
        bne     l8851                   // 88C5
l88C7:
        jsr     s88DF                   // 88C7
l88CA:
        ldx     #$01                    // 88CA
l88CC:
        stx     $C6                     // 88CC
        bne     l889D                   // 88CE
l88D0:
        jsr     s88DF                   // 88D0
        lda     #$87                    // 88D3
        sta     $0278                   // 88D5
        sta     $0279                   // 88D8
        ldx     #$03                    // 88DB
        bne     l88CC                   // 88DD
s88DF:
        ldy     #$01                    // 88DF
        ldx     #$02                    // 88E1
l88E3:
        lda     d_fkey_chars,x          // 88E3
        cmp     ($D1),y                 // 88E6
        beq     l88F6                   // 88E8
        dex                             // 88EA
        bpl     l88E3                   // 88EB
        ldx     $0166                   // 88ED
        cpx     #$02                    // 88F0
        bcc     l88F6                   // 88F2
        ldx     #$02                    // 88F4
l88F6:
        lda     $8F                     // 88F6
        bmi     l8906                   // 88F8
        lda     d_fkey_chars+6,x        // 88FA
        sta     $A8                     // 88FD
        lda     d_fkey_chars,x          // 88FF
        sta     $AA                     // 8902
        bne     s890B                   // 8904
l8906:
        lda     d_fkey_chars+3,x        // 8906
        sta     ($D1),y                 // 8909
s890B:
        lda     #$0D                    // 890B
        sta     $0277                   // 890D
        rts                             // 8910
d_fkey_chars:
        .byte   $2C,$3A,$3E,$09,$0D,$04,$20,$08// 8911
        .byte   $00                     // 8919

// read a line into $0200
        .errorif ((l84A0-1) >> 8) > (mon_entry >> 8) || ((l9294-1) >> 8) <= (mon_entry >> 8), "input_line: callers on the wrong side of mon_entry"
input_line:
        tsx                             // 891A
        lda     #>mon_entry             // 891B C=1: called from below the monitor (BASIC), C=0: from the monitor
        cmp     $0102,x                 // 891D
        bcs     l8923                   // 8920
        clc                             // 8922
l8923:
        ror     $22                     // 8923
        lda     $EB1D                   // 8925
        cmp     #$04                    // 8928
        bne     l8931                   // 892A
        lda     #$38                    // 892C
        sta     CIA1_TAHI               // 892E
l8931:
        ldx     #$FF                    // 8931
        stx     $8F                     // 8933
        inx                             // 8935
l8936:
        jsr     get_key_fkeys           // 8936
        cmp     #$0D                    // 8939
        beq     l8948                   // 893B
        sta     $0200,x                 // 893D
        inx                             // 8940
        cpx     #$54                    // 8941
        bcc     l8936                   // 8943
        jmp     $A571                   // 8945
l8948:
        lda     #$40                    // 8948
        sta     CIA1_TAHI               // 894A
        jmp     $AACA                   // 894D
fkey_texts:
        .byte   $00                     // 8950
        .text   "%0:*"                  // 8951
        .byte   $00                     // 8955
        .text   "/0:*"                  // 8956
        .byte   $00,$4C,$CF,$22,$22,$2C,$37,$0D// 895A
        .byte   $00,$52,$D5,$3A,$0D,$00,$93,$24// 8962
        .byte   $3A,$2A,$0D,$00,$93,$4C,$C9,$0D// 896A
        .byte   $00,$53,$C1,$22,$00     // 8972
        .text   "MON:"                  // 8977
        .byte   $0D,$00                 // 897B
