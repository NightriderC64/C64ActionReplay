# Byte-level difference ranges between two AR ROM images of the same layout (.crt or .bin).
# Usage: python3 tools/bytediff.py A B [bank...]   (gap of <5 equal bytes merges ranges; shows hex, text and code)
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
a=load_rom(sys.argv[1]);b=load_rom(sys.argv[2])
banks=[int(x) for x in sys.argv[3:]] or range(min(len(a),len(b))//8192)
asc=lambda s:''.join(chr(c&0x7f) if 32<=(c&0x7f)<127 else '.' for c in s)
for bk in banks:
    o=bk*8192;i=0;rs=[]
    while i<8192:
        if a[o+i]!=b[o+i]:
            j=i
            while j<8192 and any(a[o+k]!=b[o+k] for k in range(j,min(j+5,8192))): j+=1
            rs.append((i,j));i=j
        else:i+=1
    print(f"bank {bk}: {len(rs)} ranges, {sum(1 for k in range(8192) if a[o+k]!=b[o+k])} bytes")
    for i,j in rs:
        x=a[o+i:o+j];y=b[o+i:o+j]
        if j-i>48: print(f"  ${0x8000+i:04X}-${0x8000+j-1:04X} ({j-i}) [long]"); continue
        print(f"  ${0x8000+i:04X}-${0x8000+j-1:04X} ({j-i})  A={x.hex()} [{asc(x)}]\n{'':20}B={y.hex()} [{asc(y)}]")
