.filenamespace bank3
//----------------------------------------------------------------------------
// Printer screen dump
//----------------------------------------------------------------------------
// Text and bitmap screen dump to a CBM or Epson printer.
// ROM $8D6D-$93BB

prtdump:
        tay                             // 8D6D
        sei                             // 8D6E
        ldx     #$3F                    // 8D6F
l8D71:
        lda     $90,x                   // 8D71
        pha                             // 8D73
        dex                             // 8D74
        bpl     l8D71                   // 8D75
        tya                             // 8D77
        sta     $93                     // 8D78
        lsr                             // 8D7A
        bcs     l8D7E                   // 8D7B
        inx                             // 8D7D
l8D7E:
        lda     #$00                    // 8D7E
        sta     CIA2_DDRB               // 8D80
        sta     CIA1_CRA                // 8D83
        stx     $DC0C                   // 8D86
        lda     #$7F                    // 8D89
        sta     CIA1_PRA                // 8D8B
        lda     #$3F                    // 8D8E
        sta     CIA2_DDRA               // 8D90
        lda     CIA2_PRA                // 8D93
        and     #$03                    // 8D96
        sta     $92                     // 8D98
        cmp     #$02                    // 8D9A
        bcs     l8DB3                   // 8D9C
        lda     CIA2_PRA                // 8D9E
        and     #$FC                    // 8DA1
        ora     #$02                    // 8DA3
        sta     CIA2_PRA                // 8DA5
        ldy     #$80                    // 8DA8
        lda     $92                     // 8DAA
        bne     l8DB0                   // 8DAC
        ldy     #$C0                    // 8DAE
l8DB0:
        jsr     mem_swap                // 8DB0
l8DB3:
        lda     #$70                    // 8DB3
        sta     $00                     // 8DB5
        jsr     prtdump_main            // 8DB7
        lda     #$37                    // 8DBA
        sta     $01                     // 8DBC
        lda     #$2F                    // 8DBE
        sta     $00                     // 8DC0
        lda     CIA2_PRA                // 8DC2
        and     #$FC                    // 8DC5
        ora     $92                     // 8DC7
        sta     CIA2_PRA                // 8DC9
        ldy     #$C0                    // 8DCC
        lda     $92                     // 8DCE
        beq     l8DD8                   // 8DD0
        cmp     #$02                    // 8DD2
        bcs     l8DDB                   // 8DD4
        ldy     #$80                    // 8DD6
l8DD8:
        jsr     mem_swap                // 8DD8
l8DDB:
        ldx     #$00                    // 8DDB
l8DDD:
        pla                             // 8DDD
        sta     $90,x                   // 8DDE
        inx                             // 8DE0
        cpx     #$40                    // 8DE1
        bne     l8DDD                   // 8DE3
        lda     #$01                    // 8DE5
        sta     CIA1_CRA                // 8DE7
        rts                             // 8DEA

// swap 64 pages ($B1) <-> ($B3) using code at $0098
mem_swap:
        ldx     #$1E                    // 8DEB
l8DED:
        lda     mem_swap_code,x         // 8DED
        sta     $98,x                   // 8DF0
        dex                             // 8DF2
        bpl     l8DED                   // 8DF3
        sty     $B4                     // 8DF5
        ldx     #$40                    // 8DF7
        ldy     #$00                    // 8DF9
        sei                             // 8DFB
        jmp.abs $0098                   // 8DFC

// copied to $0098
mem_swap_code:
        inc     $01                     // 8DFF
l8E01:
        lda     ($B1),y                 // 8E01
        pha                             // 8E03
        lda     ($B3),y                 // 8E04
        sta     ($B1),y                 // 8E06
        pla                             // 8E08
        sta     ($B3),y                 // 8E09
        iny                             // 8E0B
        bne     l8E01                   // 8E0C
        inc     $B2                     // 8E0E
        inc     $B4                     // 8E10
        dex                             // 8E12
        bne     l8E01                   // 8E13
        dec     $01                     // 8E15
        rts                             // 8E17
        .byte   $00,$40,$00,$80         // 8E18
