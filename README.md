# C64 Action Replay - Fastload Boot Patch

Modified Commodore 64 Action Replay cartridge images that skip the copyright notice and menu screen on cold boot, jumping straight to fastload installation.

## Cartridge Images

| File | Version | Region | Notes |
|------|---------|--------|-------|
| `Action_Replay_V6.0_6.0_1989_PAL.crt` | V6.0 (1989) | PAL | For European/Australian C64s |
| `Action_Replay_V5.0_5.0_1988_NTSC.crt` | V5.0 (1988) | NTSC | For North American C64s |
| `Action_Replay_V6.0_6.0_1989_PAL_silent.crt` | V6.0 (1989) | PAL | Silent variant (see below) |
| `Action_Replay_V5.0_5.0_1988_NTSC_silent.crt` | V5.0 (1988) | NTSC | Silent variant (see below) |

All images carry the same boot patch. The menu dispatch code is byte-identical between V5 and V6 — only the video timing and version strings differ.

### Silent Variants

The standard patched images display a "FASTLOAD Vx.0 (C) DATEL" message on boot and change the cursor color to white. The silent variants add two further patches to bank 1 that suppress this:

| Address | Original | Patched | Effect |
|---------|----------|---------|--------|
| `$8106`-`$812D` | `JSR $991A` + inline text | 40x `NOP` (`$EA`) | Skip the fastload banner message |
| `$8474`-`$8475` | `LDA #$01` (white) | `LDA #$0E` (light blue) | Keep cursor the same color as the default text |

The result is a clean boot straight to BASIC with no visible trace of the Action Replay.

## The Modification

The original Action Replay displays a copyright notice and a menu on boot:

- F1 - Configure Memory
- F3 - Normal Reset
- F5 - Utilities
- F7 - Install Fastload

This patch bypasses that screen entirely by redirecting the cold boot entry point to the F7 handler.

### Technical Details

A 3-byte patch at ROM address `$80E0` (file offset `$0130`):

| Address | Original | Patched | Meaning |
|---------|----------|---------|---------|
| `$80E0` | `E8 20 CD` | `4C 54 81` | `INX` / `JSR $85CD` -> `JMP $8154` |

`$8154` is the "INSTALL FASTLOAD" handler. On cold boot, instead of displaying the menu and waiting for a keypress, the cartridge immediately installs the fastload wedge and drops to BASIC.

## Project Structure

- `bank0.s` .. `bank3.s` — Disassembled source of the PAL V6.0 ROM (ca65 syntax), one file per 8KB bank
- `ar6.info` — da65 info file used to generate the disassembly
- `v7.3/` — disassembly of Action Replay V7.3 PAL as Kick Assembler sources (`v7.3/asm/`, builds 1:1 to the original ROM) plus the 1541 drive code, see `v7.3/README.md`
- `ar6.cfg` — ld65 linker configuration
- `Makefile` — Build and verify targets

## Building

Requires the [cc65](https://cc65.github.io/) toolchain (`ca65`, `ld65`).

```
make          # Assemble all banks
make verify   # Assemble and verify output matches the PAL CRT image
make clean    # Remove build artifacts
make help     # Show available targets
```

## File Format

The `.crt` files use the standard VICE/CCS64 cartridge image format:

- 64-byte CRT header (type 1: Action Replay)
- 4 x CHIP packets, each with a 16-byte header + 8KB ROM data
- All banks mapped at `$8000`-`$9FFF`

## Original Hardware

- **Cartridge:** Action Replay Professional V5.0 / V6.0
- **Manufacturer:** Datel Electronics Ltd, 1988-1989
- **Regions:** PAL, NTSC

## Deasemblacja V7.3 i notatki

* [`NOTES.md`](NOTES.md): punkt startowy: układ ROM-u, protokół stacji, sumy CRC kodu stacji dla SD2IEC, wolne miejsce w ROM-ie.
* [`v7.3/`](v7.3/README.md): pełna deasemblacja Action Replay V7.3 (źródła strukturalne, kod stacji 1541) i porównania z V6.0, „V7.0”, „V7.5” i Retro Replay 3.8.

Obrazów ROM nie ma w repozytorium i nie należy ich dodawać.
