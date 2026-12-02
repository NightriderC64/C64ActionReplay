.filenamespace bank3
//----------------------------------------------------------------------------
// Bank 3 jump table
//----------------------------------------------------------------------------
// Entry points called from the other banks.
// ROM $8009-$803B

jt_exit_fastload:
        jmp     exit_fastload           // 8009
jt_nmi:
        jmp     nmi_handler             // 800C

// redraw the current menu
jt_menu:
        jmp     menu_restart            // 800F
jt_filecopy:
        jmp     filecopy                // 8012
jt_save_c1:
        jmp     save_c1                 // 8015
jt_save_std:
        jmp     std_save                // 8018
jt_prtdump:
        jmp     prtdump                 // 801B
jt_at_h:
        jmp     at_header               // 801E
jt_utilities:
        jmp     utilities_entry         // 8021
jt_backup:
        jmp     backup_entry            // 8024
jt_tape_load:
        jmp     tape_load               // 8027
jt_tape_save:
        jmp     tape_save_cont          // 802A
jt_save_turbo:
        jmp     call_save_turbo         // 802D
jt_ins_source:
        jmp     e93C2                   // 8030
jt_ins_output:
        jmp     e93C5                   // 8033
jt_diskcopy:
        jmp     e93BF                   // 8036

// into the whole disk copy RAM code
jt_dc_9BF7:
        jmp     e9BF7                   // 8039
