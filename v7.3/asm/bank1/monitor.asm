.filenamespace bank1
//----------------------------------------------------------------------------
// Machine code monitor: entry, command loop and commands
//----------------------------------------------------------------------------
// Commands (table mon_handlers): X exit, M memory, R registers, L load, F fill, C compare,
// H hunt, T transfer, G go, D disassemble, : ; edit memory/registers, P printer,
// S save, V verify, N number conversion, A > assemble, I interpret, , edit code,
// B bank, * RAM/ROM, $ directory, @ drive/DOS command, - drive memory.
// ROM $8CB0-$9546

mon_entry:
        jmp     l8CD3                   // 8CB0
e8CB3:
        jmp     e8CC2                   // 8CB3
e8CB6:
        jmp     mon_loop                // 8CB6
e8CB9:
        jmp     s8E0E                   // 8CB9
e8CBC:
        jmp     s9312                   // 8CBC
e8CBF:
        jmp     mem_code_install        // 8CBF
e8CC2:
        sta     $0164                   // 8CC2
        stx     $0163                   // 8CC5
        stx     $0167                   // 8CC8
        pla                             // 8CCB
        pla                             // 8CCC
        pla                             // 8CCD
        pla                             // 8CCE
        pla                             // 8CCF
l8CD0:
        jmp     l90D6                   // 8CD0
l8CD3:
        sta     $0164                   // 8CD3
        stx     $0163                   // 8CD6
        stx     $0167                   // 8CD9
        jsr     s8D19                   // 8CDC
        txa                             // 8CDF
        bne     l8CEA                   // 8CE0
        pha                             // 8CE2
        pha                             // 8CE3
        pha                             // 8CE4
        pha                             // 8CE5
        pha                             // 8CE6
        pha                             // 8CE7
        beq     l8CD0                   // 8CE8
l8CEA:
        jsr     jt_set_vectors          // 8CEA
        jsr     mem_code_install        // 8CED
        clc                             // 8CF0
        jsr     s8D3C                   // 8CF1
        jmp     mon_r                   // 8CF4

// X: exit
mon_x:
        sec                             // 8CF7
l8CF8:
        php                             // 8CF8
        lda     #$4C                    // 8CF9
        sta     $54                     // 8CFB
        sta     $0313                   // 8CFD
        jsr     s8D31                   // 8D00
        lda     $0164                   // 8D03
        cmp     io2_cfg_self+IO2        // 8D06
        beq     l8D16                   // 8D09
        sec                             // 8D0B
        jsr     s8D3C                   // 8D0C
        sei                             // 8D0F
        plp                             // 8D10
        jsr     bank_call               // 8D11
        .word   bank0.e802A             // 8D14 -> bank 0
l8D16:
        jmp     $E37B                   // 8D16
s8D19:
        lda     #$34                    // 8D19
        sta     $0160                   // 8D1B
        lda     #$2E                    // 8D1E
        sta     $0165                   // 8D20
        lda     #$80                    // 8D23
        sta     $0161                   // 8D25
        sta     $0162                   // 8D28
        sta     $9D                     // 8D2B
        asl                             // 8D2D
        sta     $0313                   // 8D2E
s8D31:
        lda     #<(io2_brk+IO2)         // 8D31
        ldy     #>(io2_brk+IO2)         // 8D33
s8D35:
        sta     $0316                   // 8D35
        sty     $0317                   // 8D38
        rts                             // 8D3B
s8D3C:
        sei                             // 8D3C
        ldx     #$07                    // 8D3D
l8D3F:
        lda     $08E0,x                 // 8D3F
        bcc     l8D4A                   // 8D42
        lda     $0158,x                 // 8D44
        sta     $08E0,x                 // 8D47
l8D4A:
        sta     $0158,x                 // 8D4A
        dex                             // 8D4D
        bpl     l8D3F                   // 8D4E
l8D50:
        rts                             // 8D50

// : edit memory
mon_colon:
        lda     #$08                    // 8D51
        jsr     s8D71                   // 8D53
        lda     $8E                     // 8D56
        cmp     #$1F                    // 8D58
        bcc     l8D50                   // 8D5A
        jsr     print_cr                // 8D5C
        jsr     e9739                   // 8D5F
        jsr     l8DBD                   // 8D62
        ldy     #$1F                    // 8D65
        ldx     $D6                     // 8D67
        jsr     s8EEA                   // 8D69
        jmp     l9137                   // 8D6C

// , edit code
mon_comma:
        lda     #$20                    // 8D6F
s8D71:
        sta     $A8                     // 8D71
        jsr     get_addr                // 8D73
        ldy     #$01                    // 8D76
        lda     ($D1),y                 // 8D78
        sta     $97                     // 8D7A
        bpl     l8D93                   // 8D7C
        jsr     s8F10                   // 8D7E
        ldy     #$26                    // 8D81
l8D83:
        lda     ($D1),y                 // 8D83
        jsr     mem_write               // 8D85
        dey                             // 8D88
        cpy     #$06                    // 8D89
        bne     l8D83                   // 8D8B
        jsr     s8F1C                   // 8D8D
        jmp     l8DBD                   // 8D90
l8D93:
        ldy     #$00                    // 8D93
l8D95:
        lda     $AA                     // 8D95
        cmp     #$2C                    // 8D97
        bne     l8DA1                   // 8D99
        lda     $0207,y                 // 8D9B
        jmp     l8DAA                   // 8D9E
