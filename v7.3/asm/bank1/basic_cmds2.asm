.filenamespace bank1
//----------------------------------------------------------------------------
// MONITOR, PLIST/SLIST (listing to printer), MERGE, AUTO
//----------------------------------------------------------------------------
// ROM $8641-$87F4

cmd_monitor:
        lda     $DFED                   // 8641
        ldx     #$00                    // 8644
        jmp     mon_entry               // 8646
wait_key:
        cli                             // 8649
        jsr     GETIN                   // 864A
        cmp     #$00                    // 864D
        beq     wait_key                // 864F
        rts                             // 8651

// directory to the printer
dir_print:
        lda     #$01                    // 8652
        ldx     #$F6                    // 8654
        ldy     #$DF                    // 8656
        jsr     SETNAM                  // 8658
        lda     #$03                    // 865B
        sta     $BD                     // 865D
        bne     l866B                   // 865F
cmd_slist:
        lda     #$03                    // 8661
l8663:
.label cmd_plist = * + 1
        bit     $04A9                   // 8663
        sta     $BD                     // 8666
        jsr     get_filename            // 8668
l866B:
        jsr     open_status             // 866B
        jsr     CLRCHN                  // 866E
        lda     #$04                    // 8671
        ldx     $BD                     // 8673
        ldy     #$FF                    // 8675
        jsr     SETLFS                  // 8677
        lda     #$00                    // 867A
        jsr     SETNAM                  // 867C
        jsr     OPEN                    // 867F
        lda     #$89                    // 8682
        ldy     #$86                    // 8684
        jsr     s870E                   // 8686
l8689:
        lda     CIA1_PRB                // 8689
        bpl     l86B5                   // 868C
        and     #$10                    // 868E
        beq     l8689                   // 8690
        jsr     s86D8                   // 8692
        bcs     l86B5                   // 8695
        jsr     CLRCHN                  // 8697
        ldx     #$04                    // 869A
        jsr     CHKOUT                  // 869C
        ldy     #$FF                    // 869F
        sty     $14                     // 86A1
        sty     $15                     // 86A3
        iny                             // 86A5
        sty     $01FD                   // 86A6
        iny                             // 86A9
        sty     $0F                     // 86AA
        sty     $60                     // 86AC
        lda     #$FC                    // 86AE
        sta     $5F                     // 86B0
        jmp     $A6D4                   // 86B2
l86B5:
        ldx     #$04                    // 86B5
        jsr     CHKOUT                  // 86B7
        jsr     print_cr                // 86BA
        lda     #$04                    // 86BD
        jsr     CLOSE                   // 86BF
s86C2:
        jsr     set_vectors             // 86C2
        lda     #$03                    // 86C5
        jsr     CLOSE                   // 86C7
        ldx     #$01                    // 86CA
        stx     $01FC                   // 86CC
        stx     $01FD                   // 86CF
        dex                             // 86D2
        stx     $C6                     // 86D3
        jmp     CLRCHN                  // 86D5
s86D8:
        jsr     CLRCHN                  // 86D8
        ldx     #$03                    // 86DB
        jsr     CHKIN                   // 86DD
        ldy     #$00                    // 86E0
l86E2:
        jsr     CHRIN                   // 86E2
        sta     $01FC,y                 // 86E5
        ldx     $90                     // 86E8
        bne     l8709                   // 86EA
        cpy     #$04                    // 86EC
        bcc     l8701                   // 86EE
        clc                             // 86F0
        tax                             // 86F1
        beq     l870A                   // 86F2
        cmp     #$12                    // 86F4
        beq     l8701                   // 86F6
        cmp     #$20                    // 86F8
        bcs     l8701                   // 86FA
        lda     #$20                    // 86FC
        sta     $01FC,y                 // 86FE
l8701:
        clc                             // 8701
        cpy     #$5C                    // 8702
        bcs     l86E2                   // 8704
        iny                             // 8706
        bne     l86E2                   // 8707
l8709:
        sec                             // 8709
