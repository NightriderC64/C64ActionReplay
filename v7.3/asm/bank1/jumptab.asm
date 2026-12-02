.filenamespace bank1
//----------------------------------------------------------------------------
// Bank 1 jump table
//----------------------------------------------------------------------------
// Entry points called from the other banks.
// ROM $8009-$802D

jt_cold:
        jmp     cold_start              // 8009
jt_nmi:
        jmp     nmi_handler             // 800C
jt_ready:
        jmp     ready_loop              // 800F
jt_reset:
        jmp     k_reset                 // 8012
jt_dir_print:
        jmp     dir_print               // 8015
jt_input_line:
        jmp     input_line              // 8018
jt_set_vectors:
        jmp     set_vectors             // 801B
jt_monitor:
        jmp     mon_entry               // 801E
jt_tape_save:
        jmp     tape_save               // 8021
jt_tape_load:
        jmp     tape_load               // 8024
jt_block_read:
        jmp     block_read              // 8027
jt_block_write:
        jmp     block_write             // 802A
e802D:
        brk                             // 802D
