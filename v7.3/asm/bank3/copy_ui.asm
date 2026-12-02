.filenamespace bank3
//----------------------------------------------------------------------------
// Copy options screen and disk prompts
//----------------------------------------------------------------------------
// Source / output device, multi output / warp save (file copy) or ignore errors /
// BAM copy (disk copy).
// ROM $9733-$9936

copy_options:
        pha                             // 9733
        ldx     #$08                    // 9734
        stx     $F9                     // 9736
        inx                             // 9738
        stx     $FA                     // 9739
        stx     $BA                     // 973B
        jsr     bank_call+2             // 973D
        .word   bank2.detect_drive      // 9740 -> bank 2: detect_drive
        bne     l9746                   // 9742
        dec     $FA                     // 9744
l9746:
        ldy     #$01                    // 9746
        sty     $FB                     // 9748
        sty     $FC                     // 974A
        dey                             // 974C
        pla                             // 974D
        tax                             // 974E
        beq     l9755                   // 974F
        sty     $FC                     // 9751
        sty     $FB                     // 9753
l9755:
        lda     copy_texts,y            // 9755
        beq     l976F                   // 9758
        cmp     #$FF                    // 975A
        beq     l9764                   // 975C
        jsr     CHROUT                  // 975E
l9761:
        iny                             // 9761
        bne     l9755                   // 9762
l9764:
        inx                             // 9764
        lda     d9871-1,x               // 9765
        beq     l9761                   // 9768
        jsr     CHROUT                  // 976A
        bcc     l9764                   // 976D
l976F:
        lda     #$54                    // 976F
        ldy     #$05                    // 9771
        ldx     #$04                    // 9773
l9775:
        sta     $22                     // 9775
        sty     $23                     // 9777
        lda     $F8,x                   // 9779
        and     #$01                    // 977B
        lsr                             // 977D
        ror                             // 977E
        eor     #$80                    // 977F
        sta     $24                     // 9781
        ldy     #$05                    // 9783
l9785:
        lda     ($22),y                 // 9785
        and     #$7F                    // 9787
        eor     $24                     // 9789
        cpy     #$03                    // 978B
        bcc     l9791                   // 978D
        eor     #$80                    // 978F
l9791:
        sta     ($22),y                 // 9791
        dey                             // 9793
        bpl     l9785                   // 9794
        ldy     $23                     // 9796
        lda     $22                     // 9798
        sec                             // 979A
        sbc     #$50                    // 979B
        bcs     l97A0                   // 979D
        dey                             // 979F
l97A0:
        dex                             // 97A0
        bne     l9775                   // 97A1
l97A3:
        jsr     get_key                 // 97A3
        cmp     #$20                    // 97A6
        beq     l97BA                   // 97A8
        sec                             // 97AA
        sbc     #$85                    // 97AB
        cmp     #$04                    // 97AD
        bcs     l97A3                   // 97AF
        tax                             // 97B1
        lda     #$01                    // 97B2
        eor     $F9,x                   // 97B4
        sta     $F9,x                   // 97B6
        bpl     l976F                   // 97B8
l97BA:
        lda     #$00                    // 97BA
        lsr     $FC                     // 97BC
        ror                             // 97BE
        lsr     $FB                     // 97BF
        ror                             // 97C1
        sta     $8C                     // 97C2
        ldx     #$00                    // 97C4
        stx     $BA                     // 97C6
        stx     $FD                     // 97C8
        inx                             // 97CA
l97CB:
        stx     $24                     // 97CB
        lda     $F9,x                   // 97CD
        cmp     $BA                     // 97CF
        sta     $BA                     // 97D1
        beq     l97E2                   // 97D3
        jsr     bank_call+2             // 97D5
        .word   bank2.detect_drive      // 97D8 -> bank 2: detect_drive
        bne     l97E2                   // 97DA
        pla                             // 97DC
        pla                             // 97DD
        lda     #$05                    // 97DE
        sec                             // 97E0
        rts                             // 97E1
