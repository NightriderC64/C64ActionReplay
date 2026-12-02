.filenamespace bank1
//----------------------------------------------------------------------------
// Monitor: disassembler and assembler
//----------------------------------------------------------------------------
// Mnemonic and addressing mode tables at mon_tables.
// ROM $9547-$9908

dis_line:
        ldy     #$00                    // 9547
        sty     $D3                     // 9549
        ldy     #$3E                    // 954B
        jsr     s9273                   // 954D
        ldy     #$AD                    // 9550
        jsr     s8E25                   // 9552
        ldy     #$02                    // 9555
l9557:
        jsr     mem_read                // 9557
        sta.abs $00A9,y                 // 955A
        dey                             // 955D
        bpl     l9557                   // 955E
        lda     $A9                     // 9560
        jsr     s9611                   // 9562
        pha                             // 9565
        ldx     $A8                     // 9566
        inx                             // 9568
l9569:
        dex                             // 9569
        bpl     l9578                   // 956A
        jsr     s9179                   // 956C
        jsr     s9179                   // 956F
        jsr     s9179                   // 9572
        jmp     l957E                   // 9575
l9578:
        lda.abs $00A9,y                 // 9578
        jsr     s8E09                   // 957B
l957E:
        iny                             // 957E
        cpy     #$03                    // 957F
        bcc     l9569                   // 9581
        jsr     s9179                   // 9583
        jsr     s9179                   // 9586
        pla                             // 9589
        ldx     #$03                    // 958A
        jsr     s95EF                   // 958C
        ldx     #$06                    // 958F
l9591:
        cpx     #$03                    // 9591
        bne     l95AA                   // 9593
        ldy     $A8                     // 9595
        beq     l95AA                   // 9597
l9599:
        lda     $A7                     // 9599
        cmp     #$E8                    // 959B
        php                             // 959D
        lda.abs $00A9,y                 // 959E
        plp                             // 95A1
        bcs     l95CD                   // 95A2
        jsr     s8E0E                   // 95A4
        dey                             // 95A7
        bne     l9599                   // 95A8
l95AA:
        asl     $A7                     // 95AA
        bcc     l95BC                   // 95AC
        lda     $972C,x                 // 95AE
        jsr     CHROUT                  // 95B1
        lda     $9732,x                 // 95B4
        beq     l95BC                   // 95B7
        jsr     CHROUT                  // 95B9
l95BC:
        dex                             // 95BC
        bne     l9591                   // 95BD
l95BF:
        inc     $A8                     // 95BF
        lda     #$20                    // 95C1
        ldy     $D3                     // 95C3
l95C5:
        sta     ($D1),y                 // 95C5
        iny                             // 95C7
        cpy     #$28                    // 95C8
        bcc     l95C5                   // 95CA
        rts                             // 95CC
l95CD:
        jsr     s95DC                   // 95CD
        pha                             // 95D0
        txa                             // 95D1
        jsr     s8E0E                   // 95D2
        pla                             // 95D5
        jsr     s8E0E                   // 95D6
        jmp     l95BF                   // 95D9
s95DC:
        ldx     $AD                     // 95DC
        tay                             // 95DE
        bpl     l95E2                   // 95DF
        dex                             // 95E1
l95E2:
        sec                             // 95E2
        adc     $AC                     // 95E3
        bcc     l95E8                   // 95E5
        inx                             // 95E7
l95E8:
        clc                             // 95E8
        adc     #$01                    // 95E9
        bne     l95EE                   // 95EB
        inx                             // 95ED
l95EE:
        rts                             // 95EE
s95EF:
        tay                             // 95EF
        lda     mon_tables,y            // 95F0
        sta     $22                     // 95F3
        lda     $969B,y                 // 95F5
        sta     $23                     // 95F8
l95FA:
        lda     #$00                    // 95FA
        ldy     #$05                    // 95FC
l95FE:
        asl     $23                     // 95FE
        rol     $22                     // 9600
        rol                             // 9602
        dey                             // 9603
        bne     l95FE                   // 9604
        adc     #$3F                    // 9606
        jsr     CHROUT                  // 9608
        dex                             // 960B
        bne     l95FA                   // 960C
        jmp     s9179                   // 960E
