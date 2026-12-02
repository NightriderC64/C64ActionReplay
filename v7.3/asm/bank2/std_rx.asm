.filenamespace bank2
//----------------------------------------------------------------------------
// Standard (non track) receive loop and bus setup
//----------------------------------------------------------------------------
// Byte receiver copied to $0100 (also used in place from ROM), turbo bus init and
// reading the load address over normal IEC.
// ROM $8124-$8238


// load the file sent by the chain loader: copy receiver to $0100 and run it
std_load:
        ldy     #$94                    // 8124
l8126:
        lda     l813F+2,y               // 8126
        sta.abs $00FF,y                 // 8129
        dey                             // 812C
        bne     l8126                   // 812D
        sty     $90                     // 812F
        lda     $93                     // 8131
        beq     l813F                   // 8133
        lda     #$D0                    // 8135
        sta     $017E                   // 8137
        lda     #$08                    // 813A
        sta     $017F                   // 813C
l813F:
        jmp     $0100                   // 813F

// runs at $0100: receive [len, data...] blocks into ($AE)
std_rx_code:
// ---- code copied to $0100 before use (147 bytes) ----
rom_8142:
        .pseudopc $0100 {
        jsr     r100_013D               // 0100
        tay                             // 0103
        jsr     r100_013D               // 0104
        jsr     r100_013D               // 0107
        dey                             // 010A
        dey                             // 010B
        tya                             // 010C
r100_010D:
        cmp     #$FF                    // 010D
        beq     r100_0127               // 010F
        sta     $24                     // 0111
        ldy     #$00                    // 0113
        jsr     r100_0140               // 0115
        tya                             // 0118
        clc                             // 0119
        adc     $AE                     // 011A
        sta     $AE                     // 011C
        bcc     r100_0122               // 011E
        inc     $AF                     // 0120
r100_0122:
        jsr     r100_013D               // 0122
        bne     r100_010D               // 0125
r100_0127:
        asl                             // 0127
        php                             // 0128
        lda     $B8                     // 0129
        sta     $B9                     // 012B
        jsr     k_closeser              // 012D
        plp                             // 0130
        lda     #$00                    // 0131
        ror                             // 0133
        ora     $90                     // 0134
        sta     $90                     // 0136
        ldx     $AE                     // 0138
        ldy     $AF                     // 013A
        rts                             // 013C
r100_013D:
        lda     #$60                    // 013D
.label r100_0140 = * + 1
        bit     $E6A9                   // 013F
        sta     $017C                   // 0142
        nop                             // 0145
.label rx_byte = rom_8142 + 70// also called in place from ROM
        ldx     $A9                     // 0146
.label l818A = rom_8142 + 72// also called in place from ROM
r100_0148:
        bit     CIA2_PRA                // 0148
        bvc     r100_0148               // 014B
        sec                             // 014D
.label l8190 = rom_8142 + 78// also called in place from ROM
r100_014E:
        lda     VIC_RASTER              // 014E
        sbc     $AA                     // 0151
        bcc     r100_0159               // 0153
        and     #$07                    // 0155
        beq     r100_014E               // 0157
.label l819B = rom_8142 + 89// also called in place from ROM
r100_0159:
        lda     $A8                     // 0159
        sta     CIA2_PRA                // 015B
        bit     $1F                     // 015E
        bmi     r100_0165               // 0160
        bit     $80                     // 0162
        nop                             // 0164
.label l81A7 = rom_8142 + 101// also called in place from ROM
r100_0165:
        lda     CIA2_PRA                // 0165
        lsr                             // 0168
        lsr                             // 0169
        eor     CIA2_PRA                // 016A
        lsr                             // 016D
        lsr                             // 016E
        eor     CIA2_PRA                // 016F
        lsr                             // 0172
        lsr                             // 0173
        eor     CIA2_PRA                // 0174
        stx     CIA2_PRA                // 0177
        eor     $A8                     // 017A
        rts                             // 017C
        .byte   $01                     // 017D
        .byte   $91                     // 017E
        .byte   $AE                     // 017F
        .byte   $C6                     // 0180
        .byte   $01                     // 0181
        .byte   $C8                     // 0182
        .byte   $C6                     // 0183
        .byte   $24                     // 0184
        .byte   $D0                     // 0185
        .byte   $C1                     // 0186
        .byte   $60                     // 0187
        .byte   $51                     // 0188
        .byte   $AE                     // 0189
        .byte   $F0                     // 018A
        .byte   $F4                     // 018B
        .byte   $A9                     // 018C
        .byte   $30                     // 018D
        .byte   $85                     // 018E
        .byte   $90                     // 018F
        .byte   $D0                     // 0190
        .byte   $EE                     // 0191
        .byte   $EA                     // 0192
        }

// turbo bus init: $A8/$A9 = $DD00 values, $AA = raster window, wait CLK
bus_init:
        sei                             // 81D5
        lda     CIA2_PRA                // 81D6
        and     #$03                    // 81D9
        sta     $A8                     // 81DB
        ora     #$20                    // 81DD
        sta     $A9                     // 81DF
        sta     CIA2_PRA                // 81E1
        lda     VIC_CR1                 // 81E4
        and     #$07                    // 81E7
        clc                             // 81E9
        adc     #$2F                    // 81EA
        sta     $AA                     // 81EC
l81EE:
        bit     CIA2_PRA                // 81EE
        bvs     l81EE                   // 81F1
        rts                             // 81F3

// used by the LOADER program: patch the RAM copy of the warp receiver
loader_init_ram:
        lda     #$2C                    // 81F4
        sta     l8387+2                 // 81F6
        sta     l8398                   // 81F9 JMP -> BIT
        ldx     #$34                    // 81FC
        ldy     #$03                    // 81FE
        stx     l83BF+1                 // 8200 JMP $0334
        sty     l83BF+2                 // 8203
        ldy     #$C3                    // 8206
l8208:
        lda     warp_rx_sector-1,y      // 8208 copy to $0334
        sta     $0333,y                 // 820B
        dey                             // 820E
        bne     l8208                   // 820F
        lda     #<d_txt_movecursor      // 8211
        ldy     #>d_txt_movecursor      // 8213
        jmp     b_strout                // 8215

// open the file (SA $60) over IEC and read its load address
open_get_loadaddr:
        ldx     $B9                     // 8218
        jsr     io2_msg_searching+$4000 // 821A
        lda     $B8                     // 821D
        jsr     dos_open_sa             // 821F
        lda     $B8                     // 8222
        jsr     talk_sa_byte            // 8224
        sta     $AE                     // 8227
        lda     $90                     // 8229
        lsr                             // 822B
        lsr                             // 822C
        bcs     l8238                   // 822D
        jsr     ACPTR                   // 822F
        sta     $AF                     // 8232
        stx     $B9                     // 8234
        ldx     $AE                     // 8236
l8238:
        rts                             // 8238
