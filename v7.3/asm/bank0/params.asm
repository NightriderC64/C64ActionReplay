.filenamespace bank0
//----------------------------------------------------------------------------
// P PARAMETERS (load and apply a parameter file)
//----------------------------------------------------------------------------
// ROM $90F2-$933D


// P: PARAMETERS
menu_parameters:
        jsr     print_inline_y          // 90F2
        .text   "PARAMETER CODE : "     // 90F5
        .byte   $00                     // 9106
        jsr     s9AD6                   // 9107
        beq     l916B                   // 910A
        jsr     s9234                   // 910C
        ldy     #$03                    // 910F
l9111:
        lda     ($BB),y                 // 9111
        cmp     d_nova,y                // 9113
        bne     l9125                   // 9116
        dey                             // 9118
        bpl     l9111                   // 9119
        jsr     s926E                   // 911B
        jmp     l9160                   // 911E
d_nova:
        .text   "NOVA"                  // 9121
l9125:
        lda     #$08                    // 9125
        sta     $BA                     // 9127
        jsr     s9A80                   // 9129
        bcc     l9135                   // 912C
        cmp     #$05                    // 912E
        beq     l9132                   // 9130
l9132:
        jmp     l9412                   // 9132
l9135:
        lda     $AE                     // 9135
        cmp     #$BB                    // 9137
        bne     l913F                   // 9139
        cmp     $AF                     // 913B
        beq     l916E                   // 913D
l913F:
        clv                             // 913F
l9140:
        php                             // 9140
        jsr     UNTLK                   // 9141
        jsr     k_closeser              // 9144
        plp                             // 9147
        bvs     l9160                   // 9148
        jsr     print_inline_y          // 914A
        .byte   $0D                     // 914D
        .text   "WRONG FILETYPE"        // 914E
        .byte   $00                     // 915C
        jmp     l9168                   // 915D
l9160:
        cli                             // 9160
        jsr     print_inline_y          // 9161
        .byte   $0D,$4F,$4B,$00         // 9164
l9168:
        jsr     press_key               // 9168
l916B:
        jmp     ($0334)                 // 916B
l916E:
        ldx     #$FB                    // 916E
        txs                             // 9170
        bit     $90                     // 9171
        bvs     l9140                   // 9173
        jsr     ACPTR                   // 9175
        tay                             // 9178
        jsr     ACPTR                   // 9179
        sta     $BB                     // 917C
        sty     $8D                     // 917E
        tya                             // 9180
        asl                             // 9181
        tay                             // 9182
        lda     param_handlers+1,y      // 9183
        pha                             // 9186
        lda     param_handlers,y        // 9187
        pha                             // 918A
        ldy     #$00                    // 918B
        rts                             // 918D
e918E:
        jsr     s9198                   // 918E
        sta     $8E                     // 9191
s9193:
        jsr     s9198                   // 9193
        sta     $8F                     // 9196
s9198:
        lda     $BB                     // 9198
        pha                             // 919A
        jsr     ACPTR                   // 919B
        sta     $BB                     // 919E
        bit     $90                     // 91A0
        bvs     l916E                   // 91A2
        pla                             // 91A4
        cmp     #$BB                    // 91A5
        bne     l91AD                   // 91A7
        cmp     $BB                     // 91A9
        beq     l916E                   // 91AB
l91AD:
        clc                             // 91AD
        rts                             // 91AE
        .byte   $A9,$40,$85,$90,$D0,$EB // 91AF
param_handlers:
        .word   l91AD+2-1               // 91B5
        .word   e91C5-1                 // 91B7
        .word   e91CE-1                 // 91B9
        .word   l91E1-1                 // 91BB
        .word   e91EF-1                 // 91BD
        .word   e91FD-1                 // 91BF
        .word   e91FD-1                 // 91C1
        .word   e922B-1                 // 91C3
e91C5:
        jsr     e918E                   // 91C5
        jsr     s9C98                   // 91C8
        jmp     e91C5                   // 91CB
e91CE:
        jsr     e918E                   // 91CE
        bcc     l91D6                   // 91D1
l91D3:
        jsr     s9198                   // 91D3
l91D6:
        jsr     s9C98                   // 91D6
        inc     $8E                     // 91D9
        bne     l91D3                   // 91DB
        inc     $8F                     // 91DD
        bne     l91D3                   // 91DF
l91E1:
        jsr     s9193                   // 91E1
        sta     $08E0                   // 91E4
        lda     $8F                     // 91E7
        sta     $08E1                   // 91E9
        jmp     l91E1                   // 91EC
e91EF:
        jsr     s9193                   // 91EF
        sta     $08EF                   // 91F2
        lda     $8F                     // 91F5
        sta     $08EE                   // 91F7
        jmp     e91EF                   // 91FA
e91FD:
        jsr     e918E                   // 91FD
        sta     ($8E),y                 // 9200
        lda     $8E                     // 9202
        sta     $7A                     // 9204
        lda     $8F                     // 9206
        sta     $7B                     // 9208
l920A:
        jsr     ACPTR                   // 920A
        inc     $8E                     // 920D
        bne     l9213                   // 920F
        inc     $8F                     // 9211
