.filenamespace bank1
//----------------------------------------------------------------------------
// BASIC command keywords and handler table
//----------------------------------------------------------------------------
// ROM $85C4-$8640


// keywords, last character with bit 7 set
basic_keywords:
        .byte   $AF,$A4,$A5,$DE,$DC,$C0,$A6,$4F// 85C4
        .byte   $4C,$C4                 // 85CC
        .text   "DELET"                 // 85CE
        .byte   $C5                     // 85D3
        .text   "LINESAV"               // 85D4
        .byte   $C5                     // 85DB
        .text   "MERG"                  // 85DC
        .byte   $C5,$41,$55,$54,$CF     // 85E0
        .text   "MONITO"                // 85E5
        .byte   $D2                     // 85EB
        .text   "APPEN"                 // 85EC
        .byte   $C4,$43,$4F,$50,$D9,$42,$4F,$4F// 85F1
        .byte   $D4,$5A,$41,$D0         // 85F9
        .text   "BACKU"                 // 85FD
        .byte   $D0                     // 8602
        .text   "PLIST"                 // 8603
        .byte   $A2                     // 8608
        .text   "SLIST"                 // 8609
        .byte   $A2,$4F,$CE,$4F,$46,$C6,$00// 860E

// RTS dispatch table (address - 1)
basic_handlers:
        .word   cmd_load-1              // 8615
        .word   cmd_dir-1               // 8617
        .word   cmd_load_abs-1          // 8619
        .word   cmd_load_run-1          // 861B
        .word   cmd_save-1              // 861D
        .word   cmd_dos-1               // 861F
        .word   cmd_verify-1            // 8621
        .word   cmd_old-1               // 8623
        .word   cmd_delete-1            // 8625
        .word   cmd_linesave-1          // 8627
        .word   cmd_merge-1             // 8629
        .word   cmd_auto-1              // 862B
        .word   cmd_monitor-1           // 862D
        .word   cmd_append-1            // 862F
        .word   cmd_copy-1              // 8631
        .word   cmd_boot-1              // 8633
        .word   cmd_zap-1               // 8635
        .word   cmd_backup-1            // 8637
        .word   cmd_plist-1             // 8639
        .word   cmd_slist-1             // 863B
        .word   cmd_on-1                // 863D
        .word   cmd_off-1               // 863F
