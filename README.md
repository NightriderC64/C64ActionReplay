# C64 Action Replay - Fastload Boot Patch

Modified Commodore 64 Action Replay cartridge images that skip the copyright notice and menu screen on cold boot, jumping straight to fastload installation.

## Cartridge Images

| File | Version | Region | Notes |
|------|---------|--------|-------|
| `Action_Replay_V6.0_6.0_1989_PAL.crt` | V6.0 (1989) | PAL | For European/Australian C64s |
| `Action_Replay_V5.0_5.0_1988_NTSC.crt` | V5.0 (1988) | NTSC | For North American C64s |

Both images carry the same 3-byte patch. The menu dispatch code is byte-identical between the two versions — only the video timing and version strings differ.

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
