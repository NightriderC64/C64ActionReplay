# Action Replay „V7.0” (obraz `actionr7h.crt`) a V6.0 PAL i V7.3

Porównanie obrazu opisanego w nagłówku CRT jako „Action Replay 7 Hacked”. ROM-u nie ma w repozytorium.
Konwersja CRT → 32 KB `.bin`: nagłówek 64 B, potem 4 pakiety `CHIP` po 8 KB (banki 0–3, `$8000`), sklejone po kolei
(`tools/romload.py` robi to samo, więc wszystkie skrypty przyjmują bezpośrednio `.crt` albo `.bin`).

```
python3 tools/diff_v6.py   AR7.0.bin ARv7.3.bin                               # moduły 7.3 a 7.0
python3 tools/diff_v6.py   ../Action_Replay_V6.0_6.0_1989_PAL.crt AR7.0.bin   # 7.0 a V6
python3 tools/upload_crc.py ../Action_Replay_V6.0_6.0_1989_PAL.crt AR7.0.bin ARv7.3.bin
```

## Najważniejsze

* **To nie jest osobna wersja Datela, tylko przerobiony V6.0 PAL.** Bajt w bajt z V6 różni się tylko
  109 B w banku 0, 71 B w banku 1, 527 B w banku 3 (głównie napisy) i jeden blok w banku 2. Układ kodu i adresy są
  te same co w V6 (w porównaniu z 7.3 wszystkie przesunięcia są dokładnie takie jak dla V6).
* Napisy: „ACTION CARTRIDGE PLUS MK 7.0 / TRIUMWYRAT STUDIO 1990.04.”, „FASTLOAD / TOOLKIT SYSTEM '90”,
  „ACTION CART. V7.0”. Nota o prawach autorskich Datela (bank 3) wyzerowana.
* **Bank 2 (dysk) to hybryda:** strona C64, bootstrap 1541, kod 1581 i SAVE są z V6.0, ale strony kodu
  stacji 1541 wysyłane protokołem 2-bitowym (strona `$0300`, loader ścieżkowy `$0331`, loader łańcuchowy/WARP)
  są **identyczne z 7.3** (jedyna różnica: 2 bajty w trzeciej stronie WARP, adres procedury 1581 `$0547` jak w V6
  zamiast `$0572` z 7.3, czyli poprawnie dopasowane do kodu 1581 z V6).

## Wnioski dla SD2IEC

Sumy kontrolne i adresy, które widzi stacja, są **dokładnie takie jak w V6.0 PAL**:

| | V6.0 PAL | **7.0** | 7.3 |
|---|---|---|---|
| bootstrap 1541 (M-W `$0150`) | 2×35 B, CRC 0x2B62 | **2×35 B, 0x2B62** | 2×34 B, 0x9F5F |
| @S scratch (M-W `$0300`) | 5×35 B, 0x3C49 | **0x3C49** | 5×34 B, 0x82BE |
| 1581 LOAD (M-W `$0500`, M-E `$0500`) | 9×35 B, 0xA34E | **0xA34E** | 9×34 B, 0xFB5B |
| 1581 SAVE (M-W `$059B`) | 12×35 B, 0x7082, M-E `$05F4` | **0x7082, `$05F4`** | 12×34 B, 0x6FDC, `$0641` |
| loader ścieżkowy 1541 (2 strony, exec `$0331`) | kod V6 | **kod 7.3** | kod 7.3 |
| turbo SAVE 1541 (exec `$044F`) | ten sam we wszystkich trzech | | |
| strona C64: odbiór/nadawanie, wykrywanie (`$FFFE`, `$1801`) | V6 | **V6 (bez zmian)** | protokół ten sam |

* Firmware z `master` (tylko sumy 7.3) **nie rozpozna** tego AR: bootstrap 0x2B62 nie jest w `fl_crc_table`.
* Firmware z obsługą AR6 (gałąź `claude/project-thread-p7kf0s` w sd2iec-thierer, wpisy 0x2B62 / 0x3C49 / 0xA34E /
  0x7082 i M-E `$05F4`) obsługuje go w całości. Loader ścieżkowy w 7.0 to dokładnie kod 7.3, na którym
  oparty jest handler `load_ar7_1541`, więc pasuje nawet lepiej niż do oryginalnego V6.
* Nic nowego do zrobienia w sd2iec dla tej wersji, poza scaleniem obsługi AR6 do `master`.

