# Load an AR ROM image: raw 32 KB .bin, or a .crt (CHIP packets, banks in order).
import struct
def load_rom(path):
    d=open(path,'rb').read()
    if d[:16]!=b'C64 CARTRIDGE   ': return d
    o=d.find(b'CHIP'); banks={}
    while o>=0 and o<len(d) and d[o:o+4]==b'CHIP':
        pl,ct,bk,la,sz=struct.unpack('>IHHHH',d[o+4:o+16])
        banks[bk]=d[o+16:o+16+sz]; o+=pl
    return b''.join(banks[k] for k in sorted(banks))
