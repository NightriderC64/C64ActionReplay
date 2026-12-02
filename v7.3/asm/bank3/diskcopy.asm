.filenamespace bank3
//----------------------------------------------------------------------------
// WHOLE DISK COPY (1541 only)
//----------------------------------------------------------------------------
// The copy loop runs in RAM at $0800 with bank 2 mapped and uses the bank 2 track
// loader and turbo save drive code.
// ROM $9937-$9CB5

diskcopy:
        lda     #$1D                    // 9937
        jsr     copy_options            // 9939
        bne     dc_1541_only            // 993C
        lda     $1F                     // 993E
        beq     l9968                   // 9940
        and     #$20                    // 9942
        bne     dc_main                 // 9944
dc_1541_only:
        jsr     print_inline            // 9946
        .byte   $0D                     // 9949
        .text   "DISKCOPY IS FOR 1541 ONLY"// 994A
        .byte   $0D,$00                 // 9963
        jmp     copy_exit               // 9965
l9968:
        jmp     l96EC                   // 9968
dc_main:
        jsr     ins_both                // 996B
        lda     $F9                     // 996E
        sta     $BA                     // 9970
        lda     #$00                    // 9972
        sta     $FD                     // 9974
        lda     #$0E                    // 9976
        sta     $FE                     // 9978
        jsr     s9B85                   // 997A
        ldy     #$00                    // 997D
        ldx     #$01                    // 997F
l9981:
        stx     $10                     // 9981
        bit     $8C                     // 9983
        bvs     l99B9                   // 9985
        sty     $24                     // 9987
        bit     $1F                     // 9989
        bmi     l999C                   // 998B
        jsr     bank_call+2             // 998D
        .word   bank2.zone_sectors      // 9990 -> bank 2: zone_sectors
        lda     $10                     // 9992
        asl                             // 9994
        asl                             // 9995
        tay                             // 9996
        lda     $0E00,y                 // 9997
        bcc     l99B3                   // 999A
l999C:
        lda     #$0E                    // 999C
        cpx     #$29                    // 999E
        adc     #$00                    // 99A0
        sta     $FE                     // 99A2
        lda     #$0A                    // 99A4
l99A6:
        clc                             // 99A6
        adc     #$06                    // 99A7
        cpx     #$29                    // 99A9
        beq     l99B0                   // 99AB
        dex                             // 99AD
        bne     l99A6                   // 99AE
l99B0:
        tay                             // 99B0
        lda     ($FD),y                 // 99B1
l99B3:
        ldy     $24                     // 99B3
        cmp     $13                     // 99B5
        beq     l99BF                   // 99B7
l99B9:
        iny                             // 99B9
        lda     $10                     // 99BA
        sta     $0352,y                 // 99BC
l99BF:
        ldx     $10                     // 99BF
        inx                             // 99C1
        cpx     $F8                     // 99C2
        bne     l9981                   // 99C4
        iny                             // 99C6
        lda     #$FF                    // 99C7
        sta     $0352,y                 // 99C9
        lda     #$00                    // 99CC
        sta     $51                     // 99CE
        sta     $0352                   // 99D0
        inc     $51                     // 99D3
        ldx     #$00                    // 99D5
l99D7:
        lda     l9A40+1,x               // 99D7
        sta     $0800,x                 // 99DA
        lda     rom_9A41+$100,x         // 99DD
        sta     $0900,x                 // 99E0
        inx                             // 99E3
        bne     l99D7                   // 99E4
l99E6:
        clc                             // 99E6
        lda     $F9                     // 99E7
        jsr     dc_errors               // 99E9
        jsr     s98AB                   // 99EC
        jsr     bank_call+2             // 99EF
        .word   $0800                   // 99F2 RAM $0800 with bank 2 mapped
        lda     $50                     // 99F4
        pha                             // 99F6
        bit     $1F                     // 99F7
        bmi     l9A05                   // 99F9
        bit     $8C                     // 99FB
        bpl     l9A05                   // 99FD
        sec                             // 99FF
        lda     $FA                     // 9A00
        jsr     dc_errors               // 9A02