prtdump_main:
        ldx     #$00                    // 8E1C
        stx     $A3                     // 8E1E
        stx     $94                     // 8E20
        lda     $93                     // 8E22
        bpl     l8E27                   // 8E24
        dex                             // 8E26
l8E27:
        stx     $91                     // 8E27
        lsr                             // 8E29
        bcs     l8E2F                   // 8E2A
        jmp     l9028                   // 8E2C
l8E2F:
        ldx     #$61                    // 8E2F
        jsr     s938E                   // 8E31
        lda     $90                     // 8E34
        bpl     l8E39                   // 8E36
        rts                             // 8E38
l8E39:
        lda     VIC_CR1                 // 8E39
        and     #$20                    // 8E3C
        sta     $C7                     // 8E3E
        lda     VIC_CR2                 // 8E40
        and     #$10                    // 8E43
        asl                             // 8E45
        sta     $AC                     // 8E46
        ldx     #$00                    // 8E48
        stx     $C1                     // 8E4A
        stx     $C3                     // 8E4C
        stx     $CE                     // 8E4E
        lda     CIA2_PRA                // 8E50
        and     #$03                    // 8E53
        eor     #$03                    // 8E55
        lsr                             // 8E57
        ror                             // 8E58
        ror                             // 8E59
        sta     $CC                     // 8E5A
        lsr                             // 8E5C
        lsr                             // 8E5D
        sta     $C8                     // 8E5E
        lda     VIC_MEMPTR              // 8E60
        tax                             // 8E63
        and     #$F0                    // 8E64
        lsr                             // 8E66
        lsr                             // 8E67
        ora     $CC                     // 8E68
        sta     $C2                     // 8E6A
        txa                             // 8E6C
        and     #$08                    // 8E6D
        ora     $C8                     // 8E6F
        lsr                             // 8E71
        ldy     $C7                     // 8E72
        bne     l8E8A                   // 8E74
        txa                             // 8E76
        and     #$0E                    // 8E77
        ora     $C8                     // 8E79
        lsr                             // 8E7B
        cmp     #$02                    // 8E7C
        bcc     l8E8A                   // 8E7E
        cmp     #$04                    // 8E80
        bcs     l8E8A                   // 8E82
        ora     #$18                    // 8E84
        ldx     #$33                    // 8E86
        stx     $01                     // 8E88
l8E8A:
        sta     $C8                     // 8E8A
        lda     #$D8                    // 8E8C
        sta     $C4                     // 8E8E
        lda     $D023                   // 8E90
        sta     $B4                     // 8E93
        lda     $D022                   // 8E95
        sta     $B5                     // 8E98
        lda     #$1B                    // 8E9A
        jsr     s92D5                   // 8E9C
        lda     #$33                    // 8E9F
        jsr     s92D5                   // 8EA1
        lda     #$17                    // 8EA4
        jsr     s92D5                   // 8EA6
        bit     $93                     // 8EA9
        bvs     l8EB7                   // 8EAB
        lda     #$41                    // 8EAD
        jsr     s8FFF                   // 8EAF
        lda     #$08                    // 8EB2
        jsr     s92D5                   // 8EB4
l8EB7:
        lda     #$19                    // 8EB7
        sta     $CD                     // 8EB9
        bne     l8ED6                   // 8EBB
l8EBD:
        lda     #$00                    // 8EBD
        sta     $CE                     // 8EBF
        lda     $C1                     // 8EC1
        clc                             // 8EC3
        adc     #$28                    // 8EC4
        sta     $C1                     // 8EC6
        sta     $C3                     // 8EC8
        bcc     l8ED6                   // 8ECA
        inc     $C2                     // 8ECC
        inc     $C4                     // 8ECE
        lda     $C7                     // 8ED0
        beq     l8ED6                   // 8ED2
        inc     $C8                     // 8ED4
