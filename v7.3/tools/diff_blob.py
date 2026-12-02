# Instruction-level diff of two code blocks from two AR ROM images (.crt or .bin).
# Usage: python3 tools/diff_blob.py ROM_A BANK_A ADDR_A ROM_B BANK_B ADDR_B LEN [RUN]
#   ADDR = ROM address ($8000-$9FFF, hex), RUN = run address for both (default: ROM address of each).
import sys,os,difflib
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
from op6502 import dis,fmt
ra,ba,aa,rb,bb,ab,n=sys.argv[1],int(sys.argv[2]),int(sys.argv[3],16),sys.argv[4],int(sys.argv[5]),int(sys.argv[6],16),int(sys.argv[7],0)
run=int(sys.argv[8],16) if len(sys.argv)>8 else None
def lst(path,bank,addr):
    r=load_rom(path); o=bank*8192+addr-0x8000
    return [(a,fmt(mn,mo,v)) for a,_,mn,mo,v in dis(r[o:o+n],run if run is not None else addr)]
A=lst(ra,ba,aa);B=lst(rb,bb,ab)
ta=[x[1] for x in A];tb=[x[1] for x in B]
sm=difflib.SequenceMatcher(None,ta,tb,autojunk=False)
print(f"ratio {sm.ratio():.3f}")
for tag,i1,i2,j1,j2 in sm.get_opcodes():
    if tag=='equal': continue
    print('---',tag)
    for k in range(i1,i2): print(f"  - {A[k][0]:04X}  {ta[k]}")
    for k in range(j1,j2): print(f"  + {B[k][0]:04X}  {tb[k]}")