l8DA1:
        lda     $8E                     // 8DA1
        cmp     #$1F                    // 8DA3
        bcc     l8DB2                   // 8DA5
        lda     $021F,y                 // 8DA7
l8DAA:
        beq     l8DBD                   // 8DAA
        cmp     #$2E                    // 8DAC
        beq     l8DB8                   // 8DAE
        bne     l8DB5                   // 8DB0
l8DB2:
        jsr     get_hex_byte            // 8DB2
l8DB5:
        jsr     mem_write               // 8DB5
l8DB8:
        iny                             // 8DB8
        cpy     $A8                     // 8DB9
        bcc     l8D95                   // 8DBB
l8DBD:
        ldx     $D6                     // 8DBD
        jsr     s8EE8                   // 8DBF
        ldy     $AA                     // 8DC2
        jsr     s9273                   // 8DC4
        ldy     #$AD                    // 8DC7
        jsr     s8E28                   // 8DC9
        lda     $AA                     // 8DCC
        cmp     #$2C                    // 8DCE
        bne     l8DD9                   // 8DD0
        lda     $97                     // 8DD2
        bpl     l8DE6                   // 8DD4
        jmp     l8EEE                   // 8DD6
l8DD9:
        ldy     #$00                    // 8DD9
l8DDB:
        jsr     mem_read                // 8DDB
        jsr     s8E09                   // 8DDE
        iny                             // 8DE1
        cpy     $A8                     // 8DE2
        bne     l8DDB                   // 8DE4
l8DE6:
        jsr     s9179                   // 8DE6
        ldy     #$00                    // 8DE9
l8DEB:
        jsr     mem_read                // 8DEB
        cmp     #$DE                    // 8DEE
        beq     l8DFD                   // 8DF0
        tax                             // 8DF2
        and     #$7F                    // 8DF3
        cmp     #$60                    // 8DF5
        bcs     l8DFD                   // 8DF7
        cmp     #$20                    // 8DF9
        bcs     l8DFF                   // 8DFB
l8DFD:
        ldx     #$2E                    // 8DFD
l8DFF:
        txa                             // 8DFF
        jsr     CHROUT                  // 8E00
        iny                             // 8E03
        cpy     $A8                     // 8E04
        bne     l8DEB                   // 8E06
        rts                             // 8E08
s8E09:
        pha                             // 8E09
        jsr     s9179                   // 8E0A
        pla                             // 8E0D
s8E0E:
        pha                             // 8E0E
        lsr                             // 8E0F
        lsr                             // 8E10
        lsr                             // 8E11
        lsr                             // 8E12
        jsr     s8E19                   // 8E13
        pla                             // 8E16
        and     #$0F                    // 8E17
s8E19:
        clc                             // 8E19
        adc     #$30                    // 8E1A
        cmp     #$3A                    // 8E1C
        bcc     l8E22                   // 8E1E
        adc     #$06                    // 8E20
l8E22:
        jmp     CHROUT                  // 8E22
s8E25:
        jsr     s9179                   // 8E25
s8E28:
        lda.abs $0000,y                 // 8E28
        jsr     s8E0E                   // 8E2B
        dey                             // 8E2E
        lda.abs $0000,y                 // 8E2F
        jmp     s8E0E                   // 8E32

// I: interpret
mon_i:
        cmp     #$4F                    // 8E35
        bne     l8E3C                   // 8E37
        jmp     l9C74                   // 8E39
l8E3C:
        ldx     #$00                    // 8E3C
        cmp     #$2A                    // 8E3E
        bne     l8E46                   // 8E40
        dex                             // 8E42
        jsr.abs $0073                   // 8E43
l8E46:
        stx     $97                     // 8E46
        ldx     #$00                    // 8E48
        ldy     #$2C                    // 8E4A
        bne     l8E51                   // 8E4C

// M: memory dump
mon_m:
        inx                             // 8E4E
        ldy     #$3A                    // 8E4F
l8E51:
        stx     $0166                   // 8E51
        sty     $AA                     // 8E54
        ldx     $9A                     // 8E56
        lda     #$08                    // 8E58
        cpx     #$04                    // 8E5A
        bcc     l8E5F                   // 8E5C
        asl                             // 8E5E
l8E5F:
        cpy     #$3A                    // 8E5F
        beq     l8E65                   // 8E61
        asl                             // 8E63
        asl                             // 8E64
l8E65:
        sta     $A8                     // 8E65
        jsr     s922F                   // 8E67
        sty     $8D                     // 8E6A
l8E6C:
        jsr     print_cr                // 8E6C
        ldx     $D6                     // 8E6F
        stx     $8F                     // 8E71
        jsr     l8DBD                   // 8E73
l8E76:
        jsr     s9377                   // 8E76
        beq     l8E80                   // 8E79
        jsr     l8E86                   // 8E7B
        beq     l8E76                   // 8E7E
l8E80:
        jsr     e9739                   // 8E80
        bcc     l8E6C                   // 8E83
        rts                             // 8E85
l8E86:
        lda     $AC                     // 8E86
        sec                             // 8E88
        sbc     $A8                     // 8E89
        sta     $AC                     // 8E8B
        bcs     l8E91                   // 8E8D
        dec     $AD                     // 8E8F
