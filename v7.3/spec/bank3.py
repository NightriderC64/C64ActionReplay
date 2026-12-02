# Annotation spec for bank 3 of the Action Replay V7.3 ROM: the menu/utility bank.
# Disk menu (device, DOS command, directory, format, save loader), backup saves
# (disk turbo / warp / standard, tape turbo / superturbo), @H, disk file copy and
# whole disk copy, Nova tape to disk transfer, tape slideshow and the printer dump.
# Run: python3 tools/gen_src.py ARv7.3.bin spec/bank3.py src
#
# Variables used across the menus:
#   $0332/$0333  SAVE vector (Nova transfer: turbo or standard save)
#   $0336/$0337  end address of the frozen program   $0338  backup save type ($BD)
#   $0339        selected disk device (8/9)           $033A/$033B  menu to return to
#   $033C..      command / file name buffer (format, DOS command)
#   $F9 / $FA    copy: source / output device         $FB  misc flag

BANK = 3

MODULES = [
    ("cart_header", 0x8000, 0x8008, "Cartridge header", "CBM80 signature with cold/warm start vectors."),
    ("jumptab",    0x8009, 0x803B, "Bank 3 jump table", "Entry points called from the other banks."),
    ("stubs",      0x803C, 0x8066, "NMI handler and bank 2 call stubs", None),
    ("format",     0x8067, 0x80E6, "F5 FORMAT and the DOS command helpers",
     "Asks for DISK NAME and ID NUMBER and sends N:name,id through the bank 2 wedge."),
    ("ram_init",   0x80E7, 0x8119, "Kernal vectors and system RAM init", None),
    ("print",      0x811A, 0x8152, "Inline text printers",
     "JSR print_inline followed by the text. The text ends at a byte with bit 7 set\n"
     "(printed without bit 7) or at 0. Byte $01 = next line, column 10."),
    ("menus",      0x8153, 0x826D, "Menu entry, screen header, backup and utilities menus", None),
    ("slideshow",  0x826E, 0x8336, "Tape slideshow", "Loads Koala-like pictures from tape and shows them."),
    ("nova",       0x8337, 0x8503, "Nova transfer to disk",
     "Reads files from tape (Nova turbo or standard kernal format) and saves them to disk\n"
     "through the SAVE vector (disk turbo on/off)."),
    ("menu_engine", 0x8504, 0x86E2, "Menu engine, item texts and handler table",
     "Draws the disk part (F1-F7) and a list of items A, B, C ...; dispatches through the\n"
     "RTS table menu_handlers (offset 0 = disk keys, 8 = backup menu, $18 = utilities)."),
    ("std_save",   0x86E3, 0x8737, "Disk file copy entry and standard (kernal like) save", None),
    ("backup",     0x8738, 0x87BD, "Backup saves, SAVE LOADER, file name input, DOS command", None),
    ("device",     0x87BE, 0x880A, "Kernal check, disk device selection, exit to fastload", None),
    ("blocks",     0x880B, 0x8855, "Block count display for the backup menu",
     "Shows the number of blocks the backup takes as a turbo file and as a warp file."),
    ("bank_call",  0x8856, 0x88A9, "Bank call trampoline",
     "JSR bank_call+n / .word target: call target in bank n (0..3), 5 = kernal."),
    ("disk_std",   0x88AA, 0x8979, "Backup: DISK SAVE - STANDARD",
     "Saves the frozen program with the kernal SAVE in two parts plus a restore part;\n"
     "the code that does it runs at $0347."),
    ("at_header",  0x897A, 0x89F8, "@H - change disk name and ID without formatting",
     "Reads the BAM block (1541: 18/0, 1581: 40/0) with bank 1, puts the new name and ID\n"
     "in it and writes it back."),
    ("tape_turbo", 0x89F9, 0x8D6C, "Tape turbo and superturbo load/save",
     "Pulse width coding with CIA timers, header 'RB', XOR checksum, and the boot code\n"
     "written into the tape header ($0351)."),
    ("printer",    0x8D6D, 0x93BB, "Printer screen dump", "Text and bitmap screen dump to a CBM or Epson printer."),
    ("filecopy",   0x93BC, 0x9732, "DISK FILECOPY",
     "Reads the directory, lets the user select files with Y/N, loads them with the bank 2\n"
     "fastloader and saves them (turbo or warp) to one or more output disks."),
    ("copy_ui",    0x9733, 0x9936, "Copy options screen and disk prompts",
     "Source / output device, multi output / warp save (file copy) or ignore errors /\n"
     "BAM copy (disk copy)."),
    ("diskcopy",   0x9937, 0x9CB5, "WHOLE DISK COPY (1541 only)",
     "The copy loop runs in RAM at $0800 with bank 2 mapped and uses the bank 2 track\n"
     "loader and turbo save drive code."),
    ("free",       0x9CB6, 0x9FC2, "Unused space", None),
    ("io2",        0x9FC3, 0x9FFF, "I/O-2 area ($DFC3-$DFFF when mapped)",
     "Code that must run from I/O-2 while switching banks, and the bank register table."),
]