l9A05:
        pla                             // 9A05
        tax                             // 9A06
        lda     $0352,x                 // 9A07
        bmi     l9A14                   // 9A0A
        stx     $51                     // 9A0C
        jsr     s98AD                   // 9A0E
        jmp     l99E6                   // 9A11
l9A14:
        jsr     UNLSN                   // 9A14
        jsr     ask_another_disk        // 9A17
        bne     l9A1F                   // 9A1A
        jmp     dc_main                 // 9A1C
l9A1F:
        jmp     copy_exit               // 9A1F
dc_errors:
        sta     $BA                     // 9A22
        jsr     bank_call+2             // 9A24
        .word   r800_08C4               // 9A27 RAM $08C4 with bank 2 mapped
        bit     $8C                     // 9A29
        bpl     l9A40                   // 9A2B
        jsr     print_inline            // 9A2D
        .byte   $0D                     // 9A30
        .text   "ERRORS:"               // 9A31
        .byte   $00                     // 9A38
        ldx     $FE                     // 9A39
        lda     #$00                    // 9A3B
        jmp     b_linprt                // 9A3D
l9A40:
        rts                             // 9A40
// ---- code copied to $0800 before use (455 bytes) ----
rom_9A41:
        .pseudopc $0800 {
        jsr     bank2.dsk_enter         // 0800 (bank 2 mapped)
        txs                             // 0803
        lda     $FA                     // 0804
        sta     $BA                     // 0806
        lda     $51                     // 0808
        sta     $50                     // 080A
        lda     #$0B                    // 080C
        sta     $0E                     // 080E
        ldx     #$00                    // 0810
        stx     $AC                     // 0812
        ldy     #$14                    // 0814
        bit     $1F                     // 0816
        bpl     r800_081E               // 0818
        ldx     #$1C                    // 081A
        ldy     #$FF                    // 081C
r800_081E:
        jsr     bank2.upload            // 081E (bank 2 mapped)
        lda     #$FF                    // 0821
        bcs     r800_0856               // 0823
        jsr     bank2.save_ram_setup    // 0825 (bank 2 mapped)
        ldx     $50                     // 0828
        bit     $1F                     // 082A
        bmi     r800_0836               // 082C
        ldy     $0351,x                 // 082E
        iny                             // 0831
        tya                             // 0832
        jsr     bank2.tx_byte           // 0833 (bank 2 mapped)
r800_0836:
        ldx     $50                     // 0836
        lda     $0352,x                 // 0838
        sta     $10                     // 083B
        pha                             // 083D
        jsr     bank2.tx_byte           // 083E (bank 2 mapped)
        pla                             // 0841
        bmi     r800_0856               // 0842
        jsr     r800_0859               // 0844
        inc     $50                     // 0847
        lda     $0E                     // 0849
        clc                             // 084B
        adc     $13                     // 084C
        sta     $0E                     // 084E
        cmp     #$EB                    // 0850
        bcc     r800_0836               // 0852
        lda     #$00                    // 0854
r800_0856:
        jmp     bank2.l880A             // 0856 (bank 2 mapped)
r800_0859:
        bit     $1F                     // 0859
        bmi     r800_08AD               // 085B
        ldx     #$15                    // 085D
        lda     #$FF                    // 085F
r800_0861:
        sta     $033C,x                 // 0861
        dex                             // 0864
        bpl     r800_0861               // 0865
        jsr     bank2.zone_sectors      // 0867 (bank 2 mapped)
        ldy     #$08                    // 086A
        lda     $13                     // 086C
        sta     $41                     // 086E
r800_0870:
        cpy     $13                     // 0870
        bcc     r800_087E               // 0872
        tya                             // 0874
        tax                             // 0875
        ldy     #$FF                    // 0876
r800_0878:
        iny                             // 0878
        dex                             // 0879
        cpx     $13                     // 087A
        bcs     r800_0878               // 087C
r800_087E:
        lda     $033C,y                 // 087E
        bmi     r800_088C               // 0881
        iny                             // 0883
        cpy     $13                     // 0884
        bcc     r800_087E               // 0886
        ldy     #$00                    // 0888
        bcs     r800_087E               // 088A
r800_088C:
        tya                             // 088C
        sta     $033C,y                 // 088D
        pha                             // 0890
        pha                             // 0891
        clc                             // 0892
        adc     $0E                     // 0893
        sta     $AD                     // 0895
        ldx     #$00                    // 0897
        jsr     $0115                   // 0899
        pla                             // 089C
        jsr     bank2.tx_byte           // 089D (bank 2 mapped)
        jsr     bank2.tx_page           // 08A0 (bank 2 mapped)
        pla                             // 08A3
        clc                             // 08A4
        adc     #$07                    // 08A5
        tay                             // 08A7
        dec     $41                     // 08A8
        bne     r800_0870               // 08AA
        rts                             // 08AC
r800_08AD:
        lda     #$28                    // 08AD
        sta     $40                     // 08AF
        lda     $0E                     // 08B1
        sta     $AD                     // 08B3
        ldx     #$00                    // 08B5
r800_08B7:
        jsr     $0115                   // 08B7
        jsr     bank2.tx_page           // 08BA (bank 2 mapped)
        inc     $AD                     // 08BD
        dec     $40                     // 08BF
        bne     r800_08B7               // 08C1
        rts                             // 08C3
// $08C4: entered from bank 3 through bank_call+2 (.word $08C4), bank 2 mapped
r800_08C4:
        lda     #$00                    // 08C4
        sta     $FE                     // 08C6
        ror                             // 08C8
        sta     $93                     // 08C9
        jsr     bank2.dsk_enter         // 08CB
        txs                             // 08CE
        jsr     bank2.upload_track_loader// 08CF
        lda     #$FF                    // 08D2
        sta     $1C                     // 08D4
        ldy     #$3F                    // 08D6
r800_08D8:
        lda     r800_0920,y             // 08D8
        sta     $013F,y                 // 08DB
        dey                             // 08DE
        bpl     r800_08D8               // 08DF
        lda     $93                     // 08E1
        beq     r800_08EA               // 08E3
        lda     #$24                    // 08E5
        sta     $0144                   // 08E7
r800_08EA:
        lda     $51                     // 08EA
        sta     $50                     // 08EC
        lda     #$0B                    // 08EE
r800_08F0:
        sta     $0E                     // 08F0
        ldx     $50                     // 08F2
        inc     $50                     // 08F4
        lda     $0352,x                 // 08F6
        bmi     r800_091D               // 08F9
        sta     $21                     // 08FB
        lda     #$03                    // 08FD
        sta     $F3                     // 08FF
r800_0901:
        lda     $21                     // 0901
        ldx     #$00                    // 0903
        stx     $FD                     // 0905
        jsr     bank2.read_track        // 0907
        lda     $FD                     // 090A
        beq     r800_0914               // 090C
        dec     $F3                     // 090E
        bne     r800_0901               // 0910
        inc     $FE                     // 0912
r800_0914:
        lda     $0E                     // 0914
        clc                             // 0916
        adc     $13                     // 0917
        cmp     #$EB                    // 0919
        bcc     r800_08F0               // 091B
r800_091D:
        jmp     bank2.l8800             // 091D
r800_0920:
        inc     $01                     // 0920
r800_0922:
        lda     $0200,y                 // 0922
        sta     ($0F),y                 // 0925
        eor     ($0F),y                 // 0927
        beq     r800_092F               // 0929
        lda     #$40                    // 092B
        sta     $FD                     // 092D
r800_092F:
        iny                             // 092F
        bne     r800_0922               // 0930
        dec     $01                     // 0932
        ldx     $0C                     // 0934
        lda     $0115,x                 // 0936
        bpl     r800_0943               // 0939
        bit     $1F                     // 093B
        bpl     r800_0941               // 093D
        lda     $90                     // 093F
r800_0941:
        sta     $FD                     // 0941
r800_0943:
        rts                             // 0943
        }