l8ED6:
        lda     CIA1_PRB                // 8ED6
        cmp     #$7F                    // 8ED9
        beq     l8F33                   // 8EDB
        jsr     s8FED                   // 8EDD
        lda     #$00                    // 8EE0
        sta     $CF                     // 8EE2
l8EE4:
        lda     $C8                     // 8EE4
        sta     $CA                     // 8EE6
        ldy     $CF                     // 8EE8
        lda     ($C3),y                 // 8EEA
        ldx     $C7                     // 8EEC
        bne     l8EF2                   // 8EEE
        and     #$07                    // 8EF0
l8EF2:
        and     #$0F                    // 8EF2
        sta     $B6                     // 8EF4
        jsr     s8FB8                   // 8EF6
        lda     #$80                    // 8EF9
        sta     $AE                     // 8EFB
l8EFD:
        lda     $AC                     // 8EFD
        bne     l8F03                   // 8EFF
        lda     #$04                    // 8F01
l8F03:
        sta     $AF                     // 8F03
l8F05:
        jsr     s8F4A                   // 8F05
        lda     $9E                     // 8F08
        eor     $91                     // 8F0A
        jsr     s92D5                   // 8F0C
        lsr     $AF                     // 8F0F
        bcc     l8F05                   // 8F11
        lsr     $AE                     // 8F13
        lda     $AC                     // 8F15
        beq     l8F1B                   // 8F17
        lsr     $AE                     // 8F19
l8F1B:
        bcc     l8EFD                   // 8F1B
        inc     $CF                     // 8F1D
        lda     $CF                     // 8F1F
        cmp     #$28                    // 8F21
        bcc     l8EE4                   // 8F23
        lda     $CE                     // 8F25
        bne     l8F2F                   // 8F27
        lda     #$04                    // 8F29
        sta     $CE                     // 8F2B
        bne     l8ED6                   // 8F2D
l8F2F:
        dec     $CD                     // 8F2F
        bne     l8EBD                   // 8F31
l8F33:
        lda     #$34                    // 8F33
        sta     $01                     // 8F35
        lda     #$32                    // 8F37
        jsr     s8FFF                   // 8F39
        jsr     s93B2                   // 8F3C
        jsr     s92E7                   // 8F3F
        ldx     #$E1                    // 8F42
        jsr     s938E                   // 8F44
        jmp     s92E7                   // 8F47
s8F4A:
        lda     #$00                    // 8F4A
        sta     $9E                     // 8F4C
        ldy     #$03                    // 8F4E
l8F50:
        lda     $AC                     // 8F50
        bne     l8F60                   // 8F52
        lda.abs $00B0,y                 // 8F54
        and     $AE                     // 8F57
        beq     l8F81                   // 8F59
        jsr     s8FA8                   // 8F5B
        bne     l8F7B                   // 8F5E
l8F60:
        jsr     s8F85                   // 8F60
        asl     $AE                     // 8F63
        and     #$0F                    // 8F65
        tax                             // 8F67
        lda     prt_pixel_tab+$10,x     // 8F68
        pha                             // 8F6B
        lda     prt_pixel_tab,x         // 8F6C
        and     $AF                     // 8F6F
        beq     l8F76                   // 8F71
        jsr     s8FA8                   // 8F73
l8F76:
        pla                             // 8F76
        and     $AF                     // 8F77
        beq     l8F81                   // 8F79
l8F7B:
        lda     d8FB0+4,y               // 8F7B
        jsr     s8FAB                   // 8F7E
l8F81:
        dey                             // 8F81
        bpl     l8F50                   // 8F82
        rts                             // 8F84
s8F85:
        lda.abs $00B0,y                 // 8F85
        tax                             // 8F88
        and     $AE                     // 8F89
        bne     l8F9B                   // 8F8B
        lsr     $AE                     // 8F8D
        txa                             // 8F8F
        and     $AE                     // 8F90
        beq     l8F97                   // 8F92
        lda     $B5                     // 8F94
        rts                             // 8F96
l8F97:
        lda     VIC_BG0                 // 8F97
        rts                             // 8F9A
