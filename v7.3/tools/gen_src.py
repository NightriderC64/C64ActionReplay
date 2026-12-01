#!/usr/bin/env python3
"""Generate structured ca65 sources for one AR 7.3 bank from an annotation spec.

usage: python3 tools/gen_src.py ARv7.3.bin spec/bank2.py src

The spec (a python file) defines:
  BANK      bank number
  MODULES   [(file, start, end, title, description)]  - cover $8000-$9FFF in order
  ENTRIES   [addr]                                    - extra code entry points
  LABELS    {addr: (name, comment or None)}           - ROM and RAM labels
  DATA      {start: (end, kind[, arg])}               - kind: text, bytes, words, zero
  RELOC     {start: (end, runaddr, prefix)}           - code copied to RAM before use
  NOTES     {addr: "comment shown at the end of the line"}
  INLINE    {routine: nbytes}                         - JSR followed by n inline bytes
The code/data split comes from a recursive-descent trace (tools/trace.py)
plus the entries and labels above.
"""
import sys, os, runpy
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPS, LEN
import artrace as T

rom = open(sys.argv[1], 'rb').read()
spec = runpy.run_path(sys.argv[2])
outdir = sys.argv[3]
B = spec['BANK']
T.load(rom)
bank = T.BANKS[B]
def rd(a): return bank[a - 0x8000]

LABELS = dict(spec.get('LABELS', {}))
DATA = spec.get('DATA', {})
RELOC = spec.get('RELOC', {})
NOTES = spec.get('NOTES', {})
INLINE = spec.get('INLINE', {})
SYMS = runpy.run_path(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'symbols.py'))['SYMBOLS']

# --- trace -----------------------------------------------------------------
entries = list(spec.get('ENTRIES', []))
for a, (n, c) in LABELS.items():
    if 0x8000 <= a < 0xA000 and not any(s <= a <= d[0] for s, d in DATA.items()) \
            and not any(s <= a <= r[0] for s, r in RELOC.items()) and not n.startswith('d_'):
        entries.append(a)
code, tdata, tlabels, xcalls = T.trace(B, entries, INLINE)
XIDX = {pc + 3: T.IDX2BANK.get(idx, idx) for pc, idx, tgt in xcalls}

# relocated code: trace in run-address space
reloc_code = {}
reloc_names = {}
for s, (e, run, pfx, *ctxb) in RELOC.items():
    blob = bank[s - 0x8000:e - 0x8000 + 1]
    rc = T.trace_blob(blob, run, [run] + [a for a in LABELS if run <= a < run + len(blob)
                                         and LABELS[a][0].startswith(pfx)])
    reloc_code[s] = rc
    rn = {}
    for a, n in rc.items():
        op = blob[a - run]
        m, mode = OPS[op]
        if mode == 'rel':
            v = blob[a + 1 - run]
            rn[(a + 2 + (v - 256 if v > 127 else v)) & 0xFFFF] = None
        if m in ('JSR', 'JMP') and mode == 'abs':
            v = blob[a + 1 - run] | blob[a + 2 - run] << 8
            if run <= v < run + len(blob):
                rn[v] = None
    for a in LABELS:
        if run <= a < run + len(blob) and LABELS[a][0].startswith(pfx):
            rn[a] = LABELS[a][0]
    reloc_names[s] = {a: (n or '%s%04X' % (pfx, a)) for a, n in rn.items() if run <= a < run + len(blob)}

# byte classification
kind = {}
for a, n in code.items():
    kind[a] = ('code', n)
for a, (n, k) in tdata.items():
    kind[a] = (k, n)
for s, (e, *rest) in DATA.items():
    for a in list(kind):
        if s <= a <= e:
            del kind[a]
    kind[s] = ('data', e - s + 1)