// From here on the code runs in place in ROM (bank 3); it is copied to $0944-$09C6 too, unused there.
s9B85:
        jsr     bank_call+2             // 9B85
        .word   bank2.detect_drive      // 9B88
        beq     l9BC6                   // 9B8A
        bmi     l9B9A                   // 9B8C
        lda     #$24                    // 9B8E
        sta     $F8                     // 9B90
        ldx     #$0E                    // 9B92
        lda     #$12                    // 9B94
        ldy     #$00                    // 9B96
        beq     l9BB7                   // 9B98
l9B9A:
        lda     #$51                    // 9B9A
        sta     $F8                     // 9B9C
        lda     #$28                    // 9B9E
        sta     $13                     // 9BA0
        ldx     #$0E                    // 9BA2
        lda     #$28                    // 9BA4
        ldy     #$01                    // 9BA6
        jsr     l9BB7                   // 9BA8
        ldy     #$00                    // 9BAB
        lda     ($FD),y                 // 9BAD
        pha                             // 9BAF
        iny                             // 9BB0
        lda     ($FD),y                 // 9BB1
        tay                             // 9BB3
        pla                             // 9BB4
        ldx     #$0F                    // 9BB5
l9BB7:
        jsr     bank_call+1             // 9BB7
        .word   bank1.jt_block_read     // 9BBA
        jsr     l8791                   // 9BBC
        jsr     bank_call+2             // 9BBF
        .word   bank2.jt_status         // 9BC2
        bcc     l9BC9                   // 9BC4
