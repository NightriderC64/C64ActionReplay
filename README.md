# C64 Action Replay V6.0 - Fastload Boot Patch

Modified Commodore 64 Action Replay Professional V6.0 (1989, PAL) cartridge image that skips the copyright notice and menu screen on cold boot, jumping straight to fastload installation.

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

## File Format

The `.crt` file uses the standard VICE/CCS64 cartridge image format:

- 64-byte CRT header (type 1: Action Replay)
- 16-byte CHIP packet header
- 32KB ROM data mapped at `$8000`

## Original Hardware

- **Cartridge:** Action Replay Professional V6.0
- **Manufacturer:** Datel Electronics Ltd, 1989
- **Region:** PAL
