.filenamespace bank2
//----------------------------------------------------------------------------
// Bank 2 jump table
//----------------------------------------------------------------------------
// Entry points called from the other banks.
// ROM $80EE-$8123

        .fill   18, $00                 // 80EE
jt_load:
        jmp     load_entry2             // 8100
jt_save:
        jmp     save_entry              // 8103
jt_verify:
        jmp     load_verify_entry       // 8106
jt_save2:
        jmp     save_entry2             // 8109
jt_devnp:
        jmp     err_dev_not_present     // 810C
jt_wedge:
        jmp     at_wedge                // 810F
jt_print_end:
        jmp     print_end_addr          // 8112
jt_save_loader:
        jmp     save_loader             // 8115
jt_dir:
        jsr     dir_list                // 8118
jt_status:
        jmp     print_status            // 811B

// JMP $C000 (RAM)
jt_c000:
        jmp     $C000                   // 811E
jt_blockcount:
        jmp     calc_blocks             // 8121