s9611:
        tay                             // 9611
        lsr                             // 9612
        bcc     l9620                   // 9613
        lsr                             // 9615
        bcs     l9630                   // 9616
        cmp     #$22                    // 9618
        beq     l9630                   // 961A
        and     #$07                    // 961C
        ora     #$80                    // 961E
l9620:
        lsr                             // 9620
        tax                             // 9621
        lda     $96DB,x                 // 9622
        bcs     l962B                   // 9625
        lsr                             // 9627
        lsr                             // 9628
        lsr                             // 9629
        lsr                             // 962A
l962B:
        and     #$0F                    // 962B
        clc                             // 962D
        bne     l9635                   // 962E
l9630:
        sec                             // 9630
        ldy     #$80                    // 9631
        lda     #$00                    // 9633
l9635:
        tax                             // 9635
        php                             // 9636
        lda     $971F,x                 // 9637
        sta     $A7                     // 963A
        and     #$03                    // 963C
        sta     $A8                     // 963E
        tya                             // 9640
        and     #$8F                    // 9641
        tax                             // 9643
        tya                             // 9644
        ldy     #$03                    // 9645
        cpx     #$8A                    // 9647
        beq     l9656                   // 9649
l964B:
        lsr                             // 964B
        bcc     l9656                   // 964C
        lsr                             // 964E
l964F:
        lsr                             // 964F
        ora     #$20                    // 9650
        dey                             // 9652
        bne     l964F                   // 9653
        iny                             // 9655
l9656:
        dey                             // 9656
        bne     l964B                   // 9657
        plp                             // 9659
        rts                             // 965A

// mnemonics and addressing modes
mon_tables:
        .byte   $1C,$8A,$1C,$23,$5D,$8B,$1B,$A1// 965B
        .byte   $9D,$8A,$1D,$23,$9D,$8B,$1D,$A1// 9663
        .byte   $00,$29,$19,$AE,$69,$A8,$19,$23// 966B
        .byte   $24,$53,$1B,$23,$24,$53,$19,$A1// 9673
        .byte   $00,$1A,$5B,$5B,$A5,$69,$24,$24// 967B
        .byte   $AE,$AE,$A8,$AD,$29,$00,$7C,$00// 9683
        .byte   $15,$9C,$6D,$9C,$A5,$69,$29,$53// 968B
        .byte   $84,$13,$34,$11,$A5,$69,$23,$A0// 9693
        .byte   $D8,$62,$5A,$48,$26,$62,$94,$88// 969B
        .byte   $54,$44,$C8,$54,$68,$44,$E8,$94// 96A3
        .byte   $00,$B4,$08,$84,$74,$B4,$28,$6E// 96AB
        .byte   $74,$F4,$CC,$4A,$72,$F2,$A4,$8A// 96B3
        .byte   $00,$AA,$A2,$A2,$74,$74,$74,$72// 96BB
        .byte   $44,$68,$B2,$32,$B2,$00,$22,$00// 96C3
        .byte   $1A,$1A,$26,$26,$72,$72,$88,$C8// 96CB
        .byte   $C4,$CA,$26,$48,$44,$44,$A2,$C8// 96D3
        .byte   $40,$02,$45,$03,$D0,$08,$40,$09// 96DB
        .byte   $30,$22,$45,$33,$D0,$08,$40,$09// 96E3
        .byte   $40,$02,$45,$33,$D0,$08,$40,$09// 96EB
        .byte   $40,$02,$45,$B3,$D0,$08,$40,$09// 96F3
        .byte   $00,$22,$44,$33,$D0,$8C,$44,$00// 96FB
        .byte   $11,$22,$44,$33,$D0,$8C,$44,$9A// 9703
        .byte   $10,$22,$44,$33,$D0,$08,$40,$09// 970B
        .byte   $10,$22,$44,$33,$D0,$08,$40,$09// 9713
        .byte   $62,$13,$78,$A9,$00,$21,$81,$82// 971B
        .byte   $00,$00,$59,$4D,$91,$92,$86,$4A// 9723
        .byte   $85,$9D,$2C,$29,$2C,$23,$28,$24// 972B
        .byte   $59,$00,$58,$24,$24,$00 // 9733
e9739:
        clc                             // 9739
        lda     $A8                     // 973A
        adc     $AC                     // 973C
        sta     $AC                     // 973E
        bcc     l9744                   // 9740
        inc     $AD                     // 9742