l8F9B:
        lsr     $AE                     // 8F9B
        txa                             // 8F9D
        and     $AE                     // 8F9E
        beq     l8FA5                   // 8FA0
        lda     $B6                     // 8FA2
        rts                             // 8FA4
l8FA5:
        lda     $B4                     // 8FA5
        rts                             // 8FA7
s8FA8:
        lda     s8FAB+5,y               // 8FA8
s8FAB:
        ora     $9E                     // 8FAB
        sta     $9E                     // 8FAD
        rts                             // 8FAF
d8FB0:
        .byte   $80,$20,$08,$02,$40,$10,$04,$01// 8FB0
s8FB8:
        lda     #$2F                    // 8FB8
        sta     $00                     // 8FBA
        lda     ($C1),y                 // 8FBC
        ldx     $C7                     // 8FBE
        beq     l8FD2                   // 8FC0
        sta     $B4                     // 8FC2
        lsr                             // 8FC4
        lsr                             // 8FC5
        lsr                             // 8FC6
        lsr                             // 8FC7
        sta     $B5                     // 8FC8
        tya                             // 8FCA
        clc                             // 8FCB
        adc     $C1                     // 8FCC
        bcc     l8FD2                   // 8FCE
        inc     $CA                     // 8FD0
l8FD2:
        ldx     #$03                    // 8FD2
l8FD4:
        asl                             // 8FD4
        rol     $CA                     // 8FD5
        dex                             // 8FD7
        bne     l8FD4                   // 8FD8
        ora     $CE                     // 8FDA
        sta     $C9                     // 8FDC
        ldy     #$03                    // 8FDE
l8FE0:
        lda     ($C9),y                 // 8FE0
        sta.abs $00B0,y                 // 8FE2
        dey                             // 8FE5
        bpl     l8FE0                   // 8FE6
        lda     #$70                    // 8FE8
        sta     $00                     // 8FEA
        rts                             // 8FEC
s8FED:
        jsr     s93B2                   // 8FED
        lda     #$4C                    // 8FF0
        jsr     s8FFF                   // 8FF2
        lda     #$C0                    // 8FF5
        jsr     s92D5                   // 8FF7
        lda     #$03                    // 8FFA
l8FFC:
        jmp     s92D5                   // 8FFC
s8FFF:
        pha                             // 8FFF
        lda     #$1B                    // 9000
        jsr     s92D5                   // 9002
        pla                             // 9005
        bne     l8FFC                   // 9006
prt_pixel_tab:
        .byte   $3F,$00,$55,$11,$15,$09,$55,$01// 9008
        .byte   $25,$2D,$09,$1B,$29,$01,$29,$09// 9010
        .byte   $3F,$00,$24,$04,$4A,$24,$AA,$08// 9018
        .byte   $2A,$1F,$24,$26,$12,$08,$12,$04// 9020
l9028:
        lda     #$60                    // 9028
        jsr     s939C                   // 902A
        lda     $90                     // 902D
        bpl     l9032                   // 902F
        rts                             // 9031
l9032:
        lda     VIC_CR1                 // 9032
        and     #$20                    // 9035
        lsr                             // 9037
        lsr                             // 9038
        ora     #$07                    // 9039
        sta     $C6                     // 903B
        lda     $D023                   // 903D
        and     #$0F                    // 9040
        sta     $C7                     // 9042
        lda     $D022                   // 9044
        asl                             // 9047
        asl                             // 9048
        asl                             // 9049
        asl                             // 904A
        ora     $C7                     // 904B
        ldx     #$03                    // 904D
