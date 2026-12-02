# Annotation spec for bank 0 of the Action Replay V7.3 ROM: freezer core and freeze menu.
# Reset and start menu (configure memory, normal reset, utilities, install fastload),
# freezing (machine state save/restore), the freeze menu (backup, restart, screen,
# monitor, pokes, directory, modify text, parameters, printer dump, view sprites,
# picture save, sprite killer, turbo linker) and the device / file name prompts.
# Run: python3 tools/gen_src.py ARv7.3.bin spec/bank0.py src
#
# Much of this bank is code copied to RAM ($0100, $0400, $0500, $0800) or patched at
# run time; those parts are named but not split into RELOC blocks yet.

BANK = 0

MODULES = [
    ("cart_header", 0x8000, 0x8008, "Cartridge header", None),
    ("jumptab",    0x8009, 0x805F, "Bank 0 jump table", "Entry points called from the other banks."),
    ("startup",    0x8060, 0x8186, "Reset and the start menu",
     "F1 CONFIGURE MEMORY, F3 NORMAL RESET, F5 UTILITIES (bank 3), F7 INSTALL FASTLOAD (bank 1)."),
    ("ram_code",   0x8187, 0x8383, "Memory configuration and code run from RAM",
     "Parts copied to $0500 / $0100 (memory test, restart of the frozen program)."),
    ("restart",    0x8384, 0x848C, "F1 BACKUP / F3 RESTART entries and the restart sequence", None),
    ("menu",       0x848D, 0x87EB, "Freeze menu: screen, header texts, key dispatch",
     "Keys in menu_keys, handlers in menu_handlers (exact addresses, entered with RTI)."),
    ("helpers",    0x87EC, 0x88F5, "Keyboard, screen swap and bank 0 service routines", None),
    ("ram_ops",    0x88F6, 0x8C36, "Memory and screen copy / pack routines", "Not analysed in detail yet."),
    ("freeze",     0x8C37, 0x8E9F, "Freeze: save zero page, stack, CPU, CIA and VIC state", None),
    ("bank_call",  0x8EA0, 0x8EFF, "Bank call trampoline",
     "JSR bank_call+n / .word target: call target in bank n (0..3), 4/5 = other $DE00 configs."),
    ("backup_stub", 0x8F00, 0x8FF0, "BASIC stub and start code saved with a backup (runs at $0801)",
     "10 SYS2061: code at $080D unpacks and restarts the frozen program."),
    ("linker_killer", 0x8FF1, 0x90F1, "L TURBO LINKER and K SPRITE KILLER", None),
    ("params",     0x90F2, 0x933D, "P PARAMETERS (load and apply a parameter file)", None),
    ("picsave",    0x933E, 0x95EF, "S PICTURE SAVE",
     "Formats: Blazing Paddles, Koala, Advanced Art Studio, Artist 64, Vidcom 64, Image System."),
    ("prtdump",    0x95F0, 0x963D, "H PRINTER DUMP (calls bank 3)", None),
    ("pokes",      0x963E, 0x969D, "E POKES", None),
    ("sprites",    0x969E, 0x99B0, "V VIEW SPRITES (sprite editor)",
     "Keys B M W I O R F 1-4 L S Q, see sprite_keys."),
    ("fileio",     0x99B1, 0x9BC1, "File name input, load/save through tape or disk, BAD KERNAL check", None),
    ("modtext",    0x9BC2, 0x9CAB, "T MODIFY TEXT", None),
    ("device",     0x9CAC, 0x9DE7, "Device prompt (slow tape, turbo tape, disk 8/9)", None),
    ("screen",     0x9DE8, 0x9EFF, "Screen save/restore helpers", None),
    ("io2",        0x9F00, 0x9FFF, "I/O-2 area ($DF00-$DFFF when mapped)",
     "\"ACTREP40\" signature, RAM copy loop with patched operands, bank switching."),
]

ENTRIES = [0x8009, 0x800C, 0x800F, 0x8012, 0x8015, 0x8018, 0x801B, 0x801E, 0x8021, 0x8024, 0x8027, 0x802A, 0x802D, 0x8030, 0x8033, 0x8036, 0x8039, 0x803C, 0x803F, 0x8042, 0x8045, 0x8048, 0x804B, 0x804E, 0x8051, 0x8054, 0x8057, 0x805A, 0x805D, 0x8384, 0x838C, 0x889E, 0x87BA, 0x80B7, 0x963E, 0x87BD, 0x9BC2, 0x90F2, 0x95F0, 0x969E, 0x933E, 0x9004, 0x8FF1, 0x8768, 0x8424, 0x8956, 0x8C1D, 0x8C37, 0x8F0D, 0x99B1, 0x99C2, 0x9A11, 0x9D5C, 0x8CBF, 0x978A, 0x819E, 0x81D6, 0x8221, 0x8274, 0x828D, 0x82CA, 0x82E6, 0x8329, 0x8372, 0x8580, 0x85A9, 0x88F6, 0x8929, 0x8A55, 0x8A5F, 0x8AC6, 0x8B5C, 0x8B6B, 0x8BD0, 0x8C10, 0x8E35, 0x8EA0, 0x8EB1, 0x9092, 0x918E, 0x91C5, 0x91CE, 0x91EF, 0x91FD, 0x922B, 0x9320, 0x979A, 0x97F7, 0x9820, 0x9970, 0x9974, 0x9978, 0x99FC, 0x9C25, 0x9D97, 0x9E4A, 0x9F5F, 0x9FA2, 0x9FCF, 0x9FE3]

