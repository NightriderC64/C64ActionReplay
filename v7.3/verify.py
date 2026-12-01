#!/usr/bin/env python3
"""Compare assembled banks with the ROM image and assembled drive code with
the blobs extracted by drive/gen.py."""
import sys

rom = open(sys.argv[1], 'rb').read()
res = [(f'bank{i}', open(f'bank{i}.bin', 'rb').read() == rom[i * 8192:(i + 1) * 8192])
       for i in range(4)]
res += [(f'drive/{d}', open(f'drive/{d}.out', 'rb').read() == open(f'drive/{d}.bin', 'rb').read())
        for d in sys.argv[2:]]
for n, m in res:
    print(f'{n}: ' + ('MATCH' if m else 'MISMATCH'))
sys.exit(0 if all(m for _, m in res) else 1)