l9744:
        lda     $AC                     // 9744
        cmp     $AE                     // 9746
        lda     $AD                     // 9748
        sbc     $AF                     // 974A
        rts                             // 974C

// A / >: assemble
mon_a:
        lda     #$02                    // 974D
        sta     $0166                   // 974F
        jsr     get_addr                // 9752
        beq     l97AD                   // 9755
        ldy     #$02                    // 9757
        lda     ($7A),y                 // 9759
        cmp     #$20                    // 975B
        bne     l9780                   // 975D
        lda     $8E                     // 975F
        cmp     #$12                    // 9761
        bcs     l9780                   // 9763
        ldy     #$FF                    // 9765
l9767:
        iny                             // 9767
        jsr     get_hex_byte            // 9768
        pha                             // 976B
        lda     $7A                     // 976C
        cmp     #$12                    // 976E
        bcs     l9776                   // 9770
        cpy     #$02                    // 9772
        bcc     l9767                   // 9774
l9776:
        pla                             // 9776
        jsr     mem_write               // 9777
        dey                             // 977A
        bpl     l9776                   // 977B
        jmp     l9891                   // 977D
l9780:
        dec     $7A                     // 9780
l9782:
        inc     $7A                     // 9782
        ldy     #$00                    // 9784
        sty     $51                     // 9786
        ldy     #$03                    // 9788
l978A:
        dey                             // 978A
        bmi     l97B0                   // 978B
        lda     ($7A),y                 // 978D
        beq     mon_error               // 978F
        cmp     #$20                    // 9791
        beq     l9782                   // 9793
        sec                             // 9795
        sbc     #$3F                    // 9796
        ldx     #$05                    // 9798
l979A:
        lsr                             // 979A
        ror     $51                     // 979B
        ror     $50                     // 979D
        dex                             // 979F
        bne     l979A                   // 97A0
        beq     l978A                   // 97A2

// ?
mon_error:
        lda     $7A                     // 97A4
        sta     $D3                     // 97A6
        lda     #$3F                    // 97A8
        jsr     CHROUT                  // 97AA
l97AD:
        jmp     mon_loop                // 97AD
l97B0:
        inc     $7A                     // 97B0
        inc     $7A                     // 97B2
        stx     $A6                     // 97B4
        ldx     #$02                    // 97B6
l97B8:
        jsr.abs $0073                   // 97B8
l97BB:
        jsr.abs $0079                   // 97BB
        beq     l97E9                   // 97BE
        cmp     #$24                    // 97C0
        bne     l97E4                   // 97C2
        jsr     s99EB                   // 97C4
        jsr.abs $0073                   // 97C7
l97CA:
        jsr     s91A8                   // 97CA
        bcs     l97BB                   // 97CD
        inc     $A6                     // 97CF
        ldy     $A6                     // 97D1
        cpy     #$03                    // 97D3
        beq     mon_error               // 97D5
        sta.abs $00A9,y                 // 97D7
        lda     #$30                    // 97DA
        jsr     s99EB                   // 97DC
        jsr     s99EB                   // 97DF
        bne     l97CA                   // 97E2
l97E4:
        jsr     s99EB                   // 97E4
        bcc     l97B8                   // 97E7
l97E9:
        stx     $A5                     // 97E9
        cpy     #$02                    // 97EB
        bne     l97F7                   // 97ED
        lda     $AB                     // 97EF
        ldy     $AA                     // 97F1
        sty     $AB                     // 97F3
        sta     $AA                     // 97F5
l97F7:
        ldx     #$00                    // 97F7
        stx     $A9                     // 97F9
l97FB:
        ldx     #$00                    // 97FB
        stx     $9F                     // 97FD
        lda     $A9                     // 97FF
        jsr     s9611                   // 9801
        ldx     $A7                     // 9804
        stx     $64                     // 9806
        tax                             // 9808
        lda     $969B,x                 // 9809
        jsr     s98AA                   // 980C
        lda     mon_tables,x            // 980F
        jsr     s98AA                   // 9812
        ldx     #$06                    // 9815
l9817:
        cpx     #$03                    // 9817
        bne     l982D                   // 9819
        ldy     $A8                     // 981B
        beq     l982D                   // 981D
l981F:
        lda     $A7                     // 981F
        cmp     #$E8                    // 9821
        lda     #$30                    // 9823
        bcs     l9844                   // 9825
        jsr     s98A7                   // 9827
        dey                             // 982A
        bne     l981F                   // 982B
