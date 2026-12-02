.filenamespace bank2
//----------------------------------------------------------------------------
// Cartridge header, NMI hooks, helpers, bank call trampoline
//----------------------------------------------------------------------------
// Signature, the RUN/STOP+RESTORE hooks used while the disk code runs, hex output of the
// end address, the bank call trampoline (JSR bank_call+n / .word target) and LISTEN helper.
// ROM $8000-$80ED


// CBM80 cartridge header (cold / warm start vectors)
cart_vectors:
        .word   cart_reset              // 8000 cold start
        .word   nmi_restore             // 8002 warm start (NMI)
        .byte   $C3,$C2,$CD,$38,$30     // 8004 "CBM80"
cart_reset:
        .byte   $4C,$EF,$FC             // 8009

// NMI while the disk code runs: RUN/STOP + RESTORE -> normal NMI, else reset VIC/IO and BREAK
nmi_restore:
        jsr     k_udtim_kbd             // 800C
        jsr     k_stop                  // 800F
        beq     l8017                   // 8012
        jmp     k_nmi_rs232             // 8014
l8017:
        bit     $FD15                   // 8017
        jsr     k_ioinit                // 801A
        jsr     k_cint_vic              // 801D
        lda     #$E3                    // 8020
        pha                             // 8022
        lda     #$7A                    // 8023
        pha                             // 8025
        lda     io2_cfg_tab+1+IO2       // 8026
        pha                             // 8029
        jmp     l9FE3+$4000             // 802A

// NMI during a turbo transfer: key pressed -> release the bus and end with ST=$80
nmi_abort_load:
        bit     CIA1_PRB                // 802D
        bmi     l8046                   // 8030
        lda     $1D                     // 8032
        and     #$03                    // 8034
        sta     CIA2_PRA                // 8036
        ldx     #$80                    // 8039
l803B:
        dey                             // 803B
        bne     l803B                   // 803C
        dex                             // 803E
        bne     l803B                   // 803F
        lda     #$80                    // 8041
        jmp     l880A                   // 8043
l8046:
        rti                             // 8046

// patch points (RTS) used as JSR hooks by the disk code
hook_rts:
        rts                             // 8047
l8048:
        rts                             // 8048

// direct mode: print " $xxxx" (end address $AE/$AF)
print_end_addr:
        ldy     #$AF                    // 8049
        bit     $9D                     // 804B
        bpl     l8048                   // 804D
        lda     #$20                    // 804F
        jsr     k_scrout                // 8051
        lda     #$24                    // 8054
        jsr     k_scrout                // 8056
        jsr     print_hex_zp            // 8059
        dey                             // 805C

// print zero page byte $00,Y as two hex digits
print_hex_zp:
        lda.abs $0000,y                 // 805D
        pha                             // 8060
        lsr                             // 8061
        lsr                             // 8062
        lsr                             // 8063
        lsr                             // 8064
        jsr     print_nybble            // 8065
        pla                             // 8068
        and     #$0F                    // 8069
print_nybble:
        clc                             // 806B
        adc     #$30                    // 806C
        cmp     #$3A                    // 806E
        bcc     l8074                   // 8070
        adc     #$06                    // 8072
l8074:
        jmp     k_scrout                // 8074

// JSR bank_call+n / .word target: call target in bank n
// (n = 0..3 cartridge bank, 4 = ?, 5 = kernal with the cartridge off)
// JSR bank_call+n: the trampoline takes n from the low byte of the JSR operand
        .errorif (bank_call & $FF) > $FA, "bank_call+5 must not cross a page"
bank_call:
        nop                             // 8077
        nop                             // 8078
        nop                             // 8079
        nop                             // 807A
        nop                             // 807B
        nop                             // 807C
        cld                             // 807D
        sta     $A5                     // 807E
        stx     $A6                     // 8080
        sty     $A7                     // 8082
        php                             // 8084
        pla                             // 8085
        sta     $A8                     // 8086
        pla                             // 8088
        sta     $9E                     // 8089
        clc                             // 808B
        adc     #$02                    // 808C
        tax                             // 808E
        pla                             // 808F
        sta     $9F                     // 8090
        adc     #$00                    // 8092
        pha                             // 8094
        txa                             // 8095
        pha                             // 8096
        lda     $9E                     // 8097
        bne     l809D                   // 8099
        dec     $9F                     // 809B
l809D:
        dec     $9E                     // 809D
        ldy     #$00                    // 809F
        lda     ($9E),y                 // 80A1
        sec                             // 80A3
        sbc     #<bank_call             // 80A4 JSR operand low byte - bank_call = bank
        tax                             // 80A6
        lda     #$10                    // 80A7
        pha                             // 80A9
        lda     #>(l9FE3+IO2-1)         // 80AA return through the I/O-2 page
        pha                             // 80AC
        lda     #<(l9FE3+IO2-1)         // 80AD
        pha                             // 80AF
        ldy     #$03                    // 80B0
        lda     ($9E),y                 // 80B2
        pha                             // 80B4
        dey                             // 80B5
        lda     ($9E),y                 // 80B6
        pha                             // 80B8
        lda     $A8                     // 80B9
        pha                             // 80BB
        lda     $A5                     // 80BC
        pha                             // 80BE
        lda     io2_cfg_tab+IO2,x       // 80BF
        ldx     $A6                     // 80C2
        ldy     $A7                     // 80C4
        jmp     l9FDE+$4000             // 80C6

// LISTEN device, SECOND $6F (command channel); 3 tries, C=1 = not present
listen_cmd:
        lda     #$6F                    // 80C9

// LISTEN device, SECOND A; 3 tries
listen_sa:
        sta     $9E                     // 80CB
        stx     $9F                     // 80CD
        ldx     #$03                    // 80CF
l80D1:
        lda     #$00                    // 80D1
        sta     $90                     // 80D3
        lda     $BA                     // 80D5
        jsr     LISTEN                  // 80D7
        lda     $9E                     // 80DA
        jsr     SECOND                  // 80DC
        lda     $90                     // 80DF
        asl                             // 80E1
        bcc     l80EB                   // 80E2
        jsr     UNLSN                   // 80E4
        dex                             // 80E7
        bne     l80D1                   // 80E8
        sec                             // 80EA
l80EB:
        ldx     $9F                     // 80EB
        rts                             // 80ED
