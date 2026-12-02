#!/usr/bin/env python3
"""Relocation test for the AR 7.3 Kick Assembler sources.

Assembles the ROM twice: normally (every bank at $8000) and with -define RELOC_TEST, where bank n
starts at $8000 + (n+1) * $0111 (see asm/ar73.asm).  Both builds write a byte dump
(-bytedumpfile); the two dumps have the same lines in the same order, so every instruction and
every .word can be compared with its twin:

  * an absolute operand / .word that points into the ROM ($8000-$9FFF) or into the I/O-2 page
    ($DF00-$DFFF) must move by the shift of its bank (or of bankN for a 'bankN.' reference);
  * it may stay only when the source names a fixed cartridge address (CRAM, cram_*, ROML_DUMMY,
    AR_CTRL, see asm/symbols.asm);
  * anything else is a hard-coded address left in the code and is reported.

It also lists immediates written as literals ('#$8C') next to another literal immediate that
together form a ROM address with a label on it: possible split pointers (warnings, not errors),
and .byte runs that contain such an address (also warnings).  Literal immediates that are not
addresses (key codes, timer values, opcodes, flags) cannot be told apart automatically; they
were reviewed by hand.

Usage: reloc_check.py [--warnings] KickAss.jar [java]
(the warnings list is printed only with --warnings; the reviewed ones are false positives:
key codes, texts, monitor tables, drive code)
Exit code 1 when a hard-coded ROM reference is found.
"""
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPS, LEN  # noqa: E402

SHIFT = {0: 0x0111, 1: 0x0222, 2: 0x0333, 3: 0x0444}
FIXED = re.compile(r'\b(CRAM|cram_\w+|ROML_DUMMY|AR_CTRL)\b')
HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))     # v7.3/


def assemble(java, kickass, outdir, reloc):
    dump = os.path.join(outdir, 'dump.txt')
    cmd = [java, '-jar', kickass, os.path.join(HERE, 'asm', 'ar73.asm'), '-odir', outdir,
           '-bytedumpfile', dump, '-symbolfile']
    if reloc:
        cmd += ['-define', 'RELOC_TEST']
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0 or 'Error' in r.stdout:
        sys.stdout.write(r.stdout + r.stderr)
        sys.exit('assembly failed' + (' (RELOC_TEST)' if reloc else ''))
    return parse_dump(dump), parse_sym(os.path.join(outdir, 'ar73.sym'))


def parse_dump(path):
    """-> {bank: [(addr, [bytes], source)]}"""
    out = {}
    bank = None
    for line in open(path, encoding='latin-1'):
        m = re.match(r'\*+ Segment: Bank(\d)', line)
        if m:
            bank = int(m.group(1))
            out[bank] = []
            continue
        if line.startswith('*'):
            bank = None
            continue
        if bank is None:
            continue
        m = re.match(r'([0-9a-f]{4}):((?: [0-9a-f]{2})+)\s+-\s?(.*)$', line.rstrip('\n'))
        if m:
            out[bank].append((int(m.group(1), 16), [int(x, 16) for x in m.group(2).split()],
                              m.group(3)))
    return out


def parse_sym(path):
    """-> {bank: set(addresses of labels)}"""
    out = {b: set() for b in range(4)}
    ns = None
    for line in open(path):
        m = re.match(r'\.namespace bank(\d)', line)
        if m:
            ns = int(m.group(1))
            continue
        if line.startswith('}'):
            ns = None
            continue
        m = re.search(r'\.label \w+=\$([0-9a-f]+)', line)
        if m and ns is not None:
            out[ns].add(int(m.group(1), 16))
    return out


def in_rom(a):
    return 0x8000 <= a < 0xA000 or 0xDF00 <= a < 0xE000


def code_part(src):
    src = re.sub(r'^\S+:', '', src)        # leading label
    return src.split('//')[0].strip()