l9213:
        sta     ($8E),y                 // 9213
        bit     $90                     // 9215
        bvc     l920A                   // 9217
        jsr     UNTLK                   // 9219
        jsr     k_closeser              // 921C
        lda     $8D                     // 921F
        cmp     #$06                    // 9221
        beq     l9228                   // 9223
        jmp     ($008E)                 // 9225
l9228:
        jmp     ($007A)                 // 9228
e922B:
        jsr     s9198                   // 922B
        jsr     CHROUT                  // 922E
        jmp     e922B                   // 9231
s9234:
        ldy     #$01                    // 9234
        lda     ($BB),y                 // 9236
        cmp     #$2E                    // 9238
        bne     l924A                   // 923A
        dey                             // 923C
        lda     ($BB),y                 // 923D
        ldx     #$08                    // 923F
        cmp     #$45                    // 9241
        beq     l924B                   // 9243
        dex                             // 9245
        cmp     #$54                    // 9246
        beq     l924B                   // 9248
l924A:
        rts                             // 924A
l924B:
        stx     $BA                     // 924B
        pla                             // 924D
        pla                             // 924E
        jsr     s9E05                   // 924F
        jsr     bank_call+1             // 9252
        .word   bank1.jt_set_vectors    // 9255 -> bank 1: jt_set_vectors
        lda     #$00                    // 9257
        sta     $B9                     // 9259
        tax                             // 925B
        ldy     #$0A                    // 925C
        jsr     bank_call+1             // 925E
        .word   $FFD5                   // 9261 -> bank 1
        bcs     l926B                   // 9263
        jsr     $0A00                   // 9265
        jmp     ($0334)                 // 9268
l926B:
        jmp     l9412                   // 926B
s926E:
        ldy     #$02                    // 926E
l9270:
        lda     $1FD3,y                 // 9270
        cmp     l928D+2,y               // 9273
        bne     l9292                   // 9276
        dey                             // 9278
        bpl     l9270                   // 9279
        lda     #$35                    // 927B
        sta     $1FD3                   // 927D
        lda     #$39                    // 9280
        sta     $1FD4                   // 9282
        sta     $1FD5                   // 9285
        lda     #$38                    // 9288
        sta     $1E8E                   // 928A
l928D:
        clc                             // 928D
        rts                             // 928E
        .byte   $32,$35,$30             // 928F
l9292:
        lda     #$FF                    // 9292
        sta     $AB                     // 9294
l9296:
        inc     $AB                     // 9296
        lda     $AB                     // 9298
        asl                             // 929A
        asl                             // 929B
        tax                             // 929C
        lda     d9328,x                 // 929D
        sta     $8E                     // 92A0
        lda     d9328+1,x               // 92A2
        sta     $8F                     // 92A5
        beq     l928D                   // 92A7
        ldy     #$02                    // 92A9
        sei                             // 92AB
l92AC:
        jsr     $02B3                   // 92AC
        cmp     d92E2,y                 // 92AF
        bne     l9296                   // 92B2
        dey                             // 92B4
        bpl     l92AC                   // 92B5
        lda     d9328+2,x               // 92B7
        sta     $8E                     // 92BA
        lda     d9328+3,x               // 92BC
        sta     $8F                     // 92BF
        ldy     #$48                    // 92C1
l92C3:
        lda     d92E2+3,y               // 92C3
        cmp     #$BB                    // 92C6
        bne     l92DA                   // 92C8
        tya                             // 92CA
        clc                             // 92CB
        adc     $8E                     // 92CC
        sta     $08EE                   // 92CE
        lda     $8F                     // 92D1
        adc     #$00                    // 92D3
        sta     $08EF                   // 92D5
        lda     #$A5                    // 92D8
l92DA:
        jsr     $02A7                   // 92DA
        dey                             // 92DD
        bpl     l92C3                   // 92DE
        bmi     l9296                   // 92E0
d92E2:
        lda     #$F4                    // 92E2
        sta     $AE20                   // 92E4
        .byte   $FF                     // 92E7
l92E8:
        lda     #$01                    // 92E8
        sta     $B9                     // 92EA
        lda     #$08                    // 92EC
        sta     $BA                     // 92EE
        lda     #$00                    // 92F0
        sta     $9D                     // 92F2
        jsr     $F4BB                   // 92F4
        bcs     l9304                   // 92F7
        lda     #$00                    // 92F9
        sta     $90                     // 92FB
        lda     #$01                    // 92FD
        sta     $BA                     // 92FF
        cli                             // 9301
        clc                             // 9302
        rts                             // 9303
l9304:
        ldx     CIA1_DDRA               // 9304
        ldy     CIA1_DDRB               // 9307
        lda     #$FF                    // 930A
        sta     CIA1_DDRA               // 930C
        lda     #$00                    // 930F
        sta     CIA1_DDRB               // 9311
        lda     #$7F                    // 9314
        sta     CIA1_PRA                // 9316
l9319:
        lda     CIA1_PRB                // 9319
        cmp     #$EF                    // 931C
        bne     l9319                   // 931E
e9320:
        stx     CIA1_DDRA               // 9320
        sty     CIA1_DDRB               // 9323
        beq     l92E8                   // 9326
d9328:
        cpx     $AF                     // 9328
        brk                             // 932A
        .byte   $AF,$0E,$D0,$09,$D0,$2B,$CF,$D9// 932B
        .byte   $CE,$4A,$03,$45,$03,$E4,$03,$B0// 9333
        .byte   $02,$00,$00             // 933B