INLINE = {0x85F5: -1, 0x85F9: -1, 0x85FB: -1}

LABELS = {
    0x8000: ('cart_vectors', None),
    0x8060: ('cold_start', 'A=0: cold start'),
    0x8063: ('warm_start', 'A=1'),
    0x80B7: ('menu_monitor', 'M: monitor (bank 1)'),
    0x80CE: ('start_menu', None),
    0x8384: ('menu_backup', 'F1 BACKUP (and F5)'),
    0x838C: ('menu_restart', 'F3 RESTART'),
    0x848D: ('menu_screen_init', None),
    0x85F5: ('print_at', 'PLOT, then the inline text'),
    0x85F9: ('print_inline_y', None),
    0x85FB: ('print_inline', "text after the JSR, 0 ends; $01 n = n spaces, '*' = ' - '"),
    0x8644: ('print_title', 'ACTION REPLAY V7.3 PROFESSIONAL'),
    0x86A5: ('print_menu', None),
    0x8768: ('freeze_menu', 'main loop of the freeze menu'),
    0x878D: ('menu_keys', 'F1 F3 F7 F5 <- M E D T P H V S K L'),
    0x879C: ('menu_handlers', 'exact addresses, entered through RTI'),
    0x87BA: ('menu_arrow', '<-: JMP ($087E)'),
    0x87BD: ('menu_directory', 'D: directory (bank 2)'),
    0x87CB: ('press_key', None),
    0x87DB: ('wait_key', None),
    0x889E: ('menu_f7_screen', 'F7 SCREEN'),
    0x8C37: ('freeze_save', None),
    0x8E35: ('nmi_cia2', None),
    0x8EA0: ('bank_call', None),
    0x8F00: ('backup_basic', '10 SYS2061'),
    0x8FF1: ('menu_linker', 'L: TURBO LINKER'),
    0x9004: ('menu_sprite_killer', 'K: SPRITE KILLER'),
    0x90F2: ('menu_parameters', 'P: PARAMETERS'),
    0x933E: ('menu_picture_save', 'S: PICTURE SAVE'),
    0x954A: ('pic_formats', None),
    0x95F0: ('menu_printer_dump', 'H: PRINTER DUMP'),
    0x963E: ('menu_pokes', 'E: POKES'),
    0x969E: ('menu_view_sprites', 'V: VIEW SPRITES'),
    0x9760: ('sprite_keys', None),
    0x976E: ('sprite_handlers', 'RTS dispatch table (address - 1)'),
    0x9AC0: ('input_filename', 'FILENAME PLEASE:'),
    0x9BC2: ('menu_modify_text', 'T: MODIFY TEXT'),
    0x9D14: ('device_text', None),
    0x9D5C: ('ask_device', '1 slow tape, 7 turbo tape, 8/9 disk'),
    0x9F00: ('io2_signature', 'ACTREP40'),
    0x9F45: ('io2_copy_read', None),
    0x9F47: ('io2_copy_write', None),
    0x9F5C: ('io2_copy_loop', 'opcode patched at run time (LDA abs,Y)'),
}

DATA = {
    0x8322: (0x8328, 'bytes'),
    0x878D: (0x879B, 'bytes'),
    0x879C: (0x87B9, 'words'),
    0x8E43: (0x8E45, 'bytes'),
    0x8E46: (0x8E9F, 'zero'),
    0x8F00: (0x8F0C, 'bytes'),
    0x90D3: (0x90D8, 'bytes'),
    0x9121: (0x9124, 'text'),
    0x91B5: (0x91C4, 'rtswords'),
    0x932B: (0x933D, 'bytes'),
    0x954A: (0x9557, 'words'),
    0x9558: (0x95EF, 'bytes'),
    0x9760: (0x976D, 'text'),
    0x976E: (0x9789, 'rtswords'),
    0x9981: (0x99A0, 'bytes'),
    0x99A1: (0x99B0, 'bytes'),
    0x9D14: (0x9D5B, 'text'),
    0x9D6E: (0x9D71, 'text'),
    0x9E9E: (0x9EFF, 'zero'),
    0x9F00: (0x9F08, 'text'),
    0x9F09: (0x9F44, 'zero'),
    0x9F5C: (0x9F5E, 'bytes'),
    0x9FED: (0x9FFF, 'bytes'),
}

RELOC = {}

NOTES = {}
