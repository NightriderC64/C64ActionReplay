# Instruction level diff of the V7.3 fastload/fast save code against V6.0 PAL (see DIFF-V6-FASTLOAD.md).
# Usage: python3 tools/diff_v6_code.py ../Action_Replay_V6.0_6.0_1989_PAL.crt ARv7.3.bin
import sys,collections,difflib
import os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from op6502 import dis,fmt
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
a6=load_rom(sys.argv[1])  # reference ROM (.crt or .bin)
a7=open(sys.argv[2],'rb').read()
K=8
idx=collections.defaultdict(list)
for i in range(len(a6)-K): idx[a6[i:i+K]].append(i)
def ext(i7,i6,step):
    n=0;miss=collections.deque();best=0
    while True:
        p7=i7+n*step;p6=i6+n*step
        if not(0<=p7<len(a7) and 0<=p6<len(a6)):break
        m=a7[p7]!=a6[p6];miss.append(m)
        if len(miss)>12:miss.popleft()
        if sum(miss)>3:break
        if not m:best=n
        n+=1
    return best
cov=[None]*len(a7);i=0
while i<len(a7)-K:
    if cov[i] is not None:i+=1;continue
    c_=idx.get(a7[i:i+K],[])
    if not c_:i+=1;continue
    best=None
    for c in c_[:200]:
        r=ext(i,c,1);l=ext(i,c,-1)
        sc=(r+l,-(c//8192!=i//8192),-abs((c%8192)-(i%8192)))
        if best is None or sc>best[0]:best=(sc,c,l,r)
    _,c,l,r=best
    for k in range(-l,r+1):
        if cov[i+k] is None:cov[i+k]=c+k
    i+=r+1
m6to7={}
for o7,o6 in enumerate(cov):
    if o6 is not None and o6 not in m6to7: m6to7[o6]=o7
def block(b,s,e,run,d):
    o=b*8192+s-0x8000; return d[o:o+e-s+1]
def compare(title,b,s7,e7,run7,s6,e6,run6,ctx=2):
    d7=block(b,s7,e7,run7,a7); d6=block(b,s6,e6,run6,a6)
    g7=b*8192+s7-0x8000; g6=b*8192+s6-0x8000
    def norm6(mode,v):
        if mode not in('a','ax','ay','ind','r') or v is None: return v
        if run6<=v<run6+len(d6): go=g6+v-run6
        elif run6==s6 and 0x8000<=v<0xA000: go=b*8192+v-0x8000
        else: return v
        o7=m6to7.get(go)
        if o7 is None: return v
        if g7<=o7<g7+len(d7): return run7+o7-g7
        if run7==s7: return 0x8000+o7%8192 if o7//8192==b else v
        return v
    L7=[(a,fmt(mn,mo,v)) for a,_,mn,mo,v in dis(d7,run7)]
    L6=[(a,fmt(mn,mo,norm6(mo,v))) for a,_,mn,mo,v in dis(d6,run6)]
    t7=[x[1] for x in L7]; t6=[x[1] for x in L6]
    sm=difflib.SequenceMatcher(None,t6,t7,autojunk=False)
    print(f"##### {title}: V7 ${s7:04X}-${e7:04X} (run ${run7:04X}) vs V6 ${s6:04X}-${e6:04X} (run ${run6:04X})  ratio={sm.ratio():.3f}")
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag=='equal': continue
        print(f"--- {tag}")
        for k in range(max(0,i1-ctx),i1): print(f"    {L6[k][0]:04X}|{L7[j1-(i1-k)][0] if j1-(i1-k)>=0 else 0:04X}  {t6[k]}")
        for k in range(i1,i2): print(f"  - {L6[k][0]:04X}       {t6[k]}")
        for k in range(j1,j2): print(f"  +      {L7[k][0]:04X}  {t7[k]}")
JOBS_C64=[ # bank 2 C64 side: name, V7 start/end, V6 start/end (same run address as ROM)
 ('std_rx',0x8124,0x8238,0x8124,0x823A),('turbo_tx',0x8239,0x829B,0x823B,0x829D),
 ('dos_status',0x829C,0x82FF,0x829E,0x82FF),('track_rx',0x8408,0x864C,0x8408,0x8645),
 ('load_entry',0x864D,0x8697,0x8646,0x8690),('enter_leave',0x8698,0x8786,0x8691,0x877F),
 ('load_main',0x8787,0x8859,0x8780,0x8858),('dirmatch',0x885A,0x88C3,0x8859,0x88C2),
 ('upload',0x88C4,0x89D0,0x88C3,0x89CF),('detect',0x89D1,0x8A2E,0x89D0,0x8A2D),
 ('filename',0x8A72,0x8B32,0x8A73,0x8B33),('save',0x8C45,0x8E40,0x8C46,0x8E64),
 ('warp_save',0x8F3E,0x9114,0x8F62,0x911F),('io2',0x9F80,0x9FFF,0x9F80,0x9FFF)]
JOBS_DRIVE=[ # name, V7 rom, length, run, V6 rom, length, run
 ('boot0150',0x8A2F,68,0x0150,0x8A2E,70,0x0150),
 ('page0300',0x93C2,256,0x0300,0x93CD,256,0x0300),
 ('load0400',0x94C1,500,0x0400,0x94CC,512,0x0400),
 ('save0400',0x8E41,253,0x0400,0x8E65,253,0x0400),
 ('chain/warp loader',0x96B5,768,0x0400,0x96CC,768,0x0400),
 ('1581 chain loader',0x998A,0x46,0x0500,0x99B0,0x47,0x0500),
 ('1581 tx/rx',0x99FC,0xAC,0x0572,0x99F7,0xAD,0x0547),
 ('1581 save',0x9ACB,0xF9,0x0641,0x9AA4,0xF9,0x05F4)]
if __name__=='__main__':
    for n,s7,e7,s6,e6 in JOBS_C64: compare(n,2,s7,e7,s7,s6,e6,s6)
    for n,s7,l7,r7,s6,l6,r6 in JOBS_DRIVE: compare(n,2,s7,s7+l7-1,r7,s6,s6+l6-1,r6)