ENTRIES = [0x87FF, 0x8042, 0x81F6, 0x93BC, 0x86EC, 0x86F4, 0x8D6D, 0x897A, 0x81CB, 0x81C5, 0x8A02,
           0x89FC, 0x803C, 0x93C2, 0x93C5, 0x93BF, 0x9BF7,
           0x803C, 0x8042, 0x804D, 0x8055, 0x805B, 0x8061, 0x8067,
           0x824D, 0x8067, 0x877F, 0x8796, 0x8738, 0x873B, 0x88AA, 0x873E, 0x8741, 0x8021, 0x86E3,
           0x8036, 0x8337, 0x826E, 0x8CAF, 0x8DFF, 0x9164, 0x918A, 0x9FCF, 0x8856, 0x8230, 0x820B,
           0x8009, 0x800C, 0x800F, 0x8012, 0x8015, 0x8018, 0x801B, 0x801E, 0x8021, 0x8024, 0x8027,
           0x802A, 0x802D, 0x8030, 0x8033, 0x8036, 0x8039]

INLINE = {0x811A: -2, 0x811C: -2, 0x811F: -2}

LABELS = {
    0x8000: ("cart_vectors", "CBM80 cartridge header"),
    # jump table
    0x8009: ("jt_exit_fastload", None),
    0x800C: ("jt_nmi", None),
    0x800F: ("jt_menu", "redraw the current menu"),
    0x8012: ("jt_filecopy", None),
    0x8015: ("jt_save_c1", None),
    0x8018: ("jt_save_std", None),
    0x801B: ("jt_prtdump", None),
    0x801E: ("jt_at_h", None),
    0x8021: ("jt_utilities", None),
    0x8024: ("jt_backup", None),
    0x8027: ("jt_tape_load", None),
    0x802A: ("jt_tape_save", None),
    0x802D: ("jt_save_turbo", None),
    0x8030: ("jt_ins_source", None),
    0x8033: ("jt_ins_output", None),
    0x8036: ("jt_diskcopy", None),
    0x8039: ("jt_dc_9BF7", "into the whole disk copy RAM code"),
    # stubs
    0x803C: ("call_save_turbo", "bank 2 fast SAVE (jt_save2)"),
    0x8042: ("nmi_handler", "NMI: RUN/STOP + RESTORE -> back to the freeze menu in bank 1,\n"
                            "otherwise the normal kernal NMI"),
    0x8055: ("call_save", "bank 2 SAVE"),
    0x805B: ("call_save2", None),
    0x8061: ("call_devnp", None),
    # format
    0x8067: ("format_disk", "F5 FORMAT: N:name,id"),
    0x80D6: ("send_wedge_cmd", "send the name at $033C to the bank 2 @ wedge, wait for a key"),
    0x80E1: ("show_status", "empty command -> the wedge prints the drive status"),
    0x80E7: ("ram_init", "kernal RAM vectors, clear zero page and $0259-$02A6, buffers"),
    # print
    0x811A: ("print_at3", "PLOT row X=3, column Y, then the inline text"),
    0x811C: ("print_at", "PLOT row X, column Y, then the inline text"),
    0x811F: ("print_inline", "print the text that follows the JSR"),
    # menus
    0x8153: ("restore_save_params", "$AE/$AF end, $C1/$C2 = $0801, $BD backup type"),
    0x816D: ("screen_init", "IOINIT, RAM and BASIC init, \"ACTION REPLAY V7.3\" header"),
    0x81C5: ("backup_entry", None),
    0x81CB: ("utilities_entry", None),
    0x81CF: ("menu_enter", "X/Y = menu routine; keeps device 8/9 and the program end address"),
    0x81F6: ("menu_restart", "reset stack, redraw the screen, JMP ($033A)"),
    0x820B: ("backup_menu", None),
    0x822A: ("run_menu", None),
    0x8230: ("utilities_menu", None),
    0x824D: ("directory", "F3 DIRECTORY (bank 2)"),
    0x8252: ("press_key", "\"PRESS A KEY\" and wait"),
    0x8261: ("wait_key", None),
    # slideshow
    0x826E: ("slideshow", None),
    0x831E: ("copy_pages", "copy X pages from A*256 to Y*256"),
    # nova
    0x8337: ("nova_transfer", None),
    0x8353: ("jmp_save_vec", "JMP ($0332)"),
    0x8356: ("nova_read_header", "C=1: no more files"),
    0x839F: ("nova_load", "Nova turbo file: header $AA, name, then the data blocks"),
    0x843B: ("nova_get_byte_sum", "byte with checksum update"),
    0x8442: ("nova_get_byte", None),
    0x8444: ("nova_get_bits", None),
    0x8461: ("nova_options", "F1 disk turbo on/off, F3 file type Nova/slow, F5 start"),
    0x84B4: ("nova_text", None),
    # menu engine
    0x8504: ("menu", "X/Y = item texts, A = handler table offset"),
    0x8598: ("menu_key", None),
    0x85CC: ("menu_dispatch", None),
    0x85DB: ("plot_xy", "cursor to row X, column Y"),
    0x85DF: ("backup_items", None),
    0x8671: ("utility_items", None),
    0x86C1: ("menu_handlers", "RTS dispatch table (address - 1)"),
    # std save
    0x86E3: ("menu_filecopy", None),
    0x86EC: ("save_c1", "SAVE from $C1/$C2"),
    0x86F4: ("std_save", "standard IEC save with the cartridge mapped ($A5 peek code)"),
    0x8719: ("std_save_loop", None),
    # backup
    0x8738: ("backup_disk_turbo", "$BD = $80"),
    0x873B: ("backup_disk_warp", "$BD = $00, name gets ,W"),
    0x873E: ("backup_tape_turbo", "$BD = $40"),
    0x8741: ("backup_tape_super", "$BD = $C0"),
    0x8764: ("backup_disk", None),
    0x877F: ("save_loader", "F7 SAVE LOADER (bank 2)"),
    0x8787: ("input_name", "file name input (bank 0); empty -> back to the menu"),
    0x8791: ("print_cr", None),
    0x8796: ("dos_command", "F2 DOS COMMAND: input and send through the bank 2 wedge"),
    # device
    0x87BE: ("check_kernal", "tape saves need the original kernal ($F86C = $38)"),
    0x87D8: ("next_device", "8 -> 9 -> 8"),
    0x87ED: ("toggle_device", "F1"),
    0x87F0: ("show_device", None),
    0x87FF: ("exit_fastload", "bank 1"),
    # blocks
    0x880B: ("show_blocks", "\"BLOCKS\": turbo ($FE bytes) and warp ($F0 bytes per block)"),
    0x8841: ("print_blocks", None),
    0x8856: ("bank_call", None),
    # disk std
    0x88AA: ("backup_disk_std", None),
    # @H
    0x897A: ("at_header", None),
    0x89ED: ("at_h_b0", "bank 0 $8012 (A=$9A, Y=$0F, X=1)"),
    # tape
    0x89F9: ("tape_save_hdr", None),
    0x89FC: ("tape_save_cont", None),
    0x89FF: ("tape_save", None),
    0x8A02: ("tape_load", "A = file type, X/Y = load address"),
    0x8A05: ("tape_load_main", None),
    0x8A9E: ("tape_get_byte", None),
    0x8AAC: ("tape_get_bit", "pulse length with CIA2 timer B; key pressed -> abort"),
    0x8ACA: ("tape_save_main", None),
    0x8B20: ("tape_done", None),
    0x8B49: ("tape_write_header", "lead-in, $7F, 'RB', header bytes, file name"),
    0x8BAB: ("tape_put_byte", None),
    0x8BDC: ("tape_checksum", None),
    0x8CAF: ("tape_boot", "boot code written to tape; copies itself to $0351"),
    # printer
    0x8D6D: ("prtdump", None),
    0x8DEB: ("mem_swap", "swap 64 pages ($B1) <-> ($B3) using code at $0098"),
    0x8DFF: ("mem_swap_code", "copied to $0098"),
    0x8E1C: ("prtdump_main", None),
    0x9008: ("prt_pixel_tab", None),
    0x927B: ("prt_patch_tab", None),
    # file copy
    0x93BC: ("filecopy", None),
    0x93C8: ("filecopy_main", None),
    0x9402: ("copy_exit", None),
    0x94F1: ("fc_more_files", None),
    0x963B: ("fc_next_name", None),
    0x9646: ("fc_get_len", None),
    0x9653: ("fc_list_entry", None),
    0x96EE: ("fc_status", None),
    0x96F7: ("fc_load_verify", "bank 2 LOAD or VERIFY"),
    0x9708: ("ask_another_disk", None),
    # copy ui
    0x9733: ("copy_options", None),
    0x97F6: ("copy_texts", None),
    0x98BC: ("ins_source", "\"INSERT SOURCE DISK IN DRIVE n\""),
    0x98E7: ("ins_both", None),
    0x98F0: ("ins_output", None),
    0x9903: ("press_return", None),
    0x991F: ("get_key", "C=1: RUN/STOP"),
    # disk copy
    0x9937: ("diskcopy", None),
    0x9946: ("dc_1541_only", None),
    0x996B: ("dc_main", None),
    0x9A22: ("dc_errors", None),
}