# immediate pairs that form the address of a labelled ROM item: LDA #<x / LDY #>x
IMM = {}
def find_imm_pairs():
    for a in sorted(code):
        b = a + code[a]
        if b not in code or code[a] != 2 or code[b] != 2:
            continue
        o1, o2 = rd(a), rd(b)
        if o1 not in (0xA9, 0xA2, 0xA0) or o2 not in (0xA9, 0xA2, 0xA0) or o1 == o2:
            continue
        v1, v2 = rd(a + 1), rd(b + 1)
        w = v1 | v2 << 8
        if 0x8000 <= w < 0xA000 and w in names and names[w].startswith('d_'):
            IMM[a + 1] = '#<' + names[w]
            IMM[b + 1] = '#>' + names[w]

# label names
names = {}
for a, (n, c) in LABELS.items():
    names[a] = n
for a, k in tlabels.items():
    if 0x8000 <= a < 0xA000 and a not in names and a in kind:
        names[a] = '%s%04X' % ({'sub': 's', 'sub_inline': 's', 'xentry': 'x', 'entry': 'e'}.get(k, 'l'), a)

find_imm_pairs()

def in_reloc(a):
    for s, (e, run, pfx, *cb) in RELOC.items():
        if s <= a <= e:
            return s
    return None

OTHER = {}
for ob in range(4):
    sp = os.path.join(os.path.dirname(sys.argv[2]), 'bank%d.py' % ob)
    if ob != B and os.path.exists(sp):
        OTHER[ob] = runpy.run_path(sp).get('LABELS', {})

def symfor(v, ctx_reloc=None, size=2):
    if ctx_reloc is not None and v in reloc_names[ctx_reloc]:
        return reloc_names[ctx_reloc][v]
    if ctx_reloc is not None and len(RELOC[ctx_reloc]) > 3 and RELOC[ctx_reloc][3] != B \
            and 0x8000 <= v < 0xA000:
        ob = RELOC[ctx_reloc][3]
        nm = OTHER.get(ob, {}).get(v, (None,))[0]
        XREF.append('bank %d: %s' % (ob, nm) if nm else 'bank %d' % ob)
        return None
    if v in names and (0x8000 <= v < 0xA000 or (ctx_reloc is not None and names[v].startswith(RELOC[ctx_reloc][2]))):
        return names[v]
    if v in names and not (0x8000 <= v < 0xA000):
        # RAM label: only inside its own reloc block, or global (g_ prefix)
        if names[v].startswith('g_'):
            return names[v]
    if v in SYMS:
        return SYMS[v]
    if 0x8000 <= v < 0xA000:
        # inside a known item? use label+offset
        for d in range(1, 6):
            if v - d in names and v - d in kind:
                return '%s+%d' % (names[v - d], d)
        return None
    return None

def fmt_operand(mode, v, pc, ctx):
    if mode == 'rel':
        t = (pc + 2 + (v - 256 if v > 127 else v)) & 0xFFFF
        s = symfor(t, ctx)
        return s if s else '$%04X' % t
    if mode in ('imp',): return ''
    if mode == 'acc': return 'a'
    if mode == 'imm': return IMM.get(pc + 1, '#$%02X' % v)
    if mode in ('zp', 'zpx', 'zpy', 'izx', 'izy'):
        base = '$%02X' % v
        return {'zp': base, 'zpx': base + ',x', 'zpy': base + ',y',
                'izx': '(%s,x)' % base, 'izy': '(%s),y' % base}[mode]
    t = v
    if 0xDE00 <= v <= 0xDFFF and (v - 0x4000) in names:
        s = names[v - 0x4000] + '+$4000'      # I/O-2 mirror of $9Exx/$9Fxx
    else:
        s = symfor(t, ctx)
    if s is None:
        s = '$%04X' % v
        if v < 0x100:
            s = 'a:' + s
    elif v < 0x100:
        s = 'a:' + s
    return {'abs': s, 'abx': s + ',x', 'aby': s + ',y', 'ind': '(%s)' % s.replace('a:', '')}[mode]

