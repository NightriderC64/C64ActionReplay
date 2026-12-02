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
        .word   $9009                   // 9990 -> bank 2: zone_sectors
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
        lda     $9B41,x                 // 99DD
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
        .word   $08C4                   // 9A27 RAM $08C4 with bank 2 mapped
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
        jsr     $8698                   // 0800 bank 2: dsk_enter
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
        jsr     $88FF                   // 081E bank 2: upload
        lda     #$FF                    // 0821
        bcs     r800_0856               // 0823
        jsr     $8E0A                   // 0825 bank 2
        ldx     $50                     // 0828
        bit     $1F                     // 082A
        bmi     r800_0836               // 082C
        ldy     $0351,x                 // 082E
        iny                             // 0831
        tya                             // 0832
        jsr     $8239                   // 0833 bank 2: tx_byte
r800_0836:
        ldx     $50                     // 0836
        lda     $0352,x                 // 0838
        sta     $10                     // 083B
        pha                             // 083D
        jsr     $8239                   // 083E bank 2: tx_byte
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
        jmp     $880A                   // 0856 bank 2
r800_0859:
        bit     $1F                     // 0859
        bmi     r800_08AD               // 085B
        ldx     #$15                    // 085D
        lda     #$FF                    // 085F
r800_0861:
        sta     $033C,x                 // 0861
        dex                             // 0864
        bpl     r800_0861               // 0865
        jsr     $9009                   // 0867 bank 2: zone_sectors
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
        jsr     $8239                   // 089D bank 2: tx_byte
        jsr     $8242                   // 08A0 bank 2: tx_page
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
        jsr     $8242                   // 08BA bank 2: tx_page
        inc     $AD                     // 08BD
        dec     $40                     // 08BF
        bne     r800_08B7               // 08C1
        rts                             // 08C3
        .byte   $A9                     // 08C4
        .byte   $00                     // 08C5
        .byte   $85                     // 08C6
        .byte   $FE                     // 08C7
        .byte   $6A                     // 08C8
        .byte   $85                     // 08C9
        .byte   $93                     // 08CA
        .byte   $20                     // 08CB
        .byte   $98                     // 08CC
        .byte   $86                     // 08CD
        .byte   $9A                     // 08CE
        .byte   $20                     // 08CF
        .byte   $E3                     // 08D0
        .byte   $88                     // 08D1
        .byte   $A9                     // 08D2
        .byte   $FF                     // 08D3
        .byte   $85                     // 08D4
        .byte   $1C                     // 08D5
        .byte   $A0                     // 08D6
        .byte   $3F                     // 08D7
        .byte   $B9                     // 08D8
        .byte   $20                     // 08D9
        .byte   $09                     // 08DA
        .byte   $99                     // 08DB
        .byte   $3F                     // 08DC
        .byte   $01                     // 08DD
        .byte   $88                     // 08DE
        .byte   $10                     // 08DF
        .byte   $F7                     // 08E0
        .byte   $A5                     // 08E1
        .byte   $93                     // 08E2
        .byte   $F0                     // 08E3
        .byte   $05                     // 08E4
        .byte   $A9                     // 08E5
        .byte   $24                     // 08E6
        .byte   $8D                     // 08E7
        .byte   $44                     // 08E8
        .byte   $01                     // 08E9
        .byte   $A5                     // 08EA
        .byte   $51                     // 08EB
        .byte   $85                     // 08EC
        .byte   $50                     // 08ED
        .byte   $A9                     // 08EE
        .byte   $0B                     // 08EF
        .byte   $85                     // 08F0
        .byte   $0E                     // 08F1
        .byte   $A6                     // 08F2
        .byte   $50                     // 08F3
        .byte   $E6                     // 08F4
        .byte   $50                     // 08F5
        .byte   $BD                     // 08F6
        .byte   $52                     // 08F7
        .byte   $03                     // 08F8
        .byte   $30                     // 08F9
        .byte   $22                     // 08FA
        .byte   $85                     // 08FB
        .byte   $21                     // 08FC
        .byte   $A9                     // 08FD
        .byte   $03                     // 08FE
        .byte   $85                     // 08FF
        .byte   $F3                     // 0900
        .byte   $A5                     // 0901
        .byte   $21                     // 0902
        .byte   $A2                     // 0903
        .byte   $00                     // 0904
        .byte   $86                     // 0905
        .byte   $FD                     // 0906
        .byte   $20                     // 0907
        .byte   $C9                     // 0908
        .byte   $84                     // 0909
        .byte   $A5                     // 090A
        .byte   $FD                     // 090B
        .byte   $F0                     // 090C
        .byte   $06                     // 090D
        .byte   $C6                     // 090E
        .byte   $F3                     // 090F
        .byte   $D0                     // 0910
        .byte   $EF                     // 0911
        .byte   $E6                     // 0912
        .byte   $FE                     // 0913
        .byte   $A5                     // 0914
        .byte   $0E                     // 0915
        .byte   $18                     // 0916
        .byte   $65                     // 0917
        .byte   $13                     // 0918
        .byte   $C9                     // 0919
        .byte   $EB                     // 091A
        .byte   $90                     // 091B
        .byte   $D3                     // 091C
        .byte   $4C                     // 091D
        .byte   $00                     // 091E
        .byte   $88                     // 091F
        .byte   $E6                     // 0920
        .byte   $01                     // 0921
        .byte   $B9                     // 0922
        .byte   $00                     // 0923
        .byte   $02                     // 0924
        .byte   $91                     // 0925
        .byte   $0F                     // 0926
        .byte   $51                     // 0927
        .byte   $0F                     // 0928
        .byte   $F0                     // 0929
        .byte   $04                     // 092A
        .byte   $A9                     // 092B
        .byte   $40                     // 092C
        .byte   $85                     // 092D
        .byte   $FD                     // 092E
        .byte   $C8                     // 092F
        .byte   $D0                     // 0930
        .byte   $F0                     // 0931
        .byte   $C6                     // 0932
        .byte   $01                     // 0933
        .byte   $A6                     // 0934
        .byte   $0C                     // 0935
        .byte   $BD                     // 0936
        .byte   $15                     // 0937
        .byte   $01                     // 0938
        .byte   $10                     // 0939
        .byte   $08                     // 093A
        .byte   $24                     // 093B
        .byte   $1F                     // 093C
        .byte   $10                     // 093D
        .byte   $02                     // 093E
        .byte   $A5                     // 093F
        .byte   $90                     // 0940
        .byte   $85                     // 0941
        .byte   $FD                     // 0942
        .byte   $60                     // 0943