def main():
    args = [a for a in sys.argv[1:] if a != '--warnings']
    show_warnings = len(args) != len(sys.argv) - 1
    if not args:
        sys.exit(__doc__)
    kickass = args[0]
    java = args[1] if len(args) > 1 else 'java'
    with tempfile.TemporaryDirectory() as ta, tempfile.TemporaryDirectory() as tb:
        A, symA = assemble(java, kickass, ta, False)
        B, _ = assemble(java, kickass, tb, True)

    errors, fixed, moved, warnings = [], 0, 0, []
    for bank in range(4):
        if len(A[bank]) != len(B[bank]):
            sys.exit(f'bank {bank}: byte dumps differ in length')
        for (aa, ba, src), (ab, bb, _) in zip(A[bank], B[bank]):
            code = code_part(src)
            where = f'bank {bank} ${aa:04X}: {code}'
            if len(ba) != len(bb):
                errors.append(f'{where}: different length in the relocated build')
                continue
            words = []                      # (offset in the line, is it an instruction operand)
            first = code.split()[0] if code else ''
            if first == '.word':
                words = [(i, False) for i in range(0, len(ba) - 1, 2)]
            elif re.match(r'[a-z]{3}(\.abs)?$', first) and ba[0] in OPS and len(ba) == 3 \
                    and LEN[OPS[ba[0]][1]] == 3:
                words = [(1, True)]
            for off, _ins in words:
                va = ba[off] | ba[off + 1] << 8
                vb = bb[off] | bb[off + 1] << 8
                if not in_rom(va):
                    continue
                d = (vb - va) & 0xFFFF
                m = re.search(r'\bbank(\d)\.', code)
                want = SHIFT[int(m.group(1))] if m else SHIFT[bank]
                if d == want:
                    moved += 1
                elif d == 0 and FIXED.search(code):
                    fixed += 1
                elif d == 0:
                    errors.append(f'{where}: ${va:04X} did not move')
                else:
                    errors.append(f'{where}: ${va:04X} moved by ${d:04X}, expected ${want:04X}')
        # data (.byte/.text/.fill) that did not move but holds an absolute instruction with a ROM
        # operand, or a ROM address that has a label on it: possibly code or a pointer table
        # assembled as bytes (warning).  Consecutive data lines are scanned as one stream.
        runs, cur = [], []
        for (aa, ba, src), (ab, bb, _) in zip(A[bank], B[bank]):
            code = code_part(src)
            if code.split()[:1] and code.split()[0] in ('.byte', '.text', '.fill') and ba == bb:
                cur += [(aa + i, ba[i]) for i in range(len(ba))]
            elif cur:
                runs.append(cur)
                cur = []
        if cur:
            runs.append(cur)
        for run in runs:
            for i in range(len(run) - 1):
                v = run[i][1] | run[i + 1][1] << 8
                if not in_rom(v):
                    continue
                op = run[i - 1][1] if i else None
                if op is not None and op in OPS and OPS[op][1] in ('abs', 'abx', 'aby', 'ind'):
                    warnings.append(f'bank {bank} ${run[i - 1][0]:04X}: data bytes '
                                    f'${op:02X} ${v & 255:02X} ${v >> 8:02X} = {OPS[op][0]} ${v:04X}')
                elif (v if v < 0xA000 else v - 0x4000) in symA[bank]:
                    warnings.append(f'bank {bank} ${run[i][0]:04X}: data word ${v:04X} (label there)')
        # literal immediate pairs forming a labelled ROM address (warning)
        imms = []
        for n, (aa, ba, src) in enumerate(A[bank]):
            code = code_part(src)
            if re.match(r'[a-z]{3}\s+#\$[0-9A-Fa-f]{2}$', code):
                imms.append((n, aa, ba[1], code))
        for n, aa, hi, code in imms:
            if not (0x80 <= hi < 0xA0 or hi == 0xDF):
                continue
            for n2, aa2, lo, code2 in imms:
                if n2 != n and abs(n2 - n) <= 2:
                    v = hi << 8 | lo
                    v = v - 0x4000 if v >= 0xDF00 else v
                    if v in symA[bank] or v + 1 in symA[bank]:
                        warnings.append(f'bank {bank} ${aa:04X}: {code} / ${aa2:04X}: {code2}'
                                        f' -> ${v:04X} has a label (pointer?)')

    print(f'relocation test: {moved} ROM references moved with the code, '
          f'{fixed} fixed cartridge addresses (CRAM, ROML_DUMMY...) stayed')
    if show_warnings:
        for w in warnings:
            print('  check:', w)
    elif warnings:
        print(f'{len(warnings)} possible pointers in data/immediates to review (--warnings lists them)')
    for e in errors:
        print('  ERROR:', e)
    if errors:
        print(f'{len(errors)} hard-coded ROM reference(s) left')
        sys.exit(1)
    print('no hard-coded ROM references left')


if __name__ == '__main__':
    main()