l8E91:
        ldy     #$01                    // 8E91
        lda     ($D1),y                 // 8E93
        sta     $97                     // 8E95
        jsr     s8EB4                   // 8E97
        jmp     l8DBD                   // 8E9A
l8E9D:
        lda     $0165                   // 8E9D
        ldy     #$00                    // 8EA0
        sta     ($D1),y                 // 8EA2
        ldx     #$19                    // 8EA4
l8EA6:
        dex                             // 8EA6
        jsr     s8EE8                   // 8EA7
        lda     ($D1),y                 // 8EAA
        cmp     $0165                   // 8EAC
        bne     l8EA6                   // 8EAF
        jmp     mon_loop                // 8EB1
s8EB4:
        dec     $8F                     // 8EB4
        bpl     l8EE6                   // 8EB6
        lda     $0288                   // 8EB8
l8EBB:
        clc                             // 8EBB
        adc     #$04                    // 8EBC
        sta     $23                     // 8EBE
        sta     $25                     // 8EC0
        lda     #$28                    // 8EC2
        sta     $24                     // 8EC4
        lda     #$00                    // 8EC6
        sta     $22                     // 8EC8
        ldx     #$04                    // 8ECA
        ldy     #$BF                    // 8ECC
l8ECE:
        dec     $23                     // 8ECE
        dec     $25                     // 8ED0
l8ED2:
        lda     ($22),y                 // 8ED2
        sta     ($24),y                 // 8ED4
        dey                             // 8ED6
        cpy     #$FF                    // 8ED7
        bne     l8ED2                   // 8ED9
        dex                             // 8EDB
        bne     l8ECE                   // 8EDC
        lda     #$D8                    // 8EDE
        cmp     $23                     // 8EE0
        bne     l8EBB                   // 8EE2
        inc     $8F                     // 8EE4
l8EE6:
        ldx     $8F                     // 8EE6
s8EE8:
        ldy     #$00                    // 8EE8
s8EEA:
        clc                             // 8EEA
        jmp     PLOT                    // 8EEB
l8EEE:
        jsr     s8F10                   // 8EEE
        ldy     #$26                    // 8EF1
l8EF3:
        jsr     mem_read                // 8EF3
        sta     ($D1),y                 // 8EF6
        jsr     $EA24                   // 8EF8
        lda     $0286                   // 8EFB
        sta     ($F3),y                 // 8EFE
        dey                             // 8F00
        cpy     #$06                    // 8F01
        bne     l8EF3                   // 8F03
        jsr     s8F1C                   // 8F05
        ldy     #$01                    // 8F08
        lda     #$AC                    // 8F0A
        sta     ($D1),y                 // 8F0C
        dey                             // 8F0E
        rts                             // 8F0F
s8F10:
        lda     $AC                     // 8F10
        sec                             // 8F12
        sbc     #$07                    // 8F13
        sta     $AC                     // 8F15
        bcs     l8F1B                   // 8F17
        dec     $AD                     // 8F19
l8F1B:
        rts                             // 8F1B
s8F1C:
        lda     $AC                     // 8F1C
        clc                             // 8F1E
        adc     #$07                    // 8F1F
        sta     $AC                     // 8F21
        bcc     l8F27                   // 8F23
        inc     $AD                     // 8F25
l8F27:
        rts                             // 8F27

// ; edit registers
mon_semicolon:
        jsr     get_hex_byte            // 8F28
        sta     $0158                   // 8F2B
        jsr     get_hex_byte            // 8F2E
        sta     $0159                   // 8F31
        ldx     #$00                    // 8F34
l8F36:
        jsr     get_hex_byte            // 8F36
        sta     $015B,x                 // 8F39
        inx                             // 8F3C
        cpx     #$05                    // 8F3D
        bcc     l8F36                   // 8F3F
        dec     $7A                     // 8F41
        jsr     s9197                   // 8F43
        stx     $015A                   // 8F46
        rts                             // 8F49

// B: bank
mon_b:
        jsr     print_cr                // 8F4A
        lda     #$A4                    // 8F4D
        pha                             // 8F4F
        lda     #$8C                    // 8F50
        pha                             // 8F52
        lda     #$4C                    // 8F53
        sta     $54                     // 8F55
        jsr.abs $0079                   // 8F57
        jmp     l9F12+$4000             // 8F5A

// F: fill
mon_f:
        jsr     get_addr                // 8F5D
        jsr     s9215                   // 8F60
        jsr     get_hex_byte            // 8F63
        tax                             // 8F66
l8F67:
        txa                             // 8F67
        jsr     mem_write               // 8F68
        jsr     s9267                   // 8F6B
        bcc     l8F67                   // 8F6E
        rts                             // 8F70

// C: compare
mon_c:
        jsr     s922F                   // 8F71
        jsr     s9218                   // 8F74
l8F77:
        ldy     #$00                    // 8F77
        jsr     s9930                   // 8F79
        sta     $C3                     // 8F7C
        lda     #$C1                    // 8F7E
        jsr     s9932                   // 8F80
        cmp     $C3                     // 8F83
        beq     l8FA3                   // 8F85
        tax                             // 8F87
        jsr     print_cr                // 8F88
        ldy     #$AD                    // 8F8B
        jsr     s8E25                   // 8F8D
        ldy     #$C2                    // 8F90
        jsr     s8E25                   // 8F92
        ldy     #$00                    // 8F95
        lda     $C3                     // 8F97
        jsr     s8E09                   // 8F99
        txa                             // 8F9C
        jsr     s8E09                   // 8F9D
        jsr     s9361                   // 8FA0
