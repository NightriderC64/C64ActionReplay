.filenamespace bank2
//----------------------------------------------------------------------------
// Drive code upload descriptor tables
//----------------------------------------------------------------------------
// ROM $9E96-$9F7F


// 7 bytes: source, M-W address, M-E address, number of 34 byte blocks (X = 0, 7, $0E...)
d_boot_desc:
        .word   d_drv_boot, $0150, $0150 // 9E96 X=$00 1541/1571 bootstrap
        .byte   $02
        .word   d_drv_1581, $0500, $0500 // 9E9D X=$07 1581
        .byte   $09
        .word   d_drv_1581_load, $05C6, $0641 // 9EA4 X=$0E 1581
        .byte   $0C
        .word   d_drv_scratch, $0300, $0300 // 9EAB X=$15 @S
        .byte   $05
        .word   d_drv_1581_load, $05C6, $061E // 9EB2 X=$1C 1581
        .byte   $0C
        .word   d_drv_1581, $0500, $0546 // 9EB9 X=$23 1581
        .byte   $09

// 5 bytes: source, pages, exec address (Y = 0, 5, $0A...)
d_stage_desc:
        .word   d_drv_load              // 9EC0 Y=$00 LOAD
        .byte   $02
        .word   $0331
        .word   d_drv_save              // 9EC5 Y=$05 SAVE turbo
        .byte   $02
        .word   $044F
        .word   d_drv_fmt               // 9ECA Y=$0A @N
        .byte   $02
        .word   $0438
        .word   d_drv_wsave             // 9ECF Y=$0F WARP SAVE
        .byte   $02
        .word   $0400
        .word   d_drv_fmt               // 9ED4 Y=$14 WHOLE DISK COPY write
        .byte   $02
        .word   $0469
        .word   d_drv_wsave             // 9ED9 Y=$19
        .byte   $02
        .word   $055A
        .word   d_warp_loader           // 9EDE Y=$1E chain loader (1 page)
        .byte   $01
        .word   $0413
        .byte   $00,$00                 // 9EE3
        .fill   155, $00                // 9EE5