l904F:
        sta     $B4,x                   // 904F
        dex                             // 9051
        bpl     l904F                   // 9052
        lda     CIA2_PRA                // 9054
        and     #$03                    // 9057
        eor     #$03                    // 9059
        pha                             // 905B
        lsr                             // 905C
        ror                             // 905D
        ror                             // 905E
        sta     $C7                     // 905F
        lsr                             // 9061
        lsr                             // 9062
        sta     $C5                     // 9063
        lda     VIC_MEMPTR              // 9065
        tax                             // 9068
        and     #$08                    // 9069
        asl                             // 906B
        asl                             // 906C
        ora     $C7                     // 906D
        sta     $C7                     // 906F
        txa                             // 9071
        and     #$F0                    // 9072
        sta     $C8                     // 9074
        pla                             // 9076
        lsr                             // 9077
        ror     $C8                     // 9078
        lsr                             // 907A
        ror     $C8                     // 907B
        txa                             // 907D
        and     #$0E                    // 907E
        ora     $C5                     // 9080
        lsr                             // 9082
        cmp     #$02                    // 9083
        bcc     l9091                   // 9085
        cmp     #$04                    // 9087
        bcs     l9091                   // 9089
        ora     #$18                    // 908B
        ldx     #$33                    // 908D
        stx     $01                     // 908F
l9091:
        sta     $C5                     // 9091
        ldx     #$06                    // 9093
        lda     VIC_CR2                 // 9095
        and     #$10                    // 9098
        beq     l90A6                   // 909A
l909C:
        lda     prt_patch_tab,x         // 909C
        sta     $97,x                   // 909F
        dex                             // 90A1
        bpl     l909C                   // 90A2
        bmi     l90AE                   // 90A4
l90A6:
        lda     l9282,x                 // 90A6
        sta     $97,x                   // 90A9
        dex                             // 90AB
        bpl     l90A6                   // 90AC
l90AE:
        lda     #$1C                    // 90AE
        sta     $CF                     // 90B0
        ldx     #$00                    // 90B2
        stx     $CE                     // 90B4
        lda     #$08                    // 90B6
        jsr     CIOUT                   // 90B8
l90BB:
        lda     #$01                    // 90BB
        sta     $9F                     // 90BD
.label l90C0 = * + 1
        bit     $CEC6                   // 90BF
        lda     #$0D                    // 90C2
        jsr     CIOUT                   // 90C4
        ldx     #$00                    // 90C7
        lda     #$28                    // 90C9
        sta     $CB                     // 90CB
        stx     $C9                     // 90CD
        stx     $CA                     // 90CF
l90D1:
        lda     $CE                     // 90D1
        sta     $CD                     // 90D3
        jsr     s919F                   // 90D5
        jsr     s9112                   // 90D8
        lda     CIA1_PRB                // 90DB
        cmp     #$7F                    // 90DE
        beq     l90FD                   // 90E0
        clc                             // 90E2
        lda     $C9                     // 90E3
        adc     #$08                    // 90E5
        sta     $C9                     // 90E7
        bcc     l90ED                   // 90E9
        inc     $CA                     // 90EB
l90ED:
        dec     $CB                     // 90ED
        bne     l90D1                   // 90EF
        lda     $CD                     // 90F1
        sta     $CE                     // 90F3
        dec     $9F                     // 90F5
        beq     l90C0                   // 90F7
        dec     $CF                     // 90F9
        bpl     l90BB                   // 90FB
l90FD:
        lda     #$0D                    // 90FD
        jsr     CIOUT                   // 90FF
        lda     #$0F                    // 9102
        jsr     CIOUT                   // 9104
        jsr     UNLSN                   // 9107
        ldx     #$F0                    // 910A
        jsr     s938E                   // 910C
        jmp     UNLSN                   // 910F
s9112:
        lda     #$80                    // 9112
        sta     $AF                     // 9114
l9116:
        lda     #$04                    // 9116
        sta     $AE                     // 9118
l911A:
        ldx     #$03                    // 911A
        lda     #$00                    // 911C
        sta     $9E                     // 911E
l9120:
        jsr.abs $0097                   // 9120
        asl     $AF                     // 9123
        and     #$0F                    // 9125
        tay                             // 9127
        lda     ($9A),y                 // 9128
        and     $AE                     // 912A
        beq     l9135                   // 912C
        lda     $9E                     // 912E
        ora     d9210+$1D,x             // 9130
        sta     $9E                     // 9133