l9BC6:
        jmp     l991A                   // 9BC6
l9BC9:
        rts                             // 9BC9
        sty     $24                     // 9BCA
        bit     $1F                     // 9BCC
        bmi     l9BDF                   // 9BCE
        jsr     bank_call+2             // 9BD0
        .word   bank2.zone_sectors      // 9BD3
        lda     $10                     // 9BD5
        asl                             // 9BD7
        asl                             // 9BD8
        tay                             // 9BD9
        lda     $0E00,y                 // 9BDA
        bcc     l9BF2                   // 9BDD
l9BDF:
        lda     #$0E                    // 9BDF
        cpx     #$29                    // 9BE1
        adc     #$00                    // 9BE3
        sta     $FE                     // 9BE5
        lda     #$0A                    // 9BE7
        clc                             // 9BE9
l9BEA:
        adc     #$06                    // 9BEA
        dex                             // 9BEC
        bpl     l9BEA                   // 9BED
        tay                             // 9BEF
        lda     ($FD),y                 // 9BF0
l9BF2:
        ldy     $24                     // 9BF2
        cmp     $13                     // 9BF4
        rts                             // 9BF6
// copy the code below to $0351 and run it there with bank 2 mapped
e9BF7:
        ldx     #$AE                    // 9BF7
l9BF9:
        lda     rom_9C08-1,x            // 9BF9
        sta     $0350,x                 // 9BFC
        dex                             // 9BFF
        bne     l9BF9                   // 9C00
        jsr     bank_call+2             // 9C02
        .word   $0351                   // 9C05 RAM $0351 with bank 2 mapped
        rts                             // 9C07
