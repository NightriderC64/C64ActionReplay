# List the drive code upload tables of an AR ROM (bank 2) and the sd2iec CRCs of each M-W block set.
# Usage: python3 tools/upload_crc.py ROM [ROM...]   (.crt or raw .bin; AR V6.0/V7.0/V7.3/V7.5, Retro Replay 3.8p/q tested)
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from romload import load_rom
def crc16(c,b):  # avr-libc _crc16_update, as in sd2iec doscmd.c
    c^=b
    for _ in range(8): c=(c>>1)^0xA001 if c&1 else c>>1
    return c
def crc16_bytes(data,c=0xFFFF):
    for b in data: c=crc16(c,b)
    return c
def upload_tables(R):
  """Yield (bank, info, boots, stages) for every bank that has the upload routine.
  boots:  (x, rom src, M-W addr, blocks, block size, M-E addr, bytes)
  stages: (y, rom src, pages, exec addr)"""
  for bank in range(len(R)//8192):
    B=R[bank*8192:(bank+1)*8192]; g=lambda a:B[a-0x8000]; w=lambda a:g(a)|g(a+1)<<8
    up=B.find(bytes([0x84,0x23,0x8A,0xD0]))      # upload: STY $23 / TXA / BNE
    if up<0: continue
    code=B[up:up+0x100]
    i=code.find(b'\xBD'); bd=code[i+1]|code[i+2]<<8                  # LDA d_boot_desc,X
    j=code.find(b'\xC0',code.find(b'\xB1\x24')); blk=code[j+1]       # CPY #block size
    k=code.find(b'\xBD',i+3); sd=code[k+1]|code[k+2]<<8              # LDA d_stage_desc,X
    boots=[]
    for x in range(0,0x2A,7):
        src=w(bd+x);mw=w(bd+x+2);me=w(bd+x+4);n=g(bd+x+6)
        boots.append((x,src,mw,n,blk,me,B[src-0x8000:src-0x8000+n*blk]))
    stages=[]
    for y in range(0,0x23,5):
        stages.append((y,w(sd+y),g(sd+y+2),w(sd+y+3)))
    yield bank,(up,bd,sd,blk),boots,stages,B
if __name__=='__main__':
  for path in sys.argv[1:]:
    for bank,(up,bd,sd,blk),boots,stages,B in upload_tables(load_rom(path)):
      print(f"{path}: bank {bank} upload ${0x8000+up:04X}, boot desc ${bd:04X}, stage desc ${sd:04X}, M-W block {blk} B")
      for x,src,mw,n,blk,me,data in boots:
        print(f"  X=${x:02X} ROM ${src:04X}  M-W ${mw:04X} {n}x{blk}={n*blk:3d} B  M-E ${me:04X}  CRC 0x{crc16_bytes(data):04X}")
      for y,src,p,ex in stages:
        print(f"  Y=${y:02X} stage ROM ${src:04X}  {p} page(s)  exec ${ex:04X}")