l97E2:
        lda     $1F                     // 97E2
        eor     $FD                     // 97E4
        sta     $FD                     // 97E6
        ldx     $24                     // 97E8
        dex                             // 97EA
        bpl     l97CB                   // 97EB
        clc                             // 97ED
        lda     $1F                     // 97EE
        sta     $033C                   // 97F0
        lda     $FD                     // 97F3
        rts                             // 97F5
copy_texts:
        .byte   $93,$20,$FF             // 97F6
        .text   " COPY"                 // 97F9
        .byte   $0D,$0D                 // 97FE
        .text   " F1. SOURCE DEVICE:  8  9"// 9800
        .byte   $0D,$0D                 // 9819
        .text   " F3. OUTPUT DEVICE:  8  9"// 981B
        .byte   $0D,$0D                 // 9834
        .text   " F5. "                 // 9836
        .byte   $FF                     // 983B
        .text   ": YES NO"              // 983C
        .byte   $0D,$0D                 // 9844
        .text   " F7. "                 // 9846
        .byte   $FF                     // 984B
        .text   "    : YES NO"          // 984C
        .byte   $0D,$0D                 // 9858
        .text   " PRESS SPACE TO START" // 985A
        .byte   $0D,$00                 // 986F
d9871:
        .text   "FILE"                  // 9871
        .byte   $00                     // 9875
        .text   "MULTI OUTPUT "         // 9876
        .byte   $00                     // 9883
        .text   "WARP SAVE"             // 9884
        .byte   $00                     // 988D
        .text   "DISK"                  // 988E
        .byte   $00                     // 9892
        .text   "IGNORE ERRORS"         // 9893
        .byte   $00                     // 98A0
        .text   "BAM COPY "             // 98A1
        .byte   $00                     // 98AA
s98AB:
        sec                             // 98AB
l98AC:
.label s98AD = * + 1
        bit     $18                     // 98AC
        lda     $F9                     // 98AE
        eor     $FA                     // 98B0
        bne     l9919                   // 98B2
        bcs     ins_output              // 98B4
        jsr     ins_source              // 98B6
        jmp     press_return            // 98B9

// "INSERT SOURCE DISK IN DRIVE n"
ins_source:
        lda     $F9                     // 98BC
s98BE:
        pha                             // 98BE
        jsr     print_inline            // 98BF
        .byte   $0D                     // 98C2
        .text   "INSERT SOURCE DISK IN DRIVE "// 98C3
        .byte   $00                     // 98DF
        pla                             // 98E0
        tax                             // 98E1
        lda     #$00                    // 98E2
        jmp     b_linprt                // 98E4
ins_both:
        jsr     ins_source              // 98E7
        lda     $FA                     // 98EA
        cmp     $F9                     // 98EC
        beq     press_return            // 98EE
ins_output:
        lda     $FA                     // 98F0
        jsr     s98BE                   // 98F2
        lda     #$07                    // 98F5
        sta     $D3                     // 98F7
        jsr     print_inline            // 98F9
        .text   "OUTPUT"                // 98FC
        .byte   $00                     // 9902
press_return:
        jsr     print_inline            // 9903
        .byte   $0D                     // 9906
        .text   "<RETURN>"              // 9907
        .byte   $00                     // 990F
l9910:
        jsr     get_key                 // 9910
        bcs     l991A                   // 9913
        cmp     #$0D                    // 9915
        bne     l9910                   // 9917
l9919:
        rts                             // 9919
l991A:
        pla                             // 991A
        pla                             // 991B
        jmp     l9404                   // 991C

// C=1: RUN/STOP
get_key:
        ldx     #$01                    // 991F
        stx     CIA1_CRA                // 9921
        cli                             // 9924
        dex                             // 9925
        stx     $C6                     // 9926
l9928:
        jsr     GETIN                   // 9928
        beq     l9928                   // 992B
        dec     CIA1_CRA                // 992D
        cmp     #$03                    // 9930
        beq     l9935                   // 9932
        clc                             // 9934
l9935:
        rts                             // 9935
d9936:
        .text   "$"                     // 9936
