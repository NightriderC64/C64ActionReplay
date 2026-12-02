#!/usr/bin/env python3
"""Compare a built image with an original AR ROM, bank by bank.

usage: python3 tools/verify_rom.py build/ar73.bin ARv7.3.bin

The original is never in the repo (public); pass the path of your own copy
(.bin or .crt).  Exit status 0 = identical.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom

if len(sys.argv) != 3:
    sys.exit(__doc__)
new, ref = load_rom(sys.argv[1]), load_rom(sys.argv[2])
ok = len(new) == len(ref)
if not ok:
    print('size differs: %d vs %d bytes' % (len(new), len(ref)))
for b in range(min(len(new), len(ref)) // 8192):
    a, r = new[b * 8192:(b + 1) * 8192], ref[b * 8192:(b + 1) * 8192]
    diff = [i for i in range(8192) if a[i] != r[i]]
    if not diff:
        print('bank %d: MATCH' % b)
        continue
    ok = False
    print('bank %d: %d byte(s) differ, first at:' % (b, len(diff)))
    for i in diff[:8]:
        print('  $%04X  built $%02X  original $%02X' % (0x8000 + i, a[i], r[i]))
sys.exit(0 if ok else 1)
