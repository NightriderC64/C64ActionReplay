#!/usr/bin/env python3
"""Generate da65 info files for the AR 7.3 drive-code blobs and extract them
from the ROM image.  Usage: python3 gen.py ../ARv7.3.bin"""
import sys, os
here = os.path.dirname(os.path.abspath(__file__))
rom = open(sys.argv[1], 'rb').read()
BANK2 = 2 * 8192

# 1541 DOS ROM (901229-05) entry points used by the AR code, names from the
# Commodore DOS source (cbmsrc/DOS_1541_05).
ROM1541 = {
    0xC100: ("setlds", "LED on"),
    0xC194: ("endcmd", "end of command, status message, back to idle"),
    0xC1C8: ("cmderr", "error message (A = error #)"),
    0xC1EE: ("parse", "parse command string"),
    0xC320: ("optsch", None), 0xC398: ("fs1set", None), 0xC3CA: ("alldrs", None),
    0xC48B: ("ffre", "next matching directory entry"),
    0xC49D: ("ffst", "first matching directory entry"),
    0xC835: ("sc15", "regular scratch of current entry"),
    0xC872: ("sc30", "scratch end: 01,FILES SCRATCHED"),
    0xC8B6: ("deldir", "delete directory entry"),
    0xD042: ("initdr", "initialise drive (read BAM)"),
    0xD048: ("initdr_6", None),
    0xD227: ("frechn", "free channel of SA ($83)"),
    0xD57D: ("setjob_x", "A=job code, X=buffer"),
    0xD599: ("watjob", "wait for job completion"),
    0xDBA5: ("clsdir", "close directory entry of a write file"),
    0xDE3E: ("gethdr", "T/S of active buffer -> $80/$81"),
    0xDE41: ("gethdr_a", "T/S of buffer A -> $80/$81"),
    0xDF93: ("getact", "active buffer of channel $82"),
    0xE60A: ("cmder2", "error with T/S, back to idle"),
    0xEB4B: ("dskint_tables", "DOS re-initialisation (after reset RAM test), ends in 73,CBM DOS + idle"),
    0xEEF4: ("mapout", "write BAM"),
    0xEF62: ("wused", "free block in BAM"),
    0xEF90: ("wfree", None),
    0xEFD2: ("setbam", None),
    0xF121: ("nxtts_1", "next free T/S after $80/$81 (nxtts without gethdr)"),
    0xF24B: ("maxsec", "sectors on track A"),
    0xF418: ("job_ok", "job loop: finish job with status 1 (OK)"),
    0xF556: ("srch_sync", "wait for SYNC"),
    0xF574: ("wright", "write sector routine (copied to $0300 by save code)"),
    0xF5E9: ("chksum", "buffer checksum"),
    0xF82B: ("gcr_hdr", None),
    0xF8A0: ("gcr_tab_hi", None), 0xF8C0: ("gcr_tab_lo", None),
    0x99B5: ("job_ok_1571", "1571 ROM equivalent of $F418"),
    0x9774: ("wright_1571", "1571 ROM equivalent of $F574"),
}
IO = {0x1800: "VIA1_PB", 0x1801: "VIA1_PA", 0x1802: "VIA1_DDRB",
      0x1C00: "VIA2_PB", 0x1C01: "VIA2_PA", 0x1C05: "VIA2_T1H",
      0x1C07: "VIA2_T1LH", 0x1C0C: "VIA2_PCR"}