l9135:
        lda     ($9C),y                 // 9135
        and     $AE                     // 9137
        beq     l9142                   // 9139
        lda     $9E                     // 913B
        ora     d9210+$21,x             // 913D
        sta     $9E                     // 9140
l9142:
        dex                             // 9142
        bpl     l9120                   // 9143
        lda     $9E                     // 9145
        eor     $91                     // 9147
        ldx     $9F                     // 9149
        bne     l9154                   // 914B
        lsr                             // 914D
        ldx     $CF                     // 914E
        bne     l9154                   // 9150
        and     #$01                    // 9152
l9154:
        ora     #$80                    // 9154
        jsr     CIOUT                   // 9156
        lsr     $AE                     // 9159
        bcc     l911A                   // 915B
        lsr     $AF                     // 915D
        lsr     $AF                     // 915F
        bcc     l9116                   // 9161
        rts                             // 9163
e9164:
        lda     $B0,x                   // 9164
        pha                             // 9166
        and     $AF                     // 9167
        bne     l917D                   // 9169
        lsr     $AF                     // 916B
        pla                             // 916D
        and     $AF                     // 916E
        beq     l9179                   // 9170
        lda     $B4,x                   // 9172
        lsr                             // 9174
        lsr                             // 9175
        lsr                             // 9176
        lsr                             // 9177
        rts                             // 9178
l9179:
        lda     VIC_BG0                 // 9179
        rts                             // 917C
l917D:
        lsr     $AF                     // 917D
        pla                             // 917F
        and     $AF                     // 9180
        beq     l9187                   // 9182
        lda     $B8,x                   // 9184
        rts                             // 9186
l9187:
        lda     $B4,x                   // 9187
        rts                             // 9189
e918A:
        ldy     #$00                    // 918A
        lda     $B0,x                   // 918C
        pha                             // 918E
        and     $AF                     // 918F
        beq     l9195                   // 9191
        iny                             // 9193
        iny                             // 9194
l9195:
        lsr     $AF                     // 9195
        pla                             // 9197
        and     $AF                     // 9198
        beq     l919D                   // 919A
        iny                             // 919C
l919D:
        tya                             // 919D
        rts                             // 919E
s919F:
        ldx     #$00                    // 919F
l91A1:
        sei                             // 91A1
        lda     $CD                     // 91A2
        jsr     s91B2                   // 91A4
        jsr     s925D                   // 91A7
        inc     $CD                     // 91AA
        inx                             // 91AC
        cpx     #$04                    // 91AD
        bcc     l91A1                   // 91AF
        rts                             // 91B1
s91B2:
        pha                             // 91B2
        lsr                             // 91B3
        lsr                             // 91B4
        lsr                             // 91B5
        tay                             // 91B6
        lda     l920F+1,y               // 91B7
        sta     $AD                     // 91BA
        tya                             // 91BC
        and     #$03                    // 91BD
        tay                             // 91BF
        pla                             // 91C0
        and     #$07                    // 91C1
        ora     d9210+$19,y             // 91C3
        clc                             // 91C6
        adc     $C9                     // 91C7
        sta     $AC                     // 91C9
        sta     $C1                     // 91CB
        lda     $AD                     // 91CD
        adc     $CA                     // 91CF
        sta     $C2                     // 91D1
        ora     $C7                     // 91D3
        sta     $AD                     // 91D5
        ldy     #$03                    // 91D7
l91D9:
        lsr     $C2                     // 91D9
        ror     $C1                     // 91DB
        dey                             // 91DD
        bne     l91D9                   // 91DE
        lda     $C1                     // 91E0
        sta     $C3                     // 91E2
        lda     $C2                     // 91E4
        pha                             // 91E6
        ora     $C8                     // 91E7
        sta     $C2                     // 91E9
        pla                             // 91EB
        ora     #$D8                    // 91EC
        sta     $C4                     // 91EE
        lda     VIC_CR1                 // 91F0
        and     #$20                    // 91F3
        bne     l920F                   // 91F5
        lda     $C5                     // 91F7
        sta     $AD                     // 91F9
        lda     ($C1),y                 // 91FB
        ldy     #$03                    // 91FD