XREF = []

def asm_line(pc, ctx, getb):
    XREF.clear()
    op = getb(pc)
    m, mode = OPS[op]
    n = LEN[mode]
    v = None
    if n == 2: v = getb(pc + 1)
    if n == 3: v = getb(pc + 1) | getb(pc + 2) << 8
    if mode == 'ind' and (v & 0xFF) == 0xFF:
        return n, '.byte   $6C,$%02X,$%02X' % (v & 0xFF, v >> 8), 'jmp ($%04X) - ca65 refuses page-crossing indirect' % v
    o = fmt_operand(mode, v, pc, ctx)
    return n, ('%-7s %s' % (m.lower(), o)).rstrip(), (XREF[0] if XREF else None)

def is_text(b):
    return 0x20 <= b <= 0x5F

def data_lines(start, n, how=None):
    out = []
    a = start
    end = start + n
    bs = [rd(x) for x in range(start, end)]
    if how == 'zero' and all(x == 0 for x in bs):
        return [(start, '.res    %d, $00' % n)]
    if how == 'rtswords':
        # RTS dispatch table: each entry is target-1
        i = 0
        while i + 1 < n:
            w = bs[i] | bs[i + 1] << 8
            s = symfor((w + 1) & 0xFFFF)
            out.append((start + i, '.word   %s' % ((s + '-1') if s else '$%04X' % w)))
            i += 2
        return out
    if how == 'words':
        i = 0
        while i + 1 < n:
            w = bs[i] | bs[i + 1] << 8
            s = symfor(w)
            out.append((start + i, '.word   %s' % (s or '$%04X' % w)))
            i += 2
        if i < n:
            out.append((start + i, '.byte   $%02X' % bs[i]))
        return out
    i = 0
    while i < n:
        if how != 'bytes':
            j = i
            while j < n and is_text(bs[j]) and bs[j] != 0x22:
                j += 1
            if j - i >= 4:
                out.append((start + i, '.byte   "%s"' % bytes(bs[i:j]).decode('latin1')))
                i = j
                continue
        j = min(n, i + 8)
        if how != 'bytes':
            k = i
            while k < j and not (k + 4 <= n and all(is_text(x) and x != 0x22 for x in bs[k:k + 4])):
                k += 1
            j = max(k, i + 1) if k < j else j
        out.append((start + i, '.byte   ' + ','.join('$%02X' % x for x in bs[i:j])))
        i = j
    return out

def label_lines(a, out, ctx=None):
    if a in names and (0x8000 <= a < 0xA000 or ctx is not None):
        c = LABELS.get(a, (None, None))[1]
        if c:
            out.append('')
            for l in c.split('\n'):
                out.append('; ' + l)
        out.append('%s:' % names[a])