BLOBS = [
  # name,        rom addr, length, run addr, labels {addr: (name, comment)}
  ("boot0150",   0x8A2F,  67, 0x0150, {
      0x0150: ("boot", "M-E entry: receive page $0300 and jump there"),
      0x0162: ("rx_page", "2-bit receive of 256 bytes to $0300,Y ($0189 = page)"),
      0x0164: ("rx_y", "receive starting with Y (Y=$FF: one byte to $00FF)"),
      0x018D: ("clk_busy", "CLK low = drive busy")}),
  ("page0300",   0x93C2, 256, 0x0300, {
      0x0300: ("stage1", "save SP, LED on, receive $0205 more pages into $0400.., JMP ($0206)"),
      0x0331: ("track_loader", "LOAD exec ($0331): command loop"),
      0x0334: ("cmd_loop", "read cmd,T,S: $E0=read track, $80=read sector, else upload more code"),
      0x036C: ("rx_byte", "receive one byte -> A"),
      0x0371: ("rx_byte2", None),
      0x037A: ("rx_page_a", "receive 256 bytes to page A"),
      0x0380: ("job_90", "A=$90 write job"),
      0x0383: ("job_80", "A=$80 read job"),
      0x0387: ("do_job", "X=buffer, A=job, run with 1MHz, back in fast mode"),
      0x03A1: ("slow", "1571: 1 MHz (STA/BIT $1801 patched by separator)"),
      0x03A7: ("sep_patch", "opcode byte overwritten with the separator: ',' = BIT (1541), $8D = STA (1571)"),
      0x03AC: ("fast", "1571: 2 MHz"),
      0x03B3: ("tx_00", "send $00"), 0x03B6: ("tx_ff", "send $FF"),
      0x03B8: ("tx_byte", "send A (2-bit), ends with CLK low"),
      0x03EF: ("tx_tab", None)}),
  ("load0400",   0x94C1, 500, 0x0400, {
      0x0400: ("read_track", "$E0 job: read all sectors of a track, send in rotation order"),
      0x059D: ("track_end", "send $FF, end job"),
      0x05A3: ("cmd_other", "unknown cmd: get 2 params ($8C/$8D) + 3 pages to $0400, exec $0400 (warp)"),
      0x05BD: ("install_rdsec", "copy sector reader to $0600 ($80 command)")}),
  ("save0400",   0x8E41, 253, 0x0400, {
      0x0400: ("save_job", "E0 job (buffer 1): runs in the job loop with head on track $08"),
      0x040A: ("save_rx", "receive one 256-byte block from the C64 into $0500"),
      0x0410: ("save_link", "$0500[0] = blocks left after this one (0 = last), $0500[1] = last block size"),
      0x0414: ("save_last", "last block: link = 00, (size-1)"),
      0x041F: ("save_next", "allocate next T/S (nxtts) for the link"),
      0x0427: ("save_write", "store link in $0500[0..1], write sector ($0300 = ROM write routine copy)"),
      0x043A: ("save_sametrk", "next sector on the same track -> loop inside the job"),
      0x0442: ("save_jobend", "track change: end job (status 1)"),
      0x044F: ("save_entry", "SAVE exec ($044F)"),
      0x0455: ("save_count", "receive block count; check free blocks ($02FA/$02FC)"),
      0x0464: ("save_full", "DISK FULL: release CLK+DATA, re-init DOS (no file closed!)"),
      0x046A: ("save_ok", "enough space: CLK stays low"),
      0x047E: ("save_patch", "copy ROM write routine to $0300, receiver $0162.. to $0600"),
      0x049E: ("save_firstts", "T/S of the block OPEN allocated -> job 2 header ($0A/$0B)"),
      0x04BF: ("save_seek", "seek track, then run the E0 job track by track"),
      0x04CF: ("save_trkloop", "loop: $0A = next track (0 = done)"),
      0x04E1: ("save_error", "job error >= 2: error message, idle"),
      0x04E6: ("save_close", "copy stub to $0201: JSR clsdir / JSR mapout / JMP frechn"),
      0x04F4: ("save_stub", "the 9-byte close stub (runs at $0201)")}),
  ("warpload0400", 0x96B5, 768, 0x0400, {
      0x0400: ("warp_entry", "warp load exec ($0400)"),
      0x0413: ("chain_loader", "chain (sector by sector) loader exec ($0413)"),
      0x0456: ("warp_load", "read warp track sectors (interleave 2), send 80x4 6-bit values per sector"),
      0x04F0: ("warp_done", "count done or read error: re-init DOS"),
      0x04F6: ("warp_step", "step to next track (skip 18)"),
      0x04E4: ("warp_dectab", "decode table base (table interleaved with code, $04E4-$05E3)"),
      0x0560: ("set_zone", "speed zone / sectors per track"),
      0x05C0: ("warp_rdsec", "read one warp sector: 320 disk bytes -> 320 6-bit values, XOR chain checksum"),
      0x0639: ("find_hdr", None),
      0x0665: ("tx2_tab", None),
      0x06B5: ("zone_for_trk", None),
      0x06D5: ("overlap_1581", "from here on: bytes of the following ROM data (1581 code), not used")}),
  ("warpsave0400", 0x9115, 383, 0x0400, {
      0x0400: ("wsave_entry", "warp save exec ($0400)"),
      0x0478: ("wsave_alloc", "find a contiguous run of free blocks (interleave 2), allocate in BAM"),
      0x04F2: ("wsave_direntry", "create directory entry, type $CA (locked, type $0A = warp file)"),
      0x051E: ("next_ts", "next sector, interleave 2, skip track 18; error 72 (DISK FULL) past track 35"),
      0x055A: ("wsave_dir", None)}),
  ("scratch0300", 0x9294, 139, 0x0300, {
      0x0300: ("scr_entry", "@S fast scratch (M-E $0300 + S:name)"),
      0x031F: ("scr_entry_loop", "type & $0F == $0A (warp file)? else regular scratch"),
      0x0342: ("scr_free", "free blocks by computed positions (interleave 2), not by following links"),
      0x0377: ("scr_wbam", "write BAM"),
  }),
]

RANGES = {
    "warpload0400": [(0x0525, 0x055F), (0x0576, 0x05BF), (0x0665, 0x0674),
                     (0x0684, 0x0694), (0x069D, 0x06B4), (0x06C4, 0x06FF)],
    "page0300": [(0x03EF, 0x03FF)],
    "load0400": [(0x05DC, 0x05F3)],
}

for name, src, ln, org, labels in BLOBS:
    o = BANK2 + src - 0x8000
    open(os.path.join(here, name + ".bin"), "wb").write(rom[o:o + ln])
    with open(os.path.join(here, name + ".info"), "w") as f:
        f.write('GLOBAL {\n    STARTADDR $%04X;\n    CPU "6502";\n    COMMENTS 2;\n};\n\n' % org)
        f.write("# ROM source: bank 2 $%04X, %d bytes, runs at $%04X\n" % (src, ln, org))
        for a, b in RANGES.get(name, []):
            f.write("RANGE { START $%04X; END $%04X; TYPE ByteTable; };\n" % (a, b))
        allab = {}
        for a, (n, c) in ROM1541.items(): allab[a] = (n, c)
        for a, n in IO.items(): allab[a] = (n, None)
        for a, (n, c) in labels.items(): allab[a] = (n, c)
        for a in sorted(allab):
            n, c = allab[a]
            line = 'LABEL { NAME "%s"; ADDR $%04X;' % (n, a)
            if c and org <= a < org + ln:
                line += ' COMMENT "%s";' % c.replace('"', "'")
            f.write(line + " };\n")
