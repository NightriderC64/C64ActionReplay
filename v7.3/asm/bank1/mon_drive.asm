.filenamespace bank1
//----------------------------------------------------------------------------
// Monitor: drive memory access and disk blocks
//----------------------------------------------------------------------------
// M-R / M-W through the command channel, B-P and U1/U2 block read/write
// (also used by @H in bank 3 through the jump table).
// ROM $9909-$9B62

drv_mem_on:
        ldx     #$80                    // 9909
        ldy     #$80                    // 990B
        bne     l9902                   // 990D

// copy mon_mem_code to $0100
mem_code_install:
        ldx     #$57                    // 990F
l9911:
        lda     mon_mem_code,x          // 9911
        sta     $0100,x                 // 9914
        dex                             // 9917
        bpl     l9911                   // 9918
        inx                             // 991A
        lda     io2_cfg_self+IO2        // 991B
        sta     $0122                   // 991E
        sta     $013F                   // 9921
        lda     io2_cfg_tab+6+IO2       // 9924
        sta     $012F                   // 9927
s992A:
        lda     #$AC                    // 992A
        sta     $0107                   // 992C
        rts                             // 992F
s9930:
        lda     #$AC                    // 9930
s9932:
        sta     $0107                   // 9932

// C64 memory or drive memory (M-R)
mem_read:
        bit     $0161                   // 9935
        bpl     l993F                   // 9938
        lda     #$AD                    // 993A
        jmp     $0100                   // 993C
l993F:
        stx     $14                     // 993F
        ldx     $0107                   // 9941
        lda     $BA                     // 9944
        pha                             // 9946
        lda     $0161                   // 9947
        sta     $BA                     // 994A
        lda     #$52                    // 994C
        jsr     s99A5                   // 994E
        jsr     UNLSN                   // 9951
        lda     $BA                     // 9954
        jsr     TALK                    // 9956
        lda     #$6F                    // 9959
        jsr     TKSA                    // 995B
        jsr     ACPTR                   // 995E
        sta     $15                     // 9961
        jsr     UNTLK                   // 9963
l9966:
        ldx     $14                     // 9966
        pla                             // 9968
        sta     $BA                     // 9969
        lda     $15                     // 996B
        rts                             // 996D
s996E:
        pha                             // 996E
        lda     #$C1                    // 996F
        sta     $0107                   // 9971
        pla                             // 9974

// C64 memory or drive memory (M-W)
mem_write:
        sta     $0136                   // 9975
        bit     $0162                   // 9978
        bpl     l9982                   // 997B
        lda     #$8D                    // 997D
        jmp     $0100                   // 997F
l9982:
        lda     $BA                     // 9982
        pha                             // 9984
        lda     $0162                   // 9985
        sta     $BA                     // 9988
        stx     $14                     // 998A
        ldx     $0107                   // 998C
        lda     #$57                    // 998F
        jsr     s99A5                   // 9991
        lda     $0136                   // 9994
        jsr     CIOUT                   // 9997
        lda     #$0D                    // 999A
        jsr     CIOUT                   // 999C
        jsr     UNLSN                   // 999F
        jmp     l9966                   // 99A2
s99A5:
        jsr     s99D4                   // 99A5
        tya                             // 99A8
        clc                             // 99A9
        adc     $00,x                   // 99AA
        php                             // 99AC
        jsr     CIOUT                   // 99AD
        plp                             // 99B0
        lda     $01,x                   // 99B1
        adc     #$00                    // 99B3
        jsr     CIOUT                   // 99B5
        lda     #$01                    // 99B8
        jmp     CIOUT                   // 99BA

// LISTEN device, SECOND $6F
listen_cmd:
        lda     #$00                    // 99BD
        sta     $90                     // 99BF
        lda     $BA                     // 99C1
        jsr     LISTEN                  // 99C3
        lda     #$6F                    // 99C6
        jsr     SECOND                  // 99C8
        lda     $90                     // 99CB
        bpl     l99D2                   // 99CD
        jmp     k_err_devnp             // 99CF
l99D2:
        clc                             // 99D2
        rts                             // 99D3