l982D:
        asl     $A7                     // 982D
        bcc     l983F                   // 982F
        lda     $972C,x                 // 9831
        jsr     s98AA                   // 9834
        lda     $9732,x                 // 9837
        beq     l983F                   // 983A
        jsr     s98AA                   // 983C
l983F:
        dex                             // 983F
        bne     l9817                   // 9840
        beq     l984A                   // 9842
l9844:
        jsr     s98A7                   // 9844
        jsr     s98A7                   // 9847
l984A:
        lda     $A5                     // 984A
        cmp     $9F                     // 984C
        beq     l9853                   // 984E
        jmp     l98B4                   // 9850
l9853:
        ldy     $A8                     // 9853
        beq     l9888                   // 9855
        lda     $64                     // 9857
        cmp     #$9D                    // 9859
        bne     l987F                   // 985B
        lda     $AA                     // 985D
        sbc     $AC                     // 985F
        tax                             // 9861
        lda     $AB                     // 9862
        sbc     $AD                     // 9864
        bcc     l9870                   // 9866
        bne     l98C0                   // 9868
        cpx     #$82                    // 986A
        bcs     l98C0                   // 986C
        bcc     l9878                   // 986E
l9870:
        tay                             // 9870
        iny                             // 9871
        bne     l98C0                   // 9872
        cpx     #$82                    // 9874
        bcc     l98C0                   // 9876
l9878:
        dex                             // 9878
        dex                             // 9879
        txa                             // 987A
        ldy     $A8                     // 987B
        bne     l9882                   // 987D
l987F:
        lda.abs $00A9,y                 // 987F
l9882:
        jsr     mem_write               // 9882
        dey                             // 9885
        bne     l987F                   // 9886
l9888:
        lda     $A9                     // 9888
        cmp     #$02                    // 988A
        beq     l9891                   // 988C
        jsr     mem_write               // 988E
l9891:
        jsr     dis_line                // 9891
        jsr     e9739                   // 9894
        ldy     #$41                    // 9897
        jsr     s9270                   // 9899
        ldy     #$AD                    // 989C
        jsr     s8E25                   // 989E
        jsr     s9179                   // 98A1
        jmp     l9137                   // 98A4
s98A7:
        jsr     s98AA                   // 98A7
s98AA:
        stx     $A4                     // 98AA
        ldx     $9F                     // 98AC
        cmp     $50,x                   // 98AE
        beq     l98BB                   // 98B0
        pla                             // 98B2
        pla                             // 98B3
l98B4:
        inc     $A9                     // 98B4
        beq     l98C0                   // 98B6
        jmp     l97FB                   // 98B8
l98BB:
        inc     $9F                     // 98BB
        ldx     $A4                     // 98BD
        rts                             // 98BF
l98C0:
        jmp     mon_error               // 98C0

// @: device, DOS command or status
mon_at:
        beq     l98D7                   // 98C3
        bcs     l98DF                   // 98C5
        sec                             // 98C7
        sbc     #$30                    // 98C8
        cmp     #$08                    // 98CA
        bcs     l98D0                   // 98CC
        lda     #$08                    // 98CE
l98D0:
        sta     $BA                     // 98D0
        jsr.abs $0073                   // 98D2
        bne     l98DF                   // 98D5
l98D7:
        sta     $B7                     // 98D7
        jsr     print_cr                // 98D9
        jmp     l9A2D                   // 98DC
l98DF:
        cmp     #$2A                    // 98DF
        beq     l98E6                   // 98E1
        jmp     l99F6                   // 98E3
l98E6:
        jsr     drv_mem_on              // 98E6
        jsr.abs $0073                   // 98E9
        beq     l9908                   // 98EC
        and     #$0F                    // 98EE
        bne     l98F4                   // 98F0
        lda     #$80                    // 98F2
l98F4:
        tax                             // 98F4
        tay                             // 98F5
        jsr.abs $0073                   // 98F6
        beq     l9902                   // 98F9
        and     #$0F                    // 98FB
        bne     l9901                   // 98FD
        lda     #$80                    // 98FF
l9901:
        tay                             // 9901
l9902:
        stx     $0161                   // 9902
        sty     $0162                   // 9905
l9908:
        rts                             // 9908