l91FF:
        asl                             // 91FF
        rol     $AD                     // 9200
        dey                             // 9202
        bne     l91FF                   // 9203
        sta     $AC                     // 9205
        lda     $CD                     // 9207
        and     #$07                    // 9209
        ora     $AC                     // 920B
        sta     $AC                     // 920D
l920F:
        rts                             // 920F
d9210:
        .byte   $00,$01,$02,$03,$05,$06,$07,$08// 9210
        .byte   $0A,$0B,$0C,$0D,$0F,$10,$11,$12// 9218
        .byte   $14,$15,$16,$17,$19,$1A,$1B,$1C// 9220
        .byte   $1E,$00,$40,$80,$C0,$02,$08,$20// 9228
        .byte   $80,$01,$04,$10,$40,$07,$00,$05// 9230
        .byte   $02,$06,$01,$05,$00,$05,$07,$02// 9238
        .byte   $03,$03,$00,$04,$02,$07,$00,$03// 9240
        .byte   $00,$05,$04,$07,$06,$02,$05,$04// 9248
        .byte   $06,$04,$02,$06,$01,$00,$03,$04// 9250
        .byte   $07,$00,$01,$06,$07     // 9258
s925D:
        lda     #$2F                    // 925D
        sta     $00                     // 925F
        lda     ($AC),y                 // 9261
        sta     $B0,x                   // 9263
        lda     VIC_CR1                 // 9265
        and     #$20                    // 9268
        beq     l9270                   // 926A
        lda     ($C1),y                 // 926C
        sta     $B4,x                   // 926E
l9270:
        lda     ($C3),y                 // 9270
        and     $C6                     // 9272
        sta     $B8,x                   // 9274
        lda     #$70                    // 9276
        sta     $00                     // 9278
        rts                             // 927A
prt_patch_tab:
// copied to $97-$9D: JMP handler, then two table pointers ($9A, $9C)
        jmp     e9164                   // 927B
        .word   d9210+$25               // 927E
        .word   d9210+$35               // 9280
l9282:
        jmp     e918A                   // 9282
        .word   d9210+$45               // 9285
        .word   d9210+$49               // 9287
s9289:
        ora     #$20                    // 9289
s928B:
        pha                             // 928B
        bit     $94                     // 928C
        bpl     l929A                   // 928E
        sec                             // 9290
        ror     $A3                     // 9291
        jsr     s92BA                   // 9293
        lsr     $94                     // 9296
        lsr     $A3                     // 9298
l929A:
        pla                             // 929A
        sta     $95                     // 929B
        sei                             // 929D
        cmp     #$24                    // 929E
        bne     l92A5                   // 92A0
        jmp     l9354                   // 92A2
l92A5:
        jsr     s9316                   // 92A5
        lda     CIA2_PRA                // 92A8
        ora     #$08                    // 92AB
        sta     CIA2_PRA                // 92AD
        sei                             // 92B0
        jsr     $EE8E                   // 92B1
        jsr     $EE97                   // 92B4
        jsr     $EEB3                   // 92B7
s92BA:
        sei                             // 92BA
        bit     $DD0C                   // 92BB
        bmi     l92C6                   // 92BE
        jsr     $EE97                   // 92C0
        jmp     $ED44                   // 92C3
l92C6:
        lda     $95                     // 92C6
        jsr     s92F7                   // 92C8
        bit     $A3                     // 92CB
        bpl     l92D2                   // 92CD
        jsr     s9316                   // 92CF
l92D2:
        cli                             // 92D2
        clc                             // 92D3
        rts                             // 92D4
s92D5:
        bit     $94                     // 92D5
        bmi     l92DE                   // 92D7
        sec                             // 92D9
        ror     $94                     // 92DA
        bne     l92E3                   // 92DC