s99D4:
        pha                             // 99D4
        jsr     listen_cmd              // 99D5
        bcc     l99DD                   // 99D8
        jmp     $E1D1                   // 99DA
l99DD:
        lda     #$4D                    // 99DD
        jsr     CIOUT                   // 99DF
        lda     #$2D                    // 99E2
        jsr     CIOUT                   // 99E4
        pla                             // 99E7
        jmp     CIOUT                   // 99E8
s99EB:
        sta     $50,x                   // 99EB
        inx                             // 99ED
        cpx     #$0A                    // 99EE
        bcc     l99F5                   // 99F0
        jmp     mon_error               // 99F2
l99F5:
        rts                             // 99F5
l99F6:
        cmp     #$42                    // 99F6
        bne     l9A07                   // 99F8
        jsr.abs $0073                   // 99FA
        cmp     #$52                    // 99FD
        beq     l9A33                   // 99FF
        cmp     #$57                    // 9A01
        beq     l9A36                   // 9A03
        bne     mon_block               // 9A05
l9A07:
        cmp     #$4D                    // 9A07
        bne     mon_block               // 9A09
        jsr.abs $0073                   // 9A0B
        cmp     #$45                    // 9A0E
        bne     mon_block               // 9A10
        jsr.abs $0073                   // 9A12
        jsr     get_addr                // 9A15
        lda     #$45                    // 9A18
        jsr     s99D4                   // 9A1A
        lda     $AC                     // 9A1D
        jsr     CIOUT                   // 9A1F
        lda     $AD                     // 9A22
        jsr     CIOUT                   // 9A24
        jmp     UNLSN                   // 9A27
mon_block:
        jsr     s9312                   // 9A2A
l9A2D:
        jsr     bank_call+2             // 9A2D
        .word   bank2.jt_wedge          // 9A30 -> bank 2: jt_wedge
        rts                             // 9A32
l9A33:
        jmp     l9A50                   // 9A33
l9A36:
        jmp     l9A70                   // 9A36
s9A39:
        lda     #$00                    // 9A39
        pha                             // 9A3B
        jsr     s9ACE                   // 9A3C
        jsr     print_inline            // 9A3F
        .text   "B-P 3 "                // 9A42
        .byte   $00                     // 9A48
        pla                             // 9A49
        jsr     s9AB7                   // 9A4A
        jmp     CLRCHN                  // 9A4D
l9A50:
        jsr     s9B0B                   // 9A50
        bcs     l9A6A                   // 9A53
l9A55:
        lda     #$31                    // 9A55
        jsr     s9A90                   // 9A57
l9A5A:
        jsr     s9AD9                   // 9A5A
        bcs     l9A5A                   // 9A5D
        ldy     #$00                    // 9A5F
l9A61:
        jsr     CHRIN                   // 9A61
        jsr     mem_write               // 9A64
        iny                             // 9A67
        bne     l9A61                   // 9A68
l9A6A:
        jsr     CLRCHN                  // 9A6A
        jmp     l9AE1                   // 9A6D
l9A70:
        jsr     s9B0B                   // 9A70
        bcs     l9A6A                   // 9A73
l9A75:
        jsr     s9A39                   // 9A75
l9A78:
        jsr     s9AD1                   // 9A78
        bcs     l9A78                   // 9A7B
        ldy     #$00                    // 9A7D
l9A7F:
        jsr     mem_read                // 9A7F
        jsr     CHROUT                  // 9A82
        iny                             // 9A85
        bne     l9A7F                   // 9A86
        jsr     s9A8E                   // 9A88
        jmp     l9A6A                   // 9A8B
s9A8E:
        lda     #$32                    // 9A8E
s9A90:
        pha                             // 9A90
        jsr     s9ACE                   // 9A91
        lda     #$55                    // 9A94
        jsr     CHROUT                  // 9A96
        pla                             // 9A99
        jsr     CHROUT                  // 9A9A
        jsr     print_inline            // 9A9D
        .text   ": 3 0 "                // 9AA0
        .byte   $00                     // 9AA6
        lda     $25                     // 9AA7
        jsr     s9AB7                   // 9AA9
        jsr     s9179                   // 9AAC
        lda     $26                     // 9AAF
        jsr     s9AB7                   // 9AB1
        jmp     CLRCHN                  // 9AB4
