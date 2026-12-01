#!/usr/bin/env python3
"""Recursive-descent tracer for the AR 7.3 ROM banks."""
from opcodes import OPS, LEN

BANKS = []

def load(rom):
    BANKS[:] = [rom[i*8192:(i+1)*8192] for i in range(4)]
TRAMP = {0: 0x8EA0, 1: 0x8C5D, 2: 0x8077, 3: 0x8856}   # first NOP of the bank-call slide
NTRAMP = {0: 6, 1: 6, 2: 6, 3: 6}
# trampoline index -> bank ($DE00 value table at $DFF1: 00,08,10,18,20=kernal)
IDX2BANK = {0: 0, 1: 1, 2: 2, 3: 3, 4: None, 5: None}

def rd(b, a):
    return BANKS[b][a - 0x8000] if 0x8000 <= a < 0xA000 else None

def is_inline_str(b, a):
    """routine starting PLA / STA zp / PLA / STA zp -> inline 0-terminated text"""
    seq = [rd(b, a + i) for i in range(6)]
    return seq[0] == 0x68 and seq[1] == 0x85 and seq[3] == 0x68 and seq[4] == 0x85

def norm(a):
    # $DE00-$DFFF = I/O-2 mirror of ROM $9E00-$9FFF of the current bank
    if 0xDE00 <= a <= 0xDFFF:
        return a - 0x4000
    return a

def trace(bank, entries, extra_inline=None):
    code = {}           # addr -> length
    data = {}           # addr -> (len, kind)
    labels = {}         # addr -> kind
    xcalls = []         # (from, bank_idx, target)
    todo = list(entries)
    for e in entries:
        labels[e] = 'entry'
    extra_inline = extra_inline or {}
    while todo:
        pc = todo.pop()
        while 0x8000 <= pc < 0xA000 and pc not in code:
            op = rd(bank, pc)
            if op not in OPS:
                labels.setdefault(pc, 'bad')
                break
            m, mode = OPS[op]
            n = LEN[mode]
            if any(pc + i in code for i in range(1, n)):
                labels[pc] = 'overlap'
            code[pc] = n
            v = None
            if n == 2: v = rd(bank, pc + 1)
            if n == 3: v = rd(bank, pc + 1) | rd(bank, pc + 2) << 8
            nxt = pc + n
            if mode == 'rel':
                t = (pc + 2 + (v - 256 if v > 127 else v)) & 0xFFFF
                labels.setdefault(t, 'branch'); todo.append(t)
            if m in ('JSR', 'JMP') and mode == 'abs':
                t = norm(v)
                tb = TRAMP[bank]
                if m == 'JSR' and tb <= t < tb + NTRAMP[bank]:
                    idx = t - tb
                    tgt = rd(bank, nxt) | rd(bank, nxt + 1) << 8
                    data[nxt] = (2, 'xcall')
                    xcalls.append((pc, idx, tgt))
                    if idx == bank and 0x8000 <= tgt < 0xA000:
                        labels.setdefault(tgt, 'xentry'); todo.append(tgt)
                    nxt += 2
                elif m == 'JSR' and 0x8000 <= t < 0xA000 and t not in extra_inline and is_inline_str(bank, t):
                    labels.setdefault(t, 'sub_inline')
                    todo.append(t)
                    e = nxt
                    while rd(bank, e) not in (0, None): e += 1
                    data[nxt] = (e - nxt + 1, 'text')
                    nxt = e + 1
                elif m == 'JSR' and t in extra_inline and extra_inline[t] < 0:
                    labels.setdefault(t, 'sub_inline')
                    todo.append(t)
                    e = nxt
                    if extra_inline[t] == -2:   # ends with a byte that has bit 7 set (or 0)
                        while rd(bank, e) not in (None,) and rd(bank, e) != 0 and rd(bank, e) < 0x80: e += 1
                    else:
                        while rd(bank, e) not in (0, None): e += 1
                    data[nxt] = (e - nxt + 1, 'text')
                    nxt = e + 1
                elif m == 'JSR' and t in extra_inline:
                    labels.setdefault(t, 'sub')
                    todo.append(t)
                    data[nxt] = (extra_inline[t], 'inline')
                    nxt += extra_inline[t]
                elif 0x8000 <= t < 0xA000:
                    labels.setdefault(t, 'sub' if m == 'JSR' else 'jmp')
                    todo.append(t)
            if m in ('RTS', 'RTI', 'BRK') or (m == 'JMP'):
                break
            pc = nxt
    return code, data, labels, xcalls

def jumptable(bank):
    ents = []
    a = 0x8009
    while rd(bank, a) in (0x4C, 0x20):
        ents.append(rd(bank, a+1) | rd(bank, a+2) << 8)
        a += 3
    return a, ents

def trace_blob(blob, org, entries):
    """trace code in a RAM blob (no inline handling); returns {addr: len}"""
    code = {}
    todo = list(entries)
    end = org + len(blob)
    while todo:
        pc = todo.pop()
        while org <= pc < end and pc not in code:
            op = blob[pc - org]
            if op not in OPS:
                break
            m, mode = OPS[op]
            n = LEN[mode]
            if pc + n > end:
                break
            code[pc] = n
            if mode == 'rel':
                v = blob[pc + 1 - org]
                todo.append((pc + 2 + (v - 256 if v > 127 else v)) & 0xFFFF)
            if m in ('JSR', 'JMP') and mode == 'abs':
                v = blob[pc + 1 - org] | blob[pc + 2 - org] << 8
                if org <= v < end:
                    todo.append(v)
            if m in ('RTS', 'RTI', 'BRK', 'JMP'):
                break
            pc += n
    return code