„V7.5” i Retro Replay 3.8p/3.8q: `DIFF-V75-RR38.md`.

## Zmiany względem V6.0 PAL

### Bank 2 (dysk)

| Adres | Zmiana |
|---|---|
| `$93CD-$98CC` | strony kodu stacji 1541 zastąpione kodem z 7.3 (opis różnic V6→7.3: `DIFF-V6-FASTLOAD.md`, loader ścieżkowy). Dalsze bloki (kod `$0438`, 1581, `loader_prg`, `dir_list`, tablice) przesunięte o −27 B (−12 B dla WARP), treść jak w V6 |
| `$883B`, `$8920`, `$8970`, `$8119`, bank 3 `$9D7D-$9D89` | tylko nowe adresy przesuniętych bloków (WARP `$96C0`, tablice `$9E75`/`$9E9F`, `dir_list` `$9E09`) |
| `$83A6` (`warp_rx`, błąd odczytu) | V6: `TXA / ORA $90 / STA $90` (ST |= 3). 7.0: `LDA #$1B / STA $D011` – włącza ekran, ale **nie ustawia błędu w ST** |
| `$8B34-$8B52` (`confirm`) | pytanie „ARE YOU SURE?” w trybie bezpośrednim wyNOPowane, polecenia @ (np. @N) wykonują się bez potwierdzenia. 7.3 tego nie zmienia |
| `$9FFE` | `$00` → `$9F` (bajt za napisem `LOADER` na końcu banku; to samo w banku 3) |

### Bank 0 (zamrażanie, menu)

* Ekran startowy: `F7*INSTALL` → `F7*TOOLKIT/FASTLOAD`, zamienione F3/F7 (`$86C6`, `$86D2`, `$87A9`), łatka `$80E0`
  wywołuje dodatkowo `$85CD`/`$864F` (nowy napis). `$81BA`: `LDA #$BD` → `#$00`.
* Menu zamrożenia: w napisie zamiast „ACTION REPLAY V6.0 PROFESSIONAL (C) DATEL ELECTRONICS 1989” jest
  „ACTION CARTRIDGE PLUS MK 7.0 TRIUMWYRAT STUDIO 1990.04.” Menu (POKEFINDER, EDIT SCREEN, klawisz Z) jak w V6.
* Edytor obrazków: napisy COL→I, STANDRD→HIRES, WIPE→CLR!, OOPS→UNDO, ramka `^^^^^^` → znaki graficzne.

### Bank 1 (fastload, toolkit, monitor)

* `FASTLOAD V6.0 (C) DATEL 1989` → `FASTLOAD / TOOLKIT SYSTEM '90`.
* Klawisze funkcyjne: zmienione teksty (`$892C`), klawisz z kodem `$8C` zamiast `$8A` (V6: `INC $D020`) skacze do
  nowego kodu `$9ECB`, który kopiuje do `$0334` `LDA #$06 / STA $DE00 / JMP $FCE2`: wyłączenie kartridża i reset.
  `$883A` `BCS`→`BNE`, `$8880` `STX $8C`→`$8A`.
* Polecenie toolkitu `ZAP` przemianowane na `CBM` (`$85F1`, tablica słów kluczowych; kod bez zmian).

### Bank 3 (menu narzędzi, kopie)

* `REPLAY V6.` → `CART. V7.0`; w miejscu spacji napisy „NOW ON ENHANCEMENT DISK” i „NOVA TRANSFER TO DISK”, ale
  bez kodu (funkcja NOVA jest dopiero w 7.3), `OUTPUT` → `TARGET` w kopiowaniu plików.
* Ekran noty o prawach autorskich (`$9DB0-$9F79`, kod i tekst) wyzerowany.

## Porównanie z 7.3 (moduły)

Wynik `diff_v6.py AR7.0.bin ARv7.3.bin` jest praktycznie taki sam jak dla V6 (`DIFF-V6.md`), z jednym wyjątkiem:
w banku 2 moduł `drv_pages` (`$93C2`) jest w 100% identyczny z 7.3. Wszystko, co 7.3 dodaje lub usuwa względem V6
(NOVA, MODIFY TEXT, BAD KERNAL, nowy turbo taśmy, bloki M-W 34 B, nowy kod 1581, brak POKEFINDER/EDIT SCREEN),
dotyczy 7.0 tak samo jak V6.
