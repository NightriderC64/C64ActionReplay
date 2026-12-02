.filenamespace bank2
//----------------------------------------------------------------------------
// Error channel and DEVICE NOT PRESENT
//----------------------------------------------------------------------------
// ROM $829C-$82FF


// TALK device, SA $6F, read one byte
talk_cmd_byte:
        lda     #$6F                    // 829C
talk_sa_byte:
        pha                             // 829E
        lda     $BA                     // 829F
        jsr     TALK                    // 82A1
        pla                             // 82A4
        jsr     TKSA                    // 82A5
        jmp     ACPTR                   // 82A8

// read and print the error channel; A = error number, C = error >= 2
print_status:
        jsr     listen_cmd              // 82AB
        bcs     err_dev_not_present     // 82AE
        jsr     talk_cmd_byte           // 82B0
        jsr     CHROUT                  // 82B3
        asl                             // 82B6
        asl                             // 82B7
        asl                             // 82B8
        asl                             // 82B9
        ldx     $AB                     // 82BA
        sta     $AB                     // 82BC
        jsr     ACPTR                   // 82BE
        pha                             // 82C1
        jsr     CHROUT                  // 82C2
l82C5:
        jsr     ACPTR                   // 82C5
        jsr     CHROUT                  // 82C8
        cmp     #$0D                    // 82CB
        bne     l82C5                   // 82CD
        jsr     UNTLK                   // 82CF
        pla                             // 82D2
        and     #$0F                    // 82D3
        ora     $AB                     // 82D5
        stx     $AB                     // 82D7
        cmp     #$02                    // 82D9
        rts                             // 82DB
err_dev_not_present:
        lda     #<d_txt_devnp           // 82DC
        ldy     #>d_txt_devnp           // 82DE
        jsr     b_strout                // 82E0
        jmp     k_err_devnp             // 82E3
d_txt_devnp:
        .text   "DEVICE NOT PRESENT"    // 82E6
        .byte   $0D,$00,$00,$00,$00,$00,$00,$00// 82F8
