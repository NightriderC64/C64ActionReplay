# minimal 6502 opcode table (documented opcodes)
M={}
def add(mn,modes):
    for mode,op in modes: M[op]=(mn,mode)
T="""ADC 69i 65z 75zx 6Da 7Dax 79ay 61ix 71iy
AND 29i 25z 35zx 2Da 3Dax 39ay 21ix 31iy
ASL 0Aacc 06z 16zx 0Ea 1Eax
BCC 90r
BCS B0r
BEQ F0r
BIT 24z 2Ca
BMI 30r
BNE D0r
BPL 10r
BRK 00imp
BVC 50r
BVS 70r
CLC 18imp
CLD D8imp
CLI 58imp
CLV B8imp
CMP C9i C5z D5zx CDa DDax D9ay C1ix D1iy
CPX E0i E4z ECa
CPY C0i C4z CCa
DEC C6z D6zx CEa DEax
DEX CAimp
DEY 88imp
EOR 49i 45z 55zx 4Da 5Dax 59ay 41ix 51iy
INC E6z F6zx EEa FEax
INX E8imp
INY C8imp
JMP 4Ca 6Cind
JSR 20a
LDA A9i A5z B5zx ADa BDax B9ay A1ix B1iy
LDX A2i A6z B6zy AEa BEay
LDY A0i A4z B4zx ACa BCax
LSR 4Aacc 46z 56zx 4Ea 5Eax
NOP EAimp
ORA 09i 05z 15zx 0Da 1Dax 19ay 01ix 11iy
PHA 48imp
PHP 08imp
PLA 68imp
PLP 28imp
ROL 2Aacc 26z 36zx 2Ea 3Eax
ROR 6Aacc 66z 76zx 6Ea 7Eax
RTI 40imp
RTS 60imp
SBC E9i E5z F5zx EDa FDax F9ay E1ix F1iy
SEC 38imp
SED F8imp
SEI 78imp
STA 85z 95zx 8Da 9Dax 99ay 81ix 91iy
STX 86z 96zy 8Ea
STY 84z 94zx 8Ca
TAX AAimp
TAY A8imp
TSX BAimp
TXA 8Aimp
TXS 9Aimp
TYA 98imp"""
import re
for line in T.splitlines():
    p=line.split(); mn=p[0]
    for x in p[1:]:
        M[int(x[:2],16)]=(mn,x[2:])
SIZE={'i':2,'z':2,'zx':2,'zy':2,'a':3,'ax':3,'ay':3,'ix':2,'iy':2,'r':2,'imp':1,'acc':1,'ind':3}
def dis(data,base,start=0,end=None):
    """yield (addr, bytes, mnemonic, mode, operand_value)"""
    end=len(data) if end is None else end
    i=start
    while i<end:
        op=data[i]
        if op not in M or i+SIZE[M[op][1]]>end:
            yield (base+i,data[i:i+1],'.byte','b',op); i+=1; continue
        mn,mode=M[op]; n=SIZE[mode]
        if n==1: v=None
        elif n==2: v=data[i+1]
        else: v=data[i+1]|data[i+2]<<8
        if mode=='r': v=(base+i+2+((v^0x80)-0x80))&0xffff
        yield (base+i,data[i:i+n],mn,mode,v); i+=n
def fmt(mn,mode,v):
    if v is None: return mn+(' A' if mode=='acc' else '')
    if mode=='b': return f'.byte ${v:02X}'
    f={'i':'#$%02X','z':'$%02X','zx':'$%02X,X','zy':'$%02X,Y','a':'$%04X','ax':'$%04X,X','ay':'$%04X,Y',
       'ix':'($%02X,X)','iy':'($%02X),Y','r':'$%04X','ind':'($%04X)'}[mode]
    return mn+' '+f%v