// ---- code copied to $0351 before use (174 bytes) ----
rom_9C08:
        .pseudopc $0351 {
        jsr     bank2.dsk_enter         // 0351 (bank 2 mapped)
        txs                             // 0354
        ldy     #$19                    // 0355
        jsr     bank2.upload_1541       // 0357 (bank 2 mapped)
        jsr     bank2.save_ram_setup    // 035A (bank 2 mapped)
        sty     $FB                     // 035D
r351b_035F:
        ldy     #$12                    // 035F
        ldx     $FB                     // 0361
        lda     $03D2,x                 // 0363
        sta     $0201                   // 0366
        bpl     r351b_036D              // 0369
        ldy     #$00                    // 036B
r351b_036D:
        sty     $0200                   // 036D
        txa                             // 0370
        asl                             // 0371
        tax                             // 0372
        lda     $03DF,x                 // 0373
        sta     $FD                     // 0376
        lda     $03E0,x                 // 0378
        sta     $FE                     // 037B
        ldy     #$00                    // 037D
r351b_037F:
        lda     ($FD),y                 // 037F
        sta     $0202,y                 // 0381
        iny                             // 0384
        cpy     #$FE                    // 0385
        bne     r351b_037F              // 0387
        ldx     $FB                     // 0389
        inc     $FB                     // 038B
        lda     $03D6,x                 // 038D
        jsr     bank2.tx_byte           // 0390 (bank 2 mapped)
        jsr     bank2.tx_page           // 0393 (bank 2 mapped)
        ldy     $0200                   // 0396
        bne     r351b_035F              // 0399
r351b_039B:
        lda     bank2.d_drv_loader_boot-1,y// 039B (bank 2 mapped)
        cpy     #$7F                    // 039E
        bcc     r351b_03A5              // 03A0
        lda     bank2.d_drv_pages,y     // 03A2 (bank 2 mapped)
r351b_03A5:
        sta     $0200,y                 // 03A5
        iny                             // 03A8
        bne     r351b_039B              // 03A9
r351b_03AB:
        ldx     $FB                     // 03AB
        txa                             // 03AD
        asl                             // 03AE
        tax                             // 03AF
        lda     $03DF,x                 // 03B0
        sta     $22                     // 03B3
        lda     $03E0,x                 // 03B5
        sta     $23                     // 03B8
        ldx     $FB                     // 03BA
        inc     $FB                     // 03BC
        lda     $03D6,x                 // 03BE
        beq     r351b_03CC              // 03C1
        jsr     bank2.tx_byte           // 03C3 (bank 2 mapped)
        jsr     bank2.tx_page           // 03C6 (bank 2 mapped)
        jmp     r351b_03AB              // 03C9
r351b_03CC:
        jsr     bank2.tx_byte           // 03CC (bank 2 mapped)
        jmp     bank2.dsk_leave         // 03CF (bank 2 mapped)
        .byte   $0C                     // 03D2
        .byte   $0F                     // 03D3
        .byte   $12                     // 03D4
        .byte   $FF                     // 03D5
        .byte   $09                     // 03D6
        .byte   $0C                     // 03D7
        .byte   $0F                     // 03D8
        .byte   $12                     // 03D9
        .byte   $0E                     // 03DA
        .byte   $11                     // 03DB
        .byte   $03                     // 03DC
        .byte   $06                     // 03DD
        .byte   $00                     // 03DE
// sources of the LOADER file sectors (bank 2 mapped), see bank 2 loader_prg
        .word   bank2.d_loader_prg      // 03DF
        .word   bank2.d_loader_prg+$FE  // 03E1
        .word   bank2.std_load          // 03E3
        .word   bank2.warp_rx_sector    // 03E5
        .word   bank2.d_warp_loader     // 03E7
        .word   bank2.d_warp_loader+$100 // 03E9
        .word   bank2.d_warp_loader+$200 // 03EB
        .word   $0200                   // 03ED
        .byte   $00                     // 03EF
        .byte   $00                     // 03F0
        .byte   $00                     // 03F1
        .byte   $00                     // 03F2
        .byte   $00                     // 03F3
        .byte   $00                     // 03F4
        .byte   $00                     // 03F5
        .byte   $00                     // 03F6
        .byte   $00                     // 03F7
        .byte   $00                     // 03F8
        .byte   $00                     // 03F9
        .byte   $00                     // 03FA
        .byte   $00                     // 03FB
        .byte   $00                     // 03FC
        .byte   $00                     // 03FD
        .byte   $00                     // 03FE
        }
