.filenamespace bank2
//----------------------------------------------------------------------------
// Fast LOAD main routine
//----------------------------------------------------------------------------
// Directory search, then track loader, warp loader or chain loader.
// ROM $8787-$8859


// LOAD: name checks, drive detection, directory search, load
load_main:
        jsr     dsk_enter               // 8787
        txs                             // 878A
        lda     $B7                     // 878B
        beq     l8806                   // 878D
        ldy     #$00                    // 878F
        jsr     io2_name_byte+$4000     // 8791
        cmp     #$24                    // 8794
        beq     l8806                   // 8796
        jsr     detect_drive            // 8798
        beq     l8806                   // 879B
        bpl     load_slow               // 879D
l879F:
        jsr     open_get_loadaddr       // 879F
        bcs     l87E1                   // 87A2
        jsr     set_load_addr_xy        // 87A4
        bcc     l880C                   // 87A7
        ldx     #$07                    // 87A9
        ldy     #$FF                    // 87AB
        bit     $1F                     // 87AD
        bmi     l87B5                   // 87AF
        ldx     #$00                    // 87B1
        ldy     #$1E                    // 87B3
l87B5:
        jsr     upload                  // 87B5
        jsr     std_load                // 87B8
        jmp     dsk_leave               // 87BB
load_slow:
        ldx     #>cram_io2              // 87BE
        ldy     #$08                    // 87C0
        jsr     io2_bank_saving         // 87C2
        bne     l879F                   // 87C5
        lda     #$80                    // 87C7
        sta     $0E                     // 87C9
        jsr     prep_name               // 87CB
        jsr     io2_msg_searching+$4000 // 87CE
        jsr     upload_track_loader     // 87D1
        jsr     read_dir_track          // 87D4
        jsr     dirmatch_install        // 87D7
        bcc     l87E5                   // 87DA
        lda     #$62                    // 87DC
        jsr     tx_byte                 // 87DE
l87E1:
        lda     #$84                    // 87E1
        bne     l880A                   // 87E3
l87E5:
        cmp     #$0A                    // 87E5
        beq     load_warp               // 87E7
        lda     #$04                    // 87E9
        sta     $0D                     // 87EB
        jsr     seccopy_install         // 87ED
        lda     #$00                    // 87F0
        sta     $1C                     // 87F2
        jsr     read_track              // 87F4
        bmi     l8803                   // 87F7
        lda     $90                     // 87F9
        bmi     l880C                   // 87FB
        jsr     load_chain              // 87FD
l8800:
        lda     #$40                    // 8800
.label l8803 = * + 1
        bit     $03A9                   // 8802
.label l8806 = * + 1
        bit     $FFA9                   // 8805
        ora     $90                     // 8808
l880A:
        sta     $90                     // 880A
l880C:
        jmp     dsk_leave               // 880C

// warp file (type $0A): upload the warp loader with command $F0
load_warp:
        lda     $34                     // 880F
        ldx     $33                     // 8811
        jsr     s856B                   // 8813
        ldy     #$1B                    // 8816
        lda     $93                     // 8818
        cmp     #$01                    // 881A
l881C:
        lda     d_warp_store_load,y     // 881C
        bcc     l8824                   // 881F
        lda     d_warp_store_verify,y   // 8821
l8824:
        sta     $0200,y                 // 8824
        dey                             // 8827
        bpl     l881C                   // 8828
        lda     #$F0                    // 882A
        ldx     $22                     // 882C
        jsr     send_cmd                // 882E
        lda     $3C                     // 8831
        jsr     tx_byte                 // 8833
        lda     $3D                     // 8836
        jsr     tx_byte                 // 8838
        lda     #<d_warp_loader         // 883B
        ldy     #>d_warp_loader         // 883D
        ldx     #$03                    // 883F
        jsr     tx_pages                // 8841
        jsr     warp_rx_sector          // 8844
        jmp     dsk_leave               // 8847

// copy dirmatch_code to $013F and run it
dirmatch_install:
        ldx     #$7F                    // 884A
l884C:
        lda     dirmatch_code,x         // 884C
        sta     $013F,x                 // 884F
        dex                             // 8852
        bpl     l884C                   // 8853
        lda     #$01                    // 8855
        jmp     $013F                   // 8857