s9AB7:
        ldx     #$30                    // 9AB7
        sec                             // 9AB9
l9ABA:
        sbc     #$0A                    // 9ABA
        bcc     l9AC1                   // 9ABC
        inx                             // 9ABE
        bcs     l9ABA                   // 9ABF
l9AC1:
        adc     #$3A                    // 9AC1
        pha                             // 9AC3
        txa                             // 9AC4
        beq     l9ACA                   // 9AC5
        jsr     CHROUT                  // 9AC7
l9ACA:
        pla                             // 9ACA
        jmp     CHROUT                  // 9ACB
s9ACE:
        ldx     #$0F                    // 9ACE
.label s9AD1 = * + 1
        bit     $03A2                   // 9AD0
        jmp     CHKOUT                  // 9AD3
e9AD6:
        ldx     #$0F                    // 9AD6
l9AD8:
.label s9AD9 = * + 1
        bit     $03A2                   // 9AD8
e9ADB:
        jmp     CHKIN                   // 9ADB
e9ADE:
        lda     #$0F                    // 9ADE
l9AE0:
.label l9AE1 = * + 1
        bit     $03A9                   // 9AE0
        jsr     CLOSE                   // 9AE3
        jsr     CLRCHN                  // 9AE6
        clc                             // 9AE9
        rts                             // 9AEA

// OPEN 15,dev,15
open_cmd_chan:
        ldx     $BA                     // 9AEB
        lda     #$0F                    // 9AED
        tay                             // 9AEF
        jsr     SETLFS                  // 9AF0
        lda     #$00                    // 9AF3
l9AF5:
        jsr     SETNAM                  // 9AF5
        jmp     OPEN                    // 9AF8

// OPEN 3,dev,3,"#"
open_buffer:
        ldx     $BA                     // 9AFB
        lda     #$03                    // 9AFD
        tay                             // 9AFF
        jsr     SETLFS                  // 9B00
        lda     #$01                    // 9B03
        ldx     #<d9B62                 // 9B05
        ldy     #>d9B62                 // 9B07
        bne     l9AF5                   // 9B09
s9B0B:
        jsr.abs $0073                   // 9B0B
        jsr     get_hex_byte            // 9B0E
        pha                             // 9B11
        jsr     get_hex_byte            // 9B12
        tay                             // 9B15
        ldx     #$CF                    // 9B16
        jsr.abs $0079                   // 9B18
        beq     l9B21                   // 9B1B
        jsr     get_hex_byte            // 9B1D
        tax                             // 9B20
l9B21:
        pla                             // 9B21
block_setup:
        sta     $25                     // 9B22
        sty     $26                     // 9B24
        stx     $AD                     // 9B26
        lda     #$00                    // 9B28
        sta     $AC                     // 9B2A
        jsr     drv_mem_on              // 9B2C
        jsr     listen_cmd              // 9B2F
        bcs     l9B41                   // 9B32
        jsr     UNLSN                   // 9B34
        jsr     CLALL                   // 9B37
        jsr     open_cmd_chan           // 9B3A
        jsr     open_buffer             // 9B3D
        clc                             // 9B40
l9B41:
        rts                             // 9B41

// bank 1 entry: read block (C=1)
block_read:
        sec                             // 9B42
l9B43:
.label block_write = * + 1
        bit     $18                     // 9B43
        php                             // 9B45
        jsr     block_setup             // 9B46
        bcc     l9B4E                   // 9B49
        plp                             // 9B4B
        sec                             // 9B4C
        rts                             // 9B4D
l9B4E:
        jsr     mem_code_install        // 9B4E
        stx     $0163                   // 9B51
        lda     #$34                    // 9B54
        sta     $0160                   // 9B56
        plp                             // 9B59
        bcc     l9B5F                   // 9B5A
        jmp     l9A55                   // 9B5C
l9B5F:
        jmp     l9A75                   // 9B5F
d9B62:
        .text   "#"                     // 9B62