l8FA3:
        jsr     s9261                   // 8FA3
        bcc     l8F77                   // 8FA6
        rts                             // 8FA8

// H: hunt
mon_h:
        jsr     s922F                   // 8FA9
        jsr     s92FB                   // 8FAC
        ldy     $B7                     // 8FAF
        beq     l8FD3                   // 8FB1
        jsr     print_cr                // 8FB3
l8FB6:
        ldy     #$00                    // 8FB6
        bit     CIA1_PRB                // 8FB8
        bpl     l8FD3                   // 8FBB
l8FBD:
        jsr     mem_read                // 8FBD
        cmp     ($BB),y                 // 8FC0
        bne     l8FCE                   // 8FC2
        iny                             // 8FC4
        cpy     $B7                     // 8FC5
        bne     l8FBD                   // 8FC7
        ldy     #$AD                    // 8FC9
        jsr     s8E25                   // 8FCB
l8FCE:
        jsr     s9267                   // 8FCE
        bcc     l8FB6                   // 8FD1
l8FD3:
        rts                             // 8FD3

// T: transfer
mon_t:
        jsr     get_addr                // 8FD4
        jsr     s9215                   // 8FD7
        jsr     s9259                   // 8FDA
        jsr     s9218                   // 8FDD
        sec                             // 8FE0
        lda     $AE                     // 8FE1
        sbc     $AC                     // 8FE3
        sta     $C4                     // 8FE5
        lda     $AF                     // 8FE7
        sbc     $AD                     // 8FE9
        tax                             // 8FEB
        lda     $AC                     // 8FEC
        cmp     $C1                     // 8FEE
        lda     $AD                     // 8FF0
        sbc     $C2                     // 8FF2
        bcc     l900E                   // 8FF4
        inx                             // 8FF6
l8FF7:
        cpy     $C4                     // 8FF7
        bne     l8FFE                   // 8FF9
        dex                             // 8FFB
        beq     l9030                   // 8FFC
l8FFE:
        jsr     s9930                   // 8FFE
        jsr     s996E                   // 9001
        iny                             // 9004
        bne     l8FF7                   // 9005
        inc     $AD                     // 9007
        inc     $C2                     // 9009
        jmp     l8FF7                   // 900B
l900E:
        ldy     $C4                     // 900E
        txa                             // 9010
        adc     $AD                     // 9011
        sta     $AD                     // 9013
        txa                             // 9015
        clc                             // 9016
        adc     $C2                     // 9017
        sta     $C2                     // 9019
        inx                             // 901B
l901C:
        tya                             // 901C
        beq     l9029                   // 901D
l901F:
        dey                             // 901F
        jsr     s9930                   // 9020
        jsr     s996E                   // 9023
        jmp     l901C                   // 9026
l9029:
        dec     $AD                     // 9029
        dec     $C2                     // 902B
        dex                             // 902D
        bne     l901F                   // 902E
l9030:
        rts                             // 9030

// G: go
mon_g:
        jsr     s917E                   // 9031
        lda     $0164                   // 9034
        cmp     io2_cfg_self+IO2        // 9037
        beq     l9040                   // 903A
        clc                             // 903C
        jmp     l8CF8                   // 903D
l9040:
        ldx     #$28                    // 9040
l9042:
        lda     e907C,x                 // 9042
        sta     $0120,x                 // 9045
        dex                             // 9048
        bpl     l9042                   // 9049
        lda     #$36                    // 904B
        ldy     #$01                    // 904D
        jsr     s8D35                   // 904F
        ldx     $015E                   // 9052
        txs                             // 9055
        lda     $0158                   // 9056
        sta     $0135                   // 9059
        lda     $0159                   // 905C
        sta     $0134                   // 905F
        ldx     io2_cfg_tab+5+IO2       // 9062
        lda     $015A                   // 9065
        jmp     l9FA5+$4000             // 9068
l906B:
        sta     $015B                   // 906B
        stx     $015C                   // 906E
        sty     $015D                   // 9071
        php                             // 9074
        pla                             // 9075
        sta     $015A                   // 9076
        jmp     l9112                   // 9079
e907C:
        stx     AR_CTRL                 // 907C
        pha                             // 907F
        ldx     $015C                   // 9080
        ldy     $015D                   // 9083
        lda     $015F                   // 9086
        sta     $01                     // 9089
        lda     $015B                   // 908B
        plp                             // 908E
        jmp     k_reset                 // 908F
e9092:
        lda     $01                     // 9092
        sta     $015F                   // 9094
        lda     #$37                    // 9097
        sta     $01                     // 9099
        jsr     io2_bank_back+$4000     // 909B
        jmp     l90DB                   // 909E
s90A1:
        ldy     #$3B                    // 90A1
        jsr     s9270                   // 90A3
        lda     $0158                   // 90A6
        jsr     s8E0E                   // 90A9
        lda     $0159                   // 90AC
        jsr     s8E0E                   // 90AF
        ldx     #$00                    // 90B2
l90B4:
        lda     $015B,x                 // 90B4
        jsr     s8E09                   // 90B7
        inx                             // 90BA
        cpx     #$05                    // 90BB
        bne     l90B4                   // 90BD
        jsr     s9179                   // 90BF
        lda     $015A                   // 90C2