.label s9B85 = rom_9A41 + 324// also called in place from ROM
        .byte   $20                     // 0944
        .byte   $58                     // 0945
        .byte   $88                     // 0946
        .byte   $D1                     // 0947
        .byte   $89                     // 0948
        .byte   $F0                     // 0949
        .byte   $3A                     // 094A
        .byte   $30                     // 094B
        .byte   $0C                     // 094C
        .byte   $A9                     // 094D
        .byte   $24                     // 094E
        .byte   $85                     // 094F
        .byte   $F8                     // 0950
        .byte   $A2                     // 0951
        .byte   $0E                     // 0952
        .byte   $A9                     // 0953
        .byte   $12                     // 0954
        .byte   $A0                     // 0955
        .byte   $00                     // 0956
        .byte   $F0                     // 0957
        .byte   $1D                     // 0958
.label l9B9A = rom_9A41 + 345// also called in place from ROM
        .byte   $A9                     // 0959
        .byte   $51                     // 095A
        .byte   $85                     // 095B
        .byte   $F8                     // 095C
        .byte   $A9                     // 095D
        .byte   $28                     // 095E
        .byte   $85                     // 095F
        .byte   $13                     // 0960
        .byte   $A2                     // 0961
        .byte   $0E                     // 0962
        .byte   $A9                     // 0963
        .byte   $28                     // 0964
        .byte   $A0                     // 0965
        .byte   $01                     // 0966
        .byte   $20                     // 0967
        .byte   $B7                     // 0968
        .byte   $9B                     // 0969
        .byte   $A0                     // 096A
        .byte   $00                     // 096B
        .byte   $B1                     // 096C
        .byte   $FD                     // 096D
        .byte   $48                     // 096E
        .byte   $C8                     // 096F
        .byte   $B1                     // 0970
        .byte   $FD                     // 0971
        .byte   $A8                     // 0972
        .byte   $68                     // 0973
        .byte   $A2                     // 0974
        .byte   $0F                     // 0975
.label l9BB7 = rom_9A41 + 374// also called in place from ROM
        .byte   $20                     // 0976
        .byte   $57                     // 0977
        .byte   $88                     // 0978
        .byte   $27                     // 0979
        .byte   $80                     // 097A
        .byte   $20                     // 097B
        .byte   $91                     // 097C
        .byte   $87                     // 097D
        .byte   $20                     // 097E
        .byte   $58                     // 097F
        .byte   $88                     // 0980
        .byte   $1B                     // 0981
        .byte   $81                     // 0982
        .byte   $90                     // 0983
        .byte   $03                     // 0984