l870A:
        iny                             // 870A
        sty     $0B                     // 870B
        rts                             // 870D
s870E:
        sta     $0300                   // 870E
        sty     $0301                   // 8711
        rts                             // 8714
cmd_merge:
        jsr     get_filename            // 8715
        jsr.abs $0079                   // 8718
        tax                             // 871B
        beq     l8724                   // 871C
        jsr     s82BA                   // 871E
        jsr     $B7EB                   // 8721
l8724:
        stx     $96                     // 8724
        jsr     open_status             // 8726
        lda     $14                     // 8729
        sta     $C3                     // 872B
        lda     $15                     // 872D
        sta     $C4                     // 872F
        jsr     CLRCHN                  // 8731
        jsr     print_inline            // 8734
        .text   "MERGING"               // 8737
        .byte   $00                     // 873E
        ldx     #$05                    // 873F
l8741:
        lda     e879A,x                 // 8741
        sta     $0150,x                 // 8744
        dex                             // 8747
        bpl     l8741                   // 8748
        lda     #$50                    // 874A
        ldy     #$01                    // 874C
        sta     $0302                   // 874E
        sty     $0303                   // 8751
        jsr     s870E                   // 8754
l8757:
        bit     CIA1_PRB                // 8757
        bpl     l8794                   // 875A
        inc     $98                     // 875C
        jsr     s86D8                   // 875E
        bcs     l8794                   // 8761
        lda     $01FD                   // 8763
        beq     l8794                   // 8766
        lda     $01FE                   // 8768
        ldx     $01FF                   // 876B
        ldy     $96                     // 876E
        beq     l8781                   // 8770
        lda     $C3                     // 8772
        tay                             // 8774
        ldx     $C4                     // 8775
        clc                             // 8777
        adc     $96                     // 8778
        sta     $C3                     // 877A
        bcc     l8780                   // 877C
        inc     $C4                     // 877E
l8780:
        tya                             // 8780
l8781:
        sta     $14                     // 8781
        stx     $15                     // 8783
        sta     $01FE                   // 8785
        stx     $01FF                   // 8788
        lda     #$A4                    // 878B
        pha                             // 878D
        lda     #$A3                    // 878E
        pha                             // 8790
        jmp     l9F12+$4000             // 8791
l8794:
        jsr     s86C2                   // 8794
        jmp     $E37B                   // 8797
e879A:
        jsr     io2_bank_back+$4000     // 879A
        jmp     l8757                   // 879D
cmd_auto:
        beq     l87B8                   // 87A0
        jsr     $B7EB                   // 87A2
        txa                             // 87A5
        bne     l87AB                   // 87A6
        jmp     $AF08                   // 87A8
l87AB:
        lda     $14                     // 87AB
        sta     $0255                   // 87AD
        lda     $15                     // 87B0
        sta     $0256                   // 87B2
        stx     $0257                   // 87B5
l87B8:
        stx     $0258                   // 87B8
        jsr     s87C3                   // 87BB
        pla                             // 87BE
        pla                             // 87BF
        jmp     $A480                   // 87C0
s87C3:
        lda     $0256                   // 87C3
        sta     $62                     // 87C6
        lda     $0255                   // 87C8
        sta     $63                     // 87CB
        ldx     #$90                    // 87CD
        sec                             // 87CF
        jsr     $BC49                   // 87D0
        jsr     $BDDD                   // 87D3
        ldy     #$FF                    // 87D6
l87D8:
        iny                             // 87D8
        lda     $0101,y                 // 87D9
        sta     $0277,y                 // 87DC
        bne     l87D8                   // 87DF
        iny                             // 87E1
        sta     $0277,y                 // 87E2
        sty     $C6                     // 87E5
        rts                             // 87E7
e87E8:
        jsr     l9F12+$4000             // 87E8
        cli                             // 87EB
l87EC:
        lda     $C6                     // 87EC
        sta     $CC                     // 87EE
        beq     l87EC                   // 87F0
        jmp     io2_bank_back+$4000     // 87F2