s90C5:
        sec                             // 90C5
l90C6:
        rol                             // 90C6
        beq     l90D5                   // 90C7
        pha                             // 90C9
        lda     #$30                    // 90CA
        adc     #$00                    // 90CC
        jsr     CHROUT                  // 90CE
        pla                             // 90D1
        clc                             // 90D2
        bcc     l90C6                   // 90D3
l90D5:
        rts                             // 90D5
l90D6:
        lda     $01                     // 90D6
        sta     $015F                   // 90D8
l90DB:
        lda     #$37                    // 90DB
        sta     $01                     // 90DD
        cld                             // 90DF
        lda     VIC_CR1                 // 90E0
        ora     #$10                    // 90E3
        sta     VIC_CR1                 // 90E5
        jsr     k_ioinit                // 90E8
        ldx     #$05                    // 90EB
l90ED:
        pla                             // 90ED
        sta     $0158,x                 // 90EE
        dex                             // 90F1
        bpl     l90ED                   // 90F2
        lda     $0159                   // 90F4
        bne     l90FC                   // 90F7
        dec     $0158                   // 90F9
l90FC:
        dec     $0159                   // 90FC
        jsr     print_cr                // 90FF
        lda     #$42                    // 9102
        jsr     CHROUT                  // 9104
        lda     #$2A                    // 9107
        jsr     CHROUT                  // 9109
        jsr     print_cr                // 910C
        jsr     s8D19                   // 910F
l9112:
        tsx                             // 9112
        stx     $015E                   // 9113
        jsr     s8D31                   // 9116

// R: registers
mon_r:
        jsr     print_cr                // 9119
        lda     #<mon_reg_header        // 911C
        ldy     #>mon_reg_header        // 911E
        jsr     b_strout                // 9120
        jsr     s90A1                   // 9123

// main command loop
mon_loop:
        lda     $9A                     // 9126
        cmp     #$04                    // 9128
        bcc     l912F                   // 912A
        jsr     print_cr                // 912C
l912F:
        jsr     CLALL                   // 912F
l9132:
        ldy     #$00                    // 9132
        jsr     s9270                   // 9134
l9137:
        ldx     #$D0                    // 9137
        txs                             // 9139
        cld                             // 913A
        jsr     s9289                   // 913B
        tax                             // 913E
        beq     l9132                   // 913F
l9141:
        sta     $AA                     // 9141
        ldx     #$FF                    // 9143
l9145:
        inx                             // 9145
        lda     mon_commands,x          // 9146
        bne     l914E                   // 9149
        jmp     mon_error               // 914B
l914E:
        cmp     $AA                     // 914E
        bne     l9145                   // 9150
        jsr     s9158                   // 9152
        jmp     mon_loop                // 9155
s9158:
        txa                             // 9158
        asl                             // 9159
        tax                             // 915A
        lda     mon_handlers+1,x        // 915B
        pha                             // 915E
        lda     mon_handlers,x          // 915F
        pha                             // 9162
        jsr     mem_code_install        // 9163
        lda     $BA                     // 9166
        cmp     #$08                    // 9168
        bcs     l9170                   // 916A
        lda     #$08                    // 916C
        sta     $BA                     // 916E
l9170:
        jmp.abs $0073                   // 9170
print_cr:
        lda     #$0D                    // 9173
.label s9176 = * + 1
        bit     $24A9                   // 9175
l9178:
.label s9179 = * + 1
        bit     $20A9                   // 9178
        jmp     CHROUT                  // 917B
s917E:
        ldx     $0159                   // 917E
        ldy     $0158                   // 9181
        jsr.abs $0079                   // 9184
        beq     l9190                   // 9187
        jsr     get_addr                // 9189
        ldx     $AC                     // 918C
        ldy     $AD                     // 918E
l9190:
        stx     $0159                   // 9190
        sty     $0158                   // 9193
        rts                             // 9196
s9197:
        lda     #$01                    // 9197
l9199:
        pha                             // 9199
        jsr.abs $0073                   // 919A
        cmp     #$31                    // 919D
        pla                             // 919F
        rol                             // 91A0
        dex                             // 91A1
        bcc     l9199                   // 91A2
        tax                             // 91A4
        jmp.abs $0073                   // 91A5
s91A8:
        jsr.abs $0079                   // 91A8
        cmp     #$2B                    // 91AB
        bne     l91CE                   // 91AD
        stx     $02                     // 91AF
        sty     $03                     // 91B1
        jsr.abs $0073                   // 91B3
        jsr     $B79E                   // 91B6
        txa                             // 91B9
        pha                             // 91BA
        jsr.abs $0079                   // 91BB
        beq     l91C7                   // 91BE
        cmp     #$2C                    // 91C0
        bne     l91C7                   // 91C2
        jsr.abs $0073                   // 91C4
l91C7:
        ldx     $02                     // 91C7
        ldy     $03                     // 91C9
        pla                             // 91CB
        clc                             // 91CC
        rts                             // 91CD
l91CE:
        jsr.abs $0079                   // 91CE
        jsr     s91F3                   // 91D1
        asl                             // 91D4
        asl                             // 91D5
        asl                             // 91D6
        asl                             // 91D7
        sta     $9F                     // 91D8
        jsr.abs $0073                   // 91DA
        jsr     s91F3                   // 91DD
        pha                             // 91E0
        jsr.abs $0073                   // 91E1
        pla                             // 91E4
        ora     $9F                     // 91E5
        clc                             // 91E7
        rts                             // 91E8