.label l9BC6 = rom_9A41 + 389// also called in place from ROM
        .byte   $4C                     // 0985
        .byte   $1A                     // 0986
        .byte   $99                     // 0987
.label l9BC9 = rom_9A41 + 392// also called in place from ROM
        .byte   $60                     // 0988
        .byte   $84                     // 0989
        .byte   $24                     // 098A
        .byte   $24                     // 098B
        .byte   $1F                     // 098C
        .byte   $30                     // 098D
        .byte   $0F                     // 098E
        .byte   $20                     // 098F
        .byte   $58                     // 0990
        .byte   $88                     // 0991
        .byte   $09                     // 0992
        .byte   $90                     // 0993
        .byte   $A5                     // 0994
        .byte   $10                     // 0995
        .byte   $0A                     // 0996
        .byte   $0A                     // 0997
        .byte   $A8                     // 0998
        .byte   $B9                     // 0999
        .byte   $00                     // 099A
        .byte   $0E                     // 099B
        .byte   $90                     // 099C
        .byte   $13                     // 099D
        .byte   $A9                     // 099E
        .byte   $0E                     // 099F
        .byte   $E0                     // 09A0
        .byte   $29                     // 09A1
        .byte   $69                     // 09A2
        .byte   $00                     // 09A3
        .byte   $85                     // 09A4
        .byte   $FE                     // 09A5
        .byte   $A9                     // 09A6
        .byte   $0A                     // 09A7
        .byte   $18                     // 09A8
        .byte   $69                     // 09A9
        .byte   $06                     // 09AA
        .byte   $CA                     // 09AB
        .byte   $10                     // 09AC
        .byte   $FB                     // 09AD
        .byte   $A8                     // 09AE
        .byte   $B1                     // 09AF
        .byte   $FD                     // 09B0
        .byte   $A4                     // 09B1
        .byte   $24                     // 09B2
        .byte   $C5                     // 09B3
        .byte   $13                     // 09B4
        .byte   $60                     // 09B5
.label e9BF7 = rom_9A41 + 438// also called in place from ROM
        .byte   $A2                     // 09B6
        .byte   $AE                     // 09B7
.label l9BF9 = rom_9A41 + 440// also called in place from ROM
        .byte   $BD                     // 09B8
        .byte   $07                     // 09B9
        .byte   $9C                     // 09BA
        .byte   $9D                     // 09BB
        .byte   $50                     // 09BC
        .byte   $03                     // 09BD
        .byte   $CA                     // 09BE
        .byte   $D0                     // 09BF
        .byte   $F7                     // 09C0
        .byte   $20                     // 09C1
        .byte   $58                     // 09C2
        .byte   $88                     // 09C3
        .byte   $51                     // 09C4
        .byte   $03                     // 09C5
        .byte   $60                     // 09C6
        }
// ---- code copied to $0351 before use (174 bytes) ----
rom_9C08:
        .pseudopc $0351 {
        jsr     $8698                   // 0351 bank 2: dsk_enter
        txs                             // 0354
        ldy     #$19                    // 0355
        jsr     $88FD                   // 0357 bank 2: upload_1541
        jsr     $8E0A                   // 035A bank 2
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
        jsr     $8239                   // 0390 bank 2: tx_byte
        jsr     $8242                   // 0393 bank 2: tx_page
        ldy     $0200                   // 0396
        bne     r351b_035F              // 0399
r351b_039B:
        lda     $9351,y                 // 039B bank 2
        cpy     #$7F                    // 039E
        bcc     r351b_03A5              // 03A0
        lda     $93C2,y                 // 03A2 bank 2: d_drv_pages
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
        jsr     $8239                   // 03C3 bank 2: tx_byte
        jsr     $8242                   // 03C6 bank 2: tx_page
        jmp     r351b_03AB              // 03C9
r351b_03CC:
        jsr     $8239                   // 03CC bank 2: tx_byte
        jmp     $8728                   // 03CF bank 2: dsk_leave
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
        .byte   $5D                     // 03DF
        .byte   $9D                     // 03E0
        .byte   $5B                     // 03E1
        .byte   $9E                     // 03E2
        .byte   $24                     // 03E3
        .byte   $81                     // 03E4
        .byte   $00                     // 03E5
        .byte   $83                     // 03E6
        .byte   $B5                     // 03E7
        .byte   $96                     // 03E8
        .byte   $B5                     // 03E9
        .byte   $97                     // 03EA
        .byte   $B5                     // 03EB
        .byte   $98                     // 03EC
        .byte   $00                     // 03ED
        .byte   $02                     // 03EE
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
