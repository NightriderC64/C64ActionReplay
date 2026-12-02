#!/usr/bin/env python3
"""Flag changes to the drive code sent by the ROM.

usage: python3 tools/drive_check.py IMAGE [--lock drive_code.lock] [--update]

IMAGE is a built image (build/ar73.bin) or any AR ROM (.bin/.crt).  The upload
tables in bank 2 are read the same way as tools/upload_crc.py does, then:

  * every M-W block set (bootstraps, @S, 1581 code) gets the CRC that sd2iec
    computes (fl_crc_table / fl_exectable in sd2iec src/doscmd.c),
  * the common page $0300 and every stage sent with the 2-bit protocol
    (track loader, SAVE, WARP, @N...) get a CRC of their bytes as well; sd2iec
    does not checksum these, it emulates them, so a change there breaks
    sd2iec just as silently.

The result is compared with the lock file (drive_code.lock).  Any difference
exits with status 1: drive code was changed, which needs a matching sd2iec
change (see NOTES.md).  After an intended change run with --update and commit
the new lock file together with the sd2iec update.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
from upload_crc import upload_tables, crc16_bytes

args = [a for a in sys.argv[1:] if not a.startswith('--')]
opts = [a for a in sys.argv[1:] if a.startswith('--')]
here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
lock = os.path.join(here, 'drive_code.lock')
if '--lock' in sys.argv:
    lock = sys.argv[sys.argv.index('--lock') + 1]
    args.remove(lock)
if len(args) != 1:
    sys.exit(__doc__)

# Bytes of a stage that are drive code.  A stage is sent as whole pages, and the
# rest of the last page is whatever follows in the ROM (C64 code, other drive
# code), which the drive does not run.  The lock file keeps the length to check
# ("len N"); without one the whole pages are checked.
old = open(lock).read() if os.path.exists(lock) else ''
LEN = {}
for l in old.splitlines():
    f = l.split()
    if f and f[0] in ('PAGE', 'STAGE') and 'len' in f:
        LEN[(f[0], f[1])] = int(f[f.index('len') + 1])

R = load_rom(args[0])
lines = []
for bank, (up, bd, sd, blk), boots, stages, B in upload_tables(R):
    lines.append('# bank %d: upload $%04X, boot table $%04X, stage table $%04X' % (bank, 0x8000 + up, bd, sd))
    for x, src, mw, n, blk, me, data in boots:
        lines.append('M-W   X=$%02X  len %3d  -> $%04X  M-E $%04X  sd2iec CRC $%04X  ; ROM $%04X'
                     % (x, len(data), mw, me, crc16_bytes(data), src))
    # page $0300: LDA #<src / LDY #>src / LDX #$01 / JSR tx_pages in the upload routine
    code = B[up:up + 0x100]
    i = 0
    while True:
        i = code.find(b'\xA9', i)
        if i < 0 or (code[i + 2] == 0xA0 and code[i + 4:i + 7] == b'\xA2\x01\x20'):
            break
        i += 1
    if i >= 0:
        p = code[i + 1] | code[i + 3] << 8
        data = B[p - 0x8000:p - 0x8000 + LEN.get(('PAGE', '$0300'), 256)]
        lines.append('PAGE  $0300  len %3d  -> $0300                   CRC $%04X  ; ROM $%04X' % (len(data), crc16_bytes(data), p))
    for y, src, pages, ex in stages:
        n = min(LEN.get(('STAGE', 'Y=$%02X' % y), pages * 256), pages * 256)
        data = B[src - 0x8000:src - 0x8000 + n]
        lines.append('STAGE Y=$%02X  len %3d  -> $0400  exec $%04X        CRC $%04X  ; ROM $%04X, %d page(s)'
                     % (y, n, ex, crc16_bytes(data), src, pages))
text = '\n'.join(lines) + '\n'
HEADER = """# Drive code sent by the ROM (written by tools/drive_check.py --update).
# M-W: sd2iec CRC of the M-W bytes (must be in sd2iec fl_crc_table with the M-E address).
# PAGE/STAGE: CRC of the first "len" bytes, sent with the 2-bit protocol; sd2iec emulates them.
# "len" may be lowered by hand to the part that is drive code.  Text after ';' is information only.
"""

if '--update' in opts:
    with open(lock, 'w') as f:
        f.write(HEADER + text)
    print('wrote ' + lock)
    sys.exit(0)

def key(t):
    """Lines without the ROM address: moving drive code in the ROM is not a change."""
    return [l.split(';')[0].rstrip() for l in t.splitlines() if not l.startswith('#')]


if key(old) == key(text):
    print('drive code: unchanged (%d uploads match %s)' % (len(lines) - 1, os.path.basename(lock)))
    sys.exit(0)
o, n = set(key(old)), set(key(text))
print('DRIVE CODE CHANGED compared with %s:' % os.path.basename(lock))
for l in key(old):
    if l not in n:
        print('  - ' + l)
for l in key(text):
    if l not in o:
        print('  + ' + l)
print('sd2iec recognises the AR drive code by these CRCs (fl_crc_table in src/doscmd.c)')
print('and emulates the stages; update the sd2iec fork, then run with --update.')
sys.exit(1)