s91E9:
        jsr.abs $0079                   // 91E9
        cmp     #$2C                    // 91EC
        bne     l920C                   // 91EE
        jmp.abs $0073                   // 91F0
s91F3:
        bcs     l91F8                   // 91F3
        adc     #$D0                    // 91F5
        rts                             // 91F7
l91F8:
        cmp     #$41                    // 91F8
        bcc     l9203                   // 91FA
        cmp     #$47                    // 91FC
        bcs     l9203                   // 91FE
        adc     #$C9                    // 9200
        rts                             // 9202
l9203:
        pla                             // 9203
        pla                             // 9204
        sec                             // 9205
l9206:
        rts                             // 9206
get_hex_byte:
        jsr     s91A8                   // 9207
        bcc     l9206                   // 920A
l920C:
        jmp     mon_error               // 920C
e920F:
        jmp     mon_loop                // 920F
get_addr:
        ldy     #$AD                    // 9212
.label s9215 = * + 1
        bit     $AFA0                   // 9214
.label s9218 = * + 1
        bit     $C2A0                   // 9217
.label s921B = * + 1
        bit     $C4A0                   // 921A
        jsr     get_hex_byte            // 921D
        sta.abs $0000,y                 // 9220
        jsr     get_hex_byte            // 9223
        dey                             // 9226
        sta.abs $0000,y                 // 9227
        ldy     #$00                    // 922A
        jmp.abs $0079                   // 922C
s922F:
        lda     #$FF                    // 922F
        sta     $AE                     // 9231
        sta     $AF                     // 9233
        jsr.abs $0079                   // 9235
        beq     l9247                   // 9238
        jsr     get_addr                // 923A
        bne     l924A                   // 923D
        lda     $AC                     // 923F
        sta     $AE                     // 9241
        lda     $AD                     // 9243
        sta     $AF                     // 9245
l9247:
        ldy     #$00                    // 9247
        rts                             // 9249
l924A:
        cmp     #$2D                    // 924A
        beq     l9247                   // 924C
        ldy     #$02                    // 924E
        lda     ($7A),y                 // 9250
        cmp     #$20                    // 9252
        beq     l9247                   // 9254
        jsr     s9215                   // 9256
s9259:
        jsr     l9744                   // 9259
        bcc     l9247                   // 925C
        jmp     l920C                   // 925E
s9261:
        inc     $C1                     // 9261
        bne     s9267                   // 9263
        inc     $C2                     // 9265
s9267:
        inc     $AC                     // 9267
        bne     l926D                   // 9269
        inc     $AD                     // 926B
l926D:
        jmp     l9744                   // 926D
s9270:
        jsr     print_cr                // 9270
s9273:
        lda     $0165                   // 9273
        bpl     l927C                   // 9276
        sta     $C7                     // 9278
        and     #$7F                    // 927A
l927C:
        jsr     CHROUT                  // 927C
        lda     #$00                    // 927F
        sta     $C7                     // 9281
        tya                             // 9283
        beq     l92A6                   // 9284
        jmp     CHROUT                  // 9286
s9289:
        cli                             // 9289
        ldy     #$00                    // 928A
        sty     $D4                     // 928C
        iny                             // 928E
        sty     $13                     // 928F
        jsr     jt_input_line           // 9291
l9294:
        stx     $7A                     // 9294
        sty     $7B                     // 9296
        inx                             // 9298
        stx     $13                     // 9299
l929B:
        jsr.abs $0073                   // 929B
        cmp     #$2E                    // 929E
        beq     l929B                   // 92A0
        ldx     $8F                     // 92A2
        bpl     l92A7                   // 92A4
l92A6:
        rts                             // 92A6
l92A7:
        tay                             // 92A7
        jsr     mem_code_install        // 92A8
        tya                             // 92AB
        beq     l92CA                   // 92AC
        jsr.abs $0073                   // 92AE
        jsr     get_addr                // 92B1
        ldx     $8F                     // 92B4
        beq     l92CA                   // 92B6
        jsr     print_cr                // 92B8
        ldy     $A8                     // 92BB
        bne     l92C7                   // 92BD
        jsr     mem_read                // 92BF
        jsr     s9611                   // 92C2
        inc     $A8                     // 92C5
l92C7:
        jsr     e9739                   // 92C7
l92CA:
        ldx     $8F                     // 92CA
        jsr     s92DE                   // 92CC
        sei                             // 92CF
        ldx     $D6                     // 92D0
        ldy     $8E                     // 92D2
        jsr     s8EEA                   // 92D4
        lda     ($D1),y                 // 92D7
        sta     $CE                     // 92D9
        jmp     s9289                   // 92DB
s92DE:
        lda     $A8                     // 92DE
        cmp     #$08                    // 92E0
        bcc     l92EF                   // 92E2
        txa                             // 92E4
        bne     l92EA                   // 92E5
        jmp     l8E86                   // 92E7
l92EA:
        jsr     l8DBD                   // 92EA
        beq     l92F8                   // 92ED
l92EF:
        txa                             // 92EF
        bne     l92F5                   // 92F0
        jmp     l94F4                   // 92F2
l92F5:
        jsr     dis_line                // 92F5
l92F8:
        jmp     e9739                   // 92F8
