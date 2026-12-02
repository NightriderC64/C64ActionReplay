.filenamespace bank2
//----------------------------------------------------------------------------
// Drive code upload (M-W / M-E / 2-bit pages)
//----------------------------------------------------------------------------
// ROM $88C4-$89D0


// "M-E"
send_me:
        ldx     #$45                    // 88C4
.label send_mr = * + 1
        bit     $52A2                   // 88C6
.label send_mw = * + 1
        bit     $57A2                   // 88C9

// LISTEN cmd channel and send "M-" + X
send_m_cmd:
        jsr     listen_cmd              // 88CC
        bcs     l88C3                   // 88CF
        lda     #$4D                    // 88D1
        jsr     CIOUT                   // 88D3
        lda     #$2D                    // 88D6

// CIOUT A, CIOUT X
ciout_ax:
        jsr     CIOUT                   // 88D8
        txa                             // 88DB
        jmp     CIOUT                   // 88DC

// upload bootstrap X only (Y=$FF)
upload_boot_only:
        ldy     #$FF                    // 88DF
        bne     upload                  // 88E1

// upload bootstrap + track loader (1541) or 1581 code
upload_track_loader:
        bit     $1F                     // 88E3
        bmi     l88F5                   // 88E5
        ldy     #$00                    // 88E7
        jsr     upload_1541             // 88E9
        bcs     l88FA                   // 88EC
        lda     #$0B                    // 88EE
        sta     VIC_CR1                 // 88F0
        bcc     l88FA                   // 88F3
l88F5:
        ldx     #$23                    // 88F5
        jsr     upload_boot_only        // 88F7
l88FA:
        inc     $1C                     // 88FA
        rts                             // 88FC

// X=0: 1541 bootstrap, stage Y
upload_1541:
        ldx     #$00                    // 88FD

// X = bootstrap descriptor ($9E96+X), Y = stage descriptor ($9EC0+Y) or $FF
upload:
        sty     $23                     // 88FF
        txa                             // 8901
        bne     l891E                   // 8902
        bit     $1F                     // 8904
        bvc     l891E                   // 8906
        jsr     send_mw                 // 8908
        lda     #$01                    // 890B
        ldx     #$18                    // 890D
        jsr     ciout_ax                // 890F
        lda     #$01                    // 8912
        ldx     $1E                     // 8914
        jsr     ciout_ax                // 8916
        jsr     UNLSN                   // 8919
        ldx     #$00                    // 891C
l891E:
        ldy     #$00                    // 891E
l8920:
        lda     d_boot_desc,x           // 8920
        sta.abs $0024,y                 // 8923
        inx                             // 8926
        iny                             // 8927
        cpy     #$07                    // 8928
        bne     l8920                   // 892A
l892C:
        jsr     send_mw                 // 892C
        bcs     l88C3                   // 892F
        lda     $26                     // 8931
        ldx     $27                     // 8933
        jsr     ciout_ax                // 8935
        lda     #$22                    // 8938
        jsr     CIOUT                   // 893A
        ldy     #$00                    // 893D
l893F:
        lda     ($24),y                 // 893F
        jsr     CIOUT                   // 8941
        inc     $26                     // 8944
        bne     l894A                   // 8946
        inc     $27                     // 8948
l894A:
        iny                             // 894A
        cpy     #$22                    // 894B
        bne     l893F                   // 894D
        jsr     UNLSN                   // 894F
        tya                             // 8952
        clc                             // 8953
        adc     $24                     // 8954
        sta     $24                     // 8956
        bcc     l895C                   // 8958
        inc     $25                     // 895A
l895C:
        dec     $2A                     // 895C
        bne     l892C                   // 895E
        jsr     send_me                 // 8960
        lda     $28                     // 8963
        ldx     $29                     // 8965
        jsr     ciout_ax                // 8967
        ldx     $23                     // 896A
        bmi     l89B8                   // 896C
        ldy     #$00                    // 896E
l8970:
        lda     d_stage_desc,x          // 8970
        sta.abs $0026,y                 // 8973
        inx                             // 8976
        iny                             // 8977
        cpy     #$05                    // 8978
        bne     l8970                   // 897A
        lda     $28                     // 897C
        ldx     $29                     // 897E
        jsr     ciout_ax                // 8980
        lda     $2A                     // 8983
        jsr     CIOUT                   // 8985
        jsr     send_me_name            // 8988
        lda     #<d_drv_pages           // 898B
        ldy     #>d_drv_pages           // 898D
        ldx     #$01                    // 898F
        jsr     tx_pages                // 8991
        lda     $26                     // 8994
        ldy     $27                     // 8996
        ldx     $28                     // 8998
        beq     l89AB                   // 899A

// send X pages from A/Y
tx_pages:
        sta     $22                     // 899C
        sty     $23                     // 899E
        stx     $24                     // 89A0
l89A2:
        jsr     tx_page                 // 89A2
        inc     $23                     // 89A5
        dec     $24                     // 89A7
        bne     l89A2                   // 89A9
l89AB:
        clc                             // 89AB
        rts                             // 89AC

// rest of the M-E line: separator (',' 1541, $8D 1571), name, $A0
send_me_name:
        bit     $1F                     // 89AD
        lda     #$2C                    // 89AF
        bvc     l89B5                   // 89B1
        lda     #$8D                    // 89B3
l89B5:
        jsr     CIOUT                   // 89B5
l89B8:
        ldy     #$00                    // 89B8
l89BA:
        cpy     $B7                     // 89BA
        bcs     l89C6                   // 89BC
        lda     ($BB),y                 // 89BE
        jsr     CIOUT                   // 89C0
        iny                             // 89C3
        bne     l89BA                   // 89C4
l89C6:
        lda     #$A0                    // 89C6
        jsr     CIOUT                   // 89C8
        jsr     UNLSN                   // 89CB
        jmp     bus_init                // 89CE