l92DE:
        pha                             // 92DE
        jsr     s92BA                   // 92DF
        pla                             // 92E2
l92E3:
        sta     $95                     // 92E3
        clc                             // 92E5
        rts                             // 92E6
s92E7:
        lda     #$3F                    // 92E7
        jsr     s928B                   // 92E9
        jmp     $EE03                   // 92EC
l92EF:
        sta     $95                     // 92EF
        jsr     s9331                   // 92F1
        jmp     $EDBE                   // 92F4
s92F7:
        jsr     s9302                   // 92F7
        lda     #$10                    // 92FA
l92FC:
        bit     CIA2_ICR                // 92FC
        beq     l92FC                   // 92FF
        rts                             // 9301
s9302:
        sta     CIA2_PRB                // 9302
        lda     CIA2_ICR                // 9305
        lda     CIA2_PRA                // 9308
        and     #$FB                    // 930B
        sta     CIA2_PRA                // 930D
        ora     #$04                    // 9310
        sta     CIA2_PRA                // 9312
        rts                             // 9315
s9316:
        lda     $DD0C                   // 9316
        and     #$7F                    // 9319
        sta     $DD0C                   // 931B
        lda     #$3F                    // 931E
        sta     CIA2_DDRA               // 9320
        lda     CIA2_PRA                // 9323
        ora     #$04                    // 9326
        sta     CIA2_PRA                // 9328
        lda     #$00                    // 932B
        sta     CIA2_DDRB               // 932D
        rts                             // 9330
s9331:
        sei                             // 9331
        bit     $DD0C                   // 9332
        bmi     l9340                   // 9335
        jsr     $EE8E                   // 9337
        jsr     $EE9A                   // 933A
        jmp     $ED44                   // 933D
l9340:
        and     #$F0                    // 9340
        cmp     #$E0                    // 9342
        bne     l9351                   // 9344
        lda     #$00                    // 9346
        sta     $DD0C                   // 9348
        jsr     s9302                   // 934B
        jsr     s9316                   // 934E
l9351:
        cli                             // 9351
l9352:
        clc                             // 9352
        rts                             // 9353
l9354:
        jsr     s9363                   // 9354
        bcc     l935C                   // 9357
        jmp     $ED2E                   // 9359
l935C:
        lda     #$C0                    // 935C
        sta     $DD0C                   // 935E
        cli                             // 9361
        rts                             // 9362
s9363:
        jsr     s9316                   // 9363
        dec     CIA2_DDRB               // 9366
        bit     $DD0C                   // 9369
        bvs     l9352                   // 936C
        jsr     s9302                   // 936E
        lda     #$FF                    // 9371
        sta     CIA1_TBHI               // 9373
        lda     #$19                    // 9376
        sta     CIA1_CRB                // 9378
        lda     CIA1_ICR                // 937B
l937E:
        lda     CIA2_ICR                // 937E
        and     #$10                    // 9381
        bne     l9352                   // 9383
        lda     CIA1_ICR                // 9385
        and     #$02                    // 9388
        beq     l937E                   // 938A
        sec                             // 938C
        rts                             // 938D
s938E:
        pha                             // 938E
        lda     #$00                    // 938F
        sta     $90                     // 9391
        lda     #$04                    // 9393
        jsr     s9289                   // 9395
        pla                             // 9398
        jmp     l92EF                   // 9399
s939C:
        pha                             // 939C
        lda     #$00                    // 939D
        sta     $90                     // 939F
        lda     #$04                    // 93A1
        jsr     LISTEN                  // 93A3
        pla                             // 93A6
        jmp     SECOND                  // 93A7
l93AA:
        lda     #$0A                    // 93AA
.label s93AD = * + 1
        bit     $0DA9                   // 93AC
        jmp     s92D5                   // 93AF
s93B2:
        jsr     s93AD                   // 93B2
        lda     $93                     // 93B5
        and     #$20                    // 93B7
        bne     l93AA                   // 93B9
        rts                             // 93BB
