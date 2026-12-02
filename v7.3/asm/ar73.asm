// Action Replay V7.3 PAL - Kick Assembler build
//
//   java -jar KickAss.jar ar73.asm -odir ../build
//
// Output (in the output directory):
//   ar73.bin             the whole 32 KB ROM (banks 0..3, each $8000-$9FFF)
//   bank0.bin..bank3.bin the four 8 KB banks
//
// Each bank lives in its own namespace (bank0..bank3, .filenamespace in every file), so the banks can use the
// same label names (bank_call, jumptab, io2...).  The C64 symbols in symbols.asm
// are global.  Calls into another bank go through bank_call; the comments there
// name the target bank and label.
//
// Strings are plain ASCII (the ROM text is upper case, ASCII = PETSCII there).

.encoding "ascii"
#import "symbols.asm"

#if !RELOC_TEST
.segmentdef Bank0 [start=$8000, min=$8000, max=$9fff, fill, fillByte=$00]
.segmentdef Bank1 [start=$8000, min=$8000, max=$9fff, fill, fillByte=$00]
.segmentdef Bank2 [start=$8000, min=$8000, max=$9fff, fill, fillByte=$00]
.segmentdef Bank3 [start=$8000, min=$8000, max=$9fff, fill, fillByte=$00]
#else
// Relocation test (make reloctest): every bank is assembled at another address (bank n at
// $8000 + (n+1) * $0111) and tools/reloc_check.py checks that every reference to the ROM moved
// with it.  The result is not a working ROM.
.segmentdef Bank0 [start=$8111, max=$bfff]
.segmentdef Bank1 [start=$8222, max=$bfff]
.segmentdef Bank2 [start=$8333, max=$bfff]
.segmentdef Bank3 [start=$8444, max=$bfff]
#endif

.file [name="bank0.bin", type="bin", segments="Bank0"]
.file [name="bank1.bin", type="bin", segments="Bank1"]
.file [name="bank2.bin", type="bin", segments="Bank2"]
.file [name="bank3.bin", type="bin", segments="Bank3"]

.segmentdef Rom [start=$0000, min=$0000, max=$7fff]
.file [name="ar73.bin", type="bin", segments="Rom"]

.segment Bank0
#import "bank0.asm"

.segment Bank1
#import "bank1.asm"

.segment Bank2
#import "bank2.asm"

.segment Bank3
#import "bank3.asm"

.segment Rom
.segmentout [segments="Bank0"]
.segmentout [segments="Bank1"]
.segmentout [segments="Bank2"]
.segmentout [segments="Bank3"]