s92FB:
        jsr     s9333                   // 92FB
l92FE:
        jsr.abs $0079                   // 92FE
        beq     l9311                   // 9301
        cmp     #$22                    // 9303
        beq     s9312                   // 9305
        jsr     get_hex_byte            // 9307
        sta     ($BB),y                 // 930A
        inc     $B7                     // 930C
        iny                             // 930E
        bne     l92FE                   // 930F
l9311:
        rts                             // 9311
s9312:
        ldy     #$00                    // 9312
        lda     ($7A),y                 // 9314
        cmp     #$22                    // 9316
        bne     l931C                   // 9318
        inc     $7A                     // 931A
l931C:
        lda     ($7A),y                 // 931C
        clc                             // 931E
        beq     l9328                   // 931F
        cmp     #$22                    // 9321
        beq     l9328                   // 9323
        iny                             // 9325
        bne     l931C                   // 9326
l9328:
        jsr     s9333                   // 9328
        tya                             // 932B
        adc     $7A                     // 932C
        sta     $7A                     // 932E
        jmp.abs $0079                   // 9330
s9333:
        lda     $7A                     // 9333
        sta     $BB                     // 9335
        lda     $7B                     // 9337
        sta     $BC                     // 9339
        sty     $B7                     // 933B
        rts                             // 933D
s933E:
        jsr.abs $0079                   // 933E
        beq     l936D                   // 9341
        cmp     #$22                    // 9343
        bne     l936D                   // 9345
        jsr     s9312                   // 9347
        beq     l935E                   // 934A
        jsr     s91E9                   // 934C
        jsr     $B79E                   // 934F
        stx     $BA                     // 9352
        beq     l935E                   // 9354
        jsr     s91E9                   // 9356
        jsr     s921B                   // 9359
        lda     #$01                    // 935C
l935E:
        cmp     #$00                    // 935E
        rts                             // 9360
s9361:
        cli                             // 9361
        jsr     GETIN                   // 9362
        cmp     #$03                    // 9365
        beq     l936D                   // 9367
        cmp     #$11                    // 9369
        bne     l935E                   // 936B
l936D:
        jsr     e9739                   // 936D
l9370:
        bit     $C5                     // 9370
        bvc     l9370                   // 9372
        jmp     l8E9D                   // 9374
s9377:
        jsr     s9361                   // 9377
        beq     l938E                   // 937A
l937C:
        jsr     s9361                   // 937C
        beq     l937C                   // 937F
        cmp     #$87                    // 9381
        beq     l938C                   // 9383
        cmp     #$88                    // 9385
        clc                             // 9387
        bne     l938E                   // 9388
        lda     #$00                    // 938A
l938C:
        sta     $8D                     // 938C
l938E:
        lda     $8D                     // 938E
        rts                             // 9390

// P: printer on/off
mon_p:
        cmp     #$49                    // 9391
        bne     l939D                   // 9393
        ldy     #$01                    // 9395
        lda     ($7A),y                 // 9397
        cmp     #$2A                    // 9399
        beq     l93AD                   // 939B
l939D:
        lda     #$04                    // 939D
        tax                             // 939F
        ldy     #$FF                    // 93A0
        jsr     SETLFS                  // 93A2
        jsr     OPEN                    // 93A5
        ldx     #$04                    // 93A8
        jsr     CHKOUT                  // 93AA
l93AD:
        jsr.abs $0079                   // 93AD
        jmp     l9141                   // 93B0

// L: load
mon_l:
        lda     #$00                    // 93B3
l93B5:
.label mon_v = * + 1
        bit     $01A9                   // 93B5
        sta     $0A                     // 93B8
        sta     $93                     // 93BA
        jsr     s933E                   // 93BC
        eor     #$01                    // 93BF
        sta     $B9                     // 93C1
        cpx     #$08                    // 93C3
        bcs     l93DB                   // 93C5
        lda     $B9                     // 93C7
        bne     l93DB                   // 93C9
        jsr     bank_call+1             // 93CB
        .word   $F72C                   // 93CE
        bcs     l93E6                   // 93D0
        sec                             // 93D2
        jsr     bank_call+1             // 93D3
        .word   $F57D                   // 93D6
        jmp     l93E6                   // 93D8
l93DB:
        lda     $93                     // 93DB
        ldx     $C3                     // 93DD
        ldy     $C4                     // 93DF
        jsr     bank_call+1             // 93E1
        .word   LOAD                    // 93E4
l93E6:
        bcs     l93F7                   // 93E6
        lda     $0A                     // 93E8
        bne     l93F7                   // 93EA
        lda     $90                     // 93EC
        and     #$BF                    // 93EE
        bne     l93F7                   // 93F0
        ldx     $AE                     // 93F2
        ldy     $AF                     // 93F4
        rts                             // 93F6
l93F7:
        jmp     $E178                   // 93F7

// S: save
mon_s:
        jsr     s933E                   // 93FA
        beq     l9425                   // 93FD
        lda     $C3                     // 93FF
        sta     $C1                     // 9401
        lda     $C4                     // 9403
        sta     $C2                     // 9405
        jsr.abs $0079                   // 9407
        beq     l9425                   // 940A
        jsr     s91E9                   // 940C
        jsr     s9215                   // 940F
        jsr.abs $0079                   // 9412
        bne     l9428                   // 9415
        ldx     $AE                     // 9417
        ldy     $AF                     // 9419
        lda     #$C1                    // 941B
        jsr     bank_call+1             // 941D
        .word   SAVE                    // 9420
        jmp     l943F                   // 9422
