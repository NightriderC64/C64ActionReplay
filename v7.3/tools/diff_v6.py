# Compare the AR V6.0 PAL ROM with V7.3 per module (see DIFF-V6.md).
# Usage: python3 tools/diff_v6.py ../Action_Replay_V6.0_6.0_1989_PAL.crt ARv7.3.bin
import runpy,sys,collections
import os
HERE=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
a6=load_rom(sys.argv[1])  # reference ROM (.crt or .bin)
a7=open(sys.argv[2],'rb').read()
K=8
# index all v6 k-mers (global offsets)
idx=collections.defaultdict(list)
for i in range(len(a6)-K):
    idx[a6[i:i+K]].append(i)
def fuzzy_extend(i7,i6,step):
    # extend allowing mismatches; stop if >3 mismatches in last 12
    n=0; miss=collections.deque()
    best=0
    while True:
        p7=i7+n*step; p6=i6+n*step
        if not(0<=p7<len(a7) and 0<=p6<len(a6)): break
        m = a7[p7]!=a6[p6]
        miss.append(m)
        if len(miss)>12: miss.popleft()
        if sum(miss)>3: break
        if not m: best=n
        n+=1
    return best
cov=[None]*len(a7)   # (v6 offset, exact)
i=0
while i<len(a7)-K:
    if cov[i] is not None: i+=1; continue
    cands=idx.get(a7[i:i+K],[])
    if not cands: i+=1; continue
    # prefer same bank+closest
    best=None
    for c in cands[:200]:
        r=fuzzy_extend(i,c,1); l=fuzzy_extend(i,c,-1)
        score=(r+l, -(c//8192!=i//8192), -abs((c%8192)-(i%8192)))
        if best is None or score>best[0]: best=(score,c,l,r)
    _,c,l,r=best
    for k in range(-l,r+1):
        if cov[i+k] is None: cov[i+k]=(c+k, a7[i+k]==a6[c+k])
    i+=r+1
used6=[False]*len(a6)
for x in cov:
    if x: used6[x[0]]=True
def h(o): return f"b{o//8192}:${0x8000+o%8192:04X}"
res={}
for b in range(4):
    mods=runpy.run_path(os.path.join(HERE,'..','spec',f'bank{b}.py'))['MODULES']
    for name,s,e,*_ in mods:
        o0=b*8192+s-0x8000; o1=b*8192+e-0x8000+1
        n=o1-o0; c=[cov[o] for o in range(o0,o1)]
        found=sum(1 for x in c if x); exact=sum(1 for x in c if x and x[1])
        same=sum(1 for o in range(o0,o1) if a7[o]==a6[o])
        # v6 source ranges
        srcs=collections.Counter()
        for o in range(o0,o1):
            if cov[o]: srcs[(cov[o][0]-o)]+=1
        top=srcs.most_common(3)
        tops=", ".join(f"{h(o0+d)}({d:+d}:{cnt})" for d,cnt in top)
        # new runs
        runs=[];st=None
        for o in range(o0,o1+1):
            if o<o1 and not cov[o]:
                if st is None: st=o
            elif st is not None:
                if o-st>=6: runs.append((st,o-1))
                st=None
        print(f"{b} {name:14s} ${s:04X}-${e:04X} n={n:5d} found={100*found//n:3d}% exact={100*exact//n:3d}% sameaddr={100*same//n:3d}% shifts {tops}")
        for st,en in runs: print(f"      new {h(st)}-${0x8000+en%8192:04X} ({en-st+1})")
print("=== V6 unused regions >=16 bytes ===")
st=None
for o in range(len(a6)+1):
    if o<len(a6) and not used6[o]:
        if st is None: st=o
    elif st is not None:
        if o-st>=16: print(f"  {h(st)}-${0x8000+(o-1)%8192:04X} ({o-st})")
        st=None