DATA = {0x85DF: (0x86C0, 'text'), 0x86C1: (0x86E2, 'rtswords'), 0x84B4: (0x8503, 'text'),
        0x8E18: (0x8E1B, 'bytes'), 0x8FB0: (0x8FB7, 'bytes'), 0x9008: (0x9027, 'bytes'),
        0x9210: (0x925C, 'bytes'), 0x97F6: (0x98AA, 'text'), 0x9CB6: (0x9FC2, 'zero'),
        0x8CAA: (0x8CAE, 'bytes'), 0x8CBF: (0x8CC2, 'bytes'), 0x927B: (0x9288, 'bytes')}

RELOC = {0x8804: (0x880A, 0x00A5, 'ra5_'), 0x88C1: (0x8979, 0x0347, 'r347_'),
         0x8B31: (0x8B3B, 0x004E, 'r4e_'), 0x8B3C: (0x8B48, 0x0101, 'r101_'),
         0x8C29: (0x8C79, 0x0100, 'r100_'), 0x8CC3: (0x8D6C, 0x0351, 'r351a_'),
         0x9A41: (0x9C07, 0x0800, 'r800_', 2), 0x9C08: (0x9CB5, 0x0351, 'r351b_', 2)}

NOTES = {
    0x8053: "bank 1 $800C: freeze menu",
    0x86C1: "disk keys: F3, F5, F7, F2",
    0x86C9: "backup menu",
    0x86D3: "RESTART PROGRAM: $080D in RAM",
    0x86D9: "utilities menu",
    0x89A8: "bank 1: read block",
    0x89EB: "bank 1: write block",
    0x99F2: "RAM $0800 with bank 2 mapped",
    0x9A27: "RAM $08C4 with bank 2 mapped",
}