l9425:
        jmp     mon_error               // 9425
l9428:
        jsr     s91E9                   // 9428
        jsr     s921B                   // 942B
        lda     $BA                     // 942E
        cmp     #$08                    // 9430
        bcc     l943C                   // 9432
        jsr     bank_call+2             // 9434
        .word   bank2.jt_save2          // 9437 -> bank 2: jt_save2
        jmp     l943F                   // 9439
l943C:
        jsr     jt_tape_save            // 943C
l943F:
        bcc     l9489                   // 943F
        jmp     $E1D1                   // 9441

// N: number conversion
mon_n:
        jsr     s948A                   // 9444
        jsr     print_cr                // 9447
        jsr     s9176                   // 944A
        ldy     #$15                    // 944D
        jsr     s8E28                   // 944F
        jsr     s9179                   // 9452
        lda     #$25                    // 9455
        jsr     CHROUT                  // 9457
        lda     $15                     // 945A
        beq     l9461                   // 945C
        jsr     s90C5                   // 945E
l9461:
        lda     $14                     // 9461
        jsr     s90C5                   // 9463
        jsr     s9179                   // 9466
        ldx     $14                     // 9469
        lda     $15                     // 946B
        jsr     b_linprt                // 946D
        lda     $15                     // 9470
        bne     l9489                   // 9472
        lda     $14                     // 9474
        tax                             // 9476
        and     #$7F                    // 9477
        cmp     #$20                    // 9479
        bcc     l9489                   // 947B
        jsr     s9179                   // 947D
        lda     #$27                    // 9480
        jsr     CHROUT                  // 9482
        txa                             // 9485
        jsr     CHROUT                  // 9486
l9489:
        rts                             // 9489
s948A:
        pha                             // 948A
        jsr.abs $0073                   // 948B
        pla                             // 948E
        ldx     #$00                    // 948F
        stx     $15                     // 9491
        cmp     #$24                    // 9493
        bne     l94AB                   // 9495
        jsr     get_hex_byte            // 9497
        sta     $14                     // 949A
        jsr.abs $0079                   // 949C
        beq     l94AA                   // 949F
        jsr     get_hex_byte            // 94A1
        ldx     $14                     // 94A4
        sta     $14                     // 94A6
        stx     $15                     // 94A8
l94AA:
        rts                             // 94AA
l94AB:
        cmp     #$25                    // 94AB
        beq     l94B8                   // 94AD
        clc                             // 94AF
        dec     $7A                     // 94B0
        jsr     $AD8A                   // 94B2
        jmp     $B7F7                   // 94B5
l94B8:
        dec     $7A                     // 94B8
        jsr     s9197                   // 94BA
        stx     $14                     // 94BD
        beq     l94AA                   // 94BF
        dec     $7A                     // 94C1
        jsr     s9197                   // 94C3
        lda     $14                     // 94C6
        stx     $14                     // 94C8
        sta     $15                     // 94CA
        rts                             // 94CC

// D: disassemble
mon_d:
        lda     #$02                    // 94CD
        sta     $0166                   // 94CF
        jsr     s922F                   // 94D2
        sty     $8D                     // 94D5
l94D7:
        jsr     print_cr                // 94D7
        ldx     $D6                     // 94DA
        stx     $8F                     // 94DC
        jsr     dis_line                // 94DE
l94E1:
        jsr     s9377                   // 94E1
        beq     l94EC                   // 94E4
        jsr     l94F4                   // 94E6
        jmp     l94E1                   // 94E9
l94EC:
        jsr     e9739                   // 94EC
        bcc     l94D7                   // 94EF
        jmp     mon_loop                // 94F1
l94F4:
        jsr     s8EB4                   // 94F4
        lda     #$C1                    // 94F7
        sta     $0107                   // 94F9
        lda     #$15                    // 94FC
        sta     $25                     // 94FE
l9500:
        lda     $AC                     // 9500
        sec                             // 9502
        sbc     $25                     // 9503
        sta     $C1                     // 9505
        lda     $AD                     // 9507
        sbc     #$00                    // 9509
        sta     $C2                     // 950B
        ldy     #$01                    // 950D
l950F:
        sty     $24                     // 950F
        jsr     mem_read                // 9511
        jsr     s9611                   // 9514
        ldy     $24                     // 9517
        bcc     l9522                   // 9519
        iny                             // 951B
        cpy     $25                     // 951C
        bcc     l950F                   // 951E
        bcs     l9535                   // 9520
l9522:
        tya                             // 9522
        sec                             // 9523
        adc     $A8                     // 9524
        cmp     $25                     // 9526
        beq     l9538                   // 9528
        tay                             // 952A
        bcc     l950F                   // 952B
        dec     $25                     // 952D
        bne     l9500                   // 952F
        ldy     #$01                    // 9531
        bne     l9537                   // 9533
l9535:
        ldy     $25                     // 9535
l9537:
        dey                             // 9537
l9538:
        tya                             // 9538
        clc                             // 9539
        adc     $C1                     // 953A
        sta     $AC                     // 953C
        lda     $C2                     // 953E
        adc     #$00                    // 9540
        sta     $AD                     // 9542
        jsr     s992A                   // 9544