def emit_range(s, e, out):
    a = s
    while a <= e:
        r = in_reloc(a)
        if r == a:
            re_, run, pfx, *cb = RELOC[a]
            blob = bank[a - 0x8000:re_ - 0x8000 + 1]
            rcode = reloc_code[a]
            label_lines(a, out)
            out.append('; ---- code copied to $%04X before use (%d bytes) ----' % (run, len(blob)))
            out.append('rom_%04X:' % a)
            out.append('        .org    $%04X' % run)
            getb = lambda x: blob[x - run]
            x = run
            while x < run + len(blob):
                ra = a + (x - run)
                if ra != a and ra in names:
                    out.append('%s = rom_%04X + %d   ; also called in place from ROM' % (names[ra], a, x - run))
                if x in reloc_names[a]:
                    c = LABELS.get(x, (None, None))[1] if x in LABELS else None
                    if c:
                        out.append('')
                        out += ['; ' + l for l in c.split('\n')]
                    out.append('%s:' % reloc_names[a][x])
                if x in rcode and all(x + i < run + len(blob) for i in range(rcode[x])):
                    n, txt, cm = asm_line(x, a, getb)
                    for k in range(1, n):
                        if x + k in reloc_names[a]:
                            out.append('%s = * + %d' % (reloc_names[a][x + k], k))
                    note = NOTES.get(a + (x - run))
                    cm = cm or note
                    out.append('        %-32s; %04X%s' % (txt, x, (' ' + cm) if cm else ''))
                    x += n
                else:
                    out.append('        %-32s; %04X' % ('.byte   $%02X' % getb(x), x))
                    x += 1
            out.append('        .reloc')
            a = re_ + 1
            continue
        label_lines(a, out)
        k = kind.get(a)
        if k and k[0] == 'code' and a + k[1] - 1 <= e:
            n, txt, cm = asm_line(a, None, rd)
            for k in range(1, n):
                if a + k in names:
                    out.append('%s = * + %d' % (names[a + k], k))
            cm = cm or NOTES.get(a)
            out.append('        %-32s; %04X%s' % (txt, a, (' ' + cm) if cm else ''))
            a += n
        elif k and k[0] in ('data', 'text', 'xcall', 'inline'):
            n = min(k[1], e - a + 1)
            for x in range(a + 1, a + n):
                if x in names:
                    # split the item at the label; the rest continues as the same kind
                    kind[x] = (k[0], k[1] - (x - a))
                    if k[0] == 'data':
                        DATA[x] = DATA[a]
                    n = x - a
                    break
            how = None
            if k[0] == 'data':
                d = DATA[a]
                how = d[1] if len(d) > 1 else None
            if k[0] == 'xcall':
                how = 'words'
            lines = data_lines(a, n, how)
            if k[0] == 'xcall' and XIDX.get(a, B) != B:
                ob = XIDX[a]
                w = rd(a) | rd(a + 1) << 8
                nm = OTHER.get(ob, {}).get(w, (None,))[0] if ob is not None else None
                where = ('bank %d' % ob) if ob is not None else 'kernal (cartridge off)'
                if ob is None and w in SYMS:
                    nm = SYMS[w]
                lines = [(a, '.word   %s' % (SYMS[w] if ob is None and w in SYMS else '$%04X' % w))]
                NOTES.setdefault(a, '-> %s%s' % (where, (': ' + nm) if nm else ''))
            for x, txt in lines:
                if x != a and x in names:
                    label_lines(x, out)
                cm = NOTES.get(x)
                out.append('        %-32s; %04X%s' % (txt, x, (' ' + cm) if cm else ''))
            a += n
        else:
            # unknown bytes up to the next classified address / label
            b = a + 1
            while b <= e and b not in kind and b not in names and in_reloc(b) is None:
                b += 1
            for x, txt in data_lines(a, b - a):
                out.append('        %-32s; %04X' % (txt, x))
            a = b

os.makedirs(os.path.join(outdir, 'bank%d' % B), exist_ok=True)
master = ['; Action Replay V7.3 PAL - bank %d ($8000-$9FFF)' % B,
          '; generated by tools/gen_src.py from spec/bank%d.py - edit the spec, not this file' % B,
          '', '        .setcpu "6502"', '        .include "symbols.inc"', '']
for fn, s, e, title, desc in spec['MODULES']:
    out = [';' + '-' * 76, '; %s' % title, ';' + '-' * 76]
    for l in (desc or '').strip().split('\n'):
        if l: out.append('; ' + l)
    out.append('; ROM $%04X-$%04X' % (s, e))
    out.append('')
    emit_range(s, e, out)
    open(os.path.join(outdir, 'bank%d' % B, fn + '.s'), 'w').write('\n'.join(out) + '\n')
    master.append('        .include "bank%d/%s.s"' % (B, fn))

# labels used but defined in another module are global within one assembly
# unit because all modules are included into bank<N>.s
open(os.path.join(outdir, 'bank%d.s' % B), 'w').write('\n'.join(master) + '\n')
