.filenamespace bank2
//----------------------------------------------------------------------------
// Directory listing (@$, LOAD"$" display)
//----------------------------------------------------------------------------
// ROM $9E24-$9E95


// "M-E" $0301 ":"
d_txt_me:
        .byte   $4D,$2D,$45,$01,$03,$3A // 9E24

// LOAD"$" display: print the directory without loading it
dir_list:
        lda     #$24                    // 9E2A
        sta     $22                     // 9E2C
        lda     #$01                    // 9E2E
        ldx     #$22                    // 9E30
        ldy     #$00                    // 9E32
        sty     $C6                     // 9E34
        jsr     SETNAM                  // 9E36
        ldy     #$60                    // 9E39
        ldx     $BA                     // 9E3B
        cpx     #$08                    // 9E3D
        bcs     l9E43                   // 9E3F
        ldx     #$08                    // 9E41
l9E43:
        jsr     SETLFS                  // 9E43
        jsr     k_openser               // 9E46
        lda     $BA                     // 9E49
        jsr     TALK                    // 9E4B
        lda     $B9                     // 9E4E
        jsr     TKSA                    // 9E50
        ldx     #$03                    // 9E53
l9E55:
        jsr     ACPTR                   // 9E55
        sta     $C3                     // 9E58
        jsr     ACPTR                   // 9E5A
        sta     $C4                     // 9E5D
        ldy     $90                     // 9E5F
        bne     l9E93                   // 9E61
        dex                             // 9E63
        bne     l9E55                   // 9E64
        ldx     $C3                     // 9E66
        tay                             // 9E68
        jsr     b_linprt                // 9E69
        lda     #$20                    // 9E6C
l9E6E:
        jsr     k_scrout                // 9E6E
        ldx     $90                     // 9E71
        bne     l9E93                   // 9E73
        jsr     ACPTR                   // 9E75
        bne     l9E6E                   // 9E78
        lda     #$0D                    // 9E7A
        jsr     k_scrout                // 9E7C
        jsr     GETIN                   // 9E7F
        beq     l9E8D                   // 9E82
        cmp     #$03                    // 9E84
        beq     l9E93                   // 9E86
l9E88:
        jsr     GETIN                   // 9E88
        beq     l9E88                   // 9E8B
l9E8D:
        ldx     #$02                    // 9E8D
        cmp     #$03                    // 9E8F
        bne     l9E55                   // 9E91
l9E93:
        jmp     k_closeser              // 9E93
