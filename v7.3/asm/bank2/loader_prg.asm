.filenamespace bank2
//----------------------------------------------------------------------------
// The LOADER program written by SAVE LOADER (runs at $0801)
//----------------------------------------------------------------------------
// BASIC line: CLR:SYS2108:OPEN2,8,2,"#0":OPEN1,8,15,"B-E 2 0 18 6":CLOSE2:SYS2111
// ROM $9D5D-$9E23

d_loader_prg:
        .byte   $01,$08,$3A,$08,$0A,$00,$9C,$3A// 9D5D
        .byte   $9E                     // 9D65
        .text   "2108:"                 // 9D66
        .byte   $9F                     // 9D6B
        .text   "2,8,2,"                // 9D6C
        .byte   $22,$23,$30,$22,$3A,$9F // 9D72
        .text   "1,8,15,"               // 9D78
        .byte   $22                     // 9D7F
        .text   "B-E 2 0 18 6 "         // 9D80
        .byte   $22,$3A,$A0,$32,$3A,$9E // 9D8D
        .text   "2111"                  // 9D93
        .byte   $00,$00,$00             // 9D97 end of the BASIC program

// The file is written in 254 byte sectors (bank 3 SAVE LOADER, table at $03DF there):
// d_loader_prg (2 sectors), std_load.. (1), warp_rx_sector.. (1), then the WARP loader pages.
// So it loads to $0801 + (address - d_loader_prg - 2) for the first two sectors, and std_load and
// warp_rx_sector arrive at $09FB and $0AF9; the code copies them back to their ROM addresses.
.function loader_ram(x) { .return x - d_loader_prg + $07FF }
        .errorif loader_ram(*) != $083C, "LOADER: SYS2108 must stay at $083C"
        .errorif d_boot_desc - d_loader_prg > 2 * $FE, "LOADER: dir_list must fit in the first two sectors"
        .errorif open_get_loadaddr > std_load + $FE, "LOADER: std_load..loader_init_ram must fit in one sector"
        .errorif d_warp_store_verify > warp_rx_sector + $FE, "LOADER: the warp receiver must fit in one sector"
        .pseudopc $083C {
ldr_sys2108:
        jmp     ldr_copy                // 9D9A SYS2108
ldr_sys2111:
        lda     #$16                    // 9D9D SYS2111 (after the B-E boot sector)
        ldx     #$00                    // 9D9F
        ldy     #$10                    // 9DA1
        jsr     SETNAM                  // 9DA3 name at $1000
        lda     #$0F                    // 9DA6
        sta     $B9                     // 9DA8
        jsr     k_openser               // 9DAA
        jsr     bus_init                // 9DAD RAM copy at the ROM address
        ldy     #$00                    // 9DB0
        sty     $1F                     // 9DB2
        iny                             // 9DB4
        sty     $AE                     // 9DB5
        lda     #$08                    // 9DB7
        sta     $AF                     // 9DB9
        pha                             // 9DBB
        lda     #$0C                    // 9DBC
        pha                             // 9DBE
        ldy     #$1F                    // 9DBF
ldr_0863:
        jsr     rx_byte                 // 9DC1
        sta.abs $0020,y                 // 9DC4
        dey                             // 9DC7
        bpl     ldr_0863                // 9DC8
        and     #$0F                    // 9DCA
        cmp     #$02                    // 9DCC
        beq     ldr_087A                // 9DCE
        lda     #$0B                    // 9DD0
        sta     VIC_CR1                 // 9DD2
        jmp     $0334                   // 9DD5 warp receiver copied there by loader_init_ram
ldr_087A:
        jmp     std_load                // 9DD8
ldr_copy:
        ldy     #$00                    // 9DDB
ldr_087F:
        lda     $09FB,y                 // 9DDD third sector of the file
        sta     std_load,y              // 9DE0
        lda     $0AF9,y                 // 9DE3 fourth sector
        sta     warp_rx_sector,y        // 9DE6
        lda     loader_ram(d_txt_me),y  // 9DE9 "M-E" command and name
        sta     $1000,y                 // 9DEC
        iny                             // 9DEF
        bne     ldr_087F                // 9DF0
        sty     $0205                   // 9DF2
        jsr     loader_init_ram         // 9DF5
        jsr     loader_ram(dir_list)    // 9DF8
ldr_089D:
        jsr     b_inline                // 9DFB
        lda     $0205                   // 9DFE
        cmp     #$22                    // 9E01
        bne     ldr_089D                // 9E03
        ldy     #$00                    // 9E05
        sty     $93                     // 9E07
        sty     $1F                     // 9E09
ldr_08AD:
        cpy     #$10                    // 9E0B
        beq     ldr_08C5                // 9E0D
        lda     $0206,y                 // 9E0F
        cmp     #$22                    // 9E12
        bne     ldr_08B9                // 9E14
        tax                             // 9E16
ldr_08B9:
        cpx     #$22                    // 9E17
        bne     ldr_08BF                // 9E19
        lda     #$A0                    // 9E1B
ldr_08BF:
        sta     $1006,y                 // 9E1D
        iny                             // 9E20
        bne     ldr_08AD                // 9E21
ldr_08C5:
        rts                             // 9E23
        }
