# Notatki przekazania: Action Replay i SD2IEC

Punkt startowy dla dalszej pracy nad tym repo (pełna deasemblacja kolejnych wersji AR, zmiany w firmware AR).
Wiedza z wcześniejszej pracy nad zgodnością SD2IEC z AR jest tutaj i w plikach `v7.3/*.md`, bo pamięć projektu
nie przechodzi do nowego projektu.

## Repozytoria

| Repo | Co tam jest |
|------|-------------|
| `NightriderC64/C64ActionReplay` (to repo) | katalog główny: deasemblacja V6.0 PAL (`bank0-3.s`) i łatki CRT V5/V6; `v7.3/`: pełna deasemblacja V7.3 i porównania z innymi wersjami |
| `NightriderC64/sd2iec-thierer` | fork sd2iec (od `thierer/sd2iec`) z obsługą fastloadu AR: `src/fl-ar6.c`, tablice `fl_crc_table` / `fl_exectable` i `drive_magics` w `src/doscmd.c` |

Zasada: **nigdy nie commitujemy obrazów ROM** (`.bin`, nowe `.crt`); repo jest publiczne. Skrypty przyjmują ścieżkę
do obrazu `.crt` albo `.bin` leżącego lokalnie. Wyjątek to istniejące, już śledzone łatki V5/V6 w katalogu głównym.

## Gdzie co jest w `v7.3/`

| Plik | Zawartość |
|------|-----------|
| `README.md` | **najważniejszy**: mapa kodu stacji, sekwencja SAVE turbo, `@S`, WARP, mapa modułów wszystkich 4 banków, polecenia `@` |
| `asm/` | **źródła** w Kick Assemblerze (od 2026-12-02 edytowane ręcznie): `make`, `make verify ROM=...` (1:1 z ROM-em), `make drivecheck` (CRC kodu stacji względem `drive_code.lock`) |
| `spec/bankN.py`, `Makefile.ca65` | archiwum: specyfikacje, z których wygenerowano źródła (ca65), potem przekonwertowane do `asm/` |
| `drive/*.s` | kod stacji 1541 zdeasemblowany pod adresami w stacji, z nazwami procedur DOS 1541 |
| `DIFF-V6.md`, `DIFF-V6-FASTLOAD.md` | V7.3 a V6.0 PAL: moduł po module oraz fastload/fast save instrukcja po instrukcji |
| `DIFF-V70.md`, `DIFF-V75-RR38.md` | „V7.0”/„V7.5” (przeróbki V6 grupy Triumwyrat) i Retro Replay 3.8p/3.8q |
| `tools/` | `upload_crc.py` (sumy CRC kodu stacji tak jak liczy je sd2iec), `diff_v6.py`, `diff_v6_code.py`, `diff_blob.py`, `bytediff.py`, `artrace.py` |

Narzędzia: Java i `KickAss.jar` (Kick Assembler 5.25, nie jest w repo; theweb.dk jest zablokowane w chmurze, plik
trzeba dostać od Marcina). Do `make verify` potrzebny jest lokalny `ARv7.3.bin` (`ROM=ścieżka`).
Archiwum ca65: cc65 nie ma w apt w chmurze, trzeba zbudować z github.com/cc65/cc65 (`make bin`).

## Układ ROM-u (V7.3, V6 podobnie)

32 KB = 4 banki po 8 KB, każdy widoczny w `$8000-$9FFF`; ostatnia strona banku jest też widoczna w I/O-2
(`$DF00-$DFFF`) i stamtąd przełącza się banki. Wywołania między bankami idą przez trampolinę `bank_call`
(bank 0 `$8EA0`, bank 1 `$8C5D`, bank 2 `$8077`, bank 3 `$8856`).

| Bank | Zawartość |
|------|-----------|
| 0 | zamrażanie i menu zamrożenia (backup, restart, ekran, pokes, sprite'y, drukarka), wybór urządzenia, BAD KERNAL |
| 1 | zimny start z fastloadem, polecenia BASIC-a, klawisze F, turbo taśmy, monitor (z M-R/M-W stacji) |
| 2 | **cały dysk**: LOAD/SAVE/VERIFY, wykrywanie stacji, wysyłanie kodu, cały kod stacji 1541 i 1581, wedge `@`, WARP |
| 3 | menu (BACKUP, UTILITIES), FORMAT, NOVA, kopia na taśmę/dysk, `@H`, DISK FILECOPY, WHOLE DISK COPY |

Szczegółowa mapa modułów z adresami: `v7.3/README.md`.

### Wolne miejsce w ROM-ie V7.3

Razem około 1,8 KB (zakresy oznaczone `'zero'` w `spec/bankN.py`, w `asm/` jako `.fill n, $00`). Największe obszary:

* bank 3 `$9CB6-$9FC2` (~780 B, moduł `free`),
* bank 1 `$9D6E-$9EFF` (~400 B, zera za tekstami klawiszy F),
* bank 2 `$9EE5-$9F7F` (155 B, za tablicami deskryptorów),
* bank 1 `$802E-$80AF` (130 B), bank 0 `$9E9E-$9EFF` (98 B), bank 0 `$8E46-$8E9F` (90 B), reszta po kilkanaście bajtów.

Przed użyciem trzeba sprawdzić, czy kod nie czyta tych zer jako danych (np. zerowa tablica w środku modułu).

## Protokół stacji (skrót)

1. **Wykrywanie** (bank 2, `detect`): C64 czyta M-R `$FFFE`. `00` → bez fastloadu (zwykły kernal),
   `$03` → 1581, inaczej M-R `$1801` rozróżnia 1541 i 1571.
2. **1541/1571**: M-W bootstrapu do `$0150` (V7.3: 2×34 B, V6: 2×35 B), potem linia M-E `$0150` z liczbą stron,
   adresem exec, separatorem (`,` = 1541, `$8D` = 1571) i nazwą pliku. Dalszy kod (strona `$0300` i strony
   etapu od `$0400`) idzie już protokołem 2-bitowym (CLK+DATA, para bitów na krok; próbkowanie w bootstrapie
   9/19/35/47 cykli od zbocza).
   * LOAD: exec `$0331` = loader ścieżkowy (komenda `$E0` T = cała ścieżka, `$80` T S = sektor, inna = kod WARP);
     dopasowanie nazwy robi C64 z katalogu. Exec `$0413` = loader łańcuchowy (sektor po sektorze).
   * SAVE: exec `$044F`; liczba bloków, potem strony 256 B ([0] = ile zostało, [1] = rozmiar ostatniego).
     Po ostatniej stronie nie ma handshake'u, od razu CLOSE z kernala: stacja musi od razu potwierdzić ATN
     (inaczej ST=`$83` → ?FILE NOT OPEN). Szczegóły: `v7.3/README.md`, sekcja SAVE.
   * `@S` (M-E `$0300` + `S:nazwa`), `@N` szybki format (exec `$0438`), WHOLE DISK COPY zapis (exec `$0469`).
3. **1581**: M-W kodu do `$0500`, plik otwierany zwykłym DOS-em; LOAD exec `$0500` (loader łańcuchowy), SAVE
   osobny upload i exec (tabela niżej). Ten sam format stron co w SAVE 1541.

## Sumy CRC kodu stacji rozpoznawane przez sd2iec

sd2iec liczy `crc16_update` (avr-libc, start `0xFFFF`) po wszystkich bajtach M-W i przy M-E szuka pary
(CRC, adres exec) w `fl_crc_table` / `fl_exectable` (`src/doscmd.c`). `tools/upload_crc.py` liczy te same sumy z ROM-u.

| Wersja | bootstrap 1541 (`$0150`) | `@S` (`$0300`) | 1581 LOAD (exec `$0500`) | 1581 SAVE |
|--------|--------------------------|----------------|--------------------------|-----------|
| V7.3 | 0x9F5F | 0x82BE | 0xFB5B | 0x6FDC, M-W `$05C6`, exec `$0641` |
| V6.0 PAL, „V7.0”, RR 3.8p/3.8q | 0x2B62 | 0x3C49 (RR: brak `@S`) | 0xA34E | 0x7082, M-W `$059B`, exec `$05F4` |
| „V7.5” | 0x2B62 | 0x3C49 | 0xA34E | **0x4674**, exec `$05F4` |

Stan w sd2iec (2026-12-02): V7.3 w `master` (PR #1); V6/7.0/7.5/RR w PR #2 (gałąź `claude/project-thread-p7kf0s`).
Stare wpisy AR6 1581 (0x4870/0x2925) pochodzą z innej, nieznanej wersji AR.

**Zasada: każda zmiana kodu stacji (także przesunięcie, bo zmieniają się adresy w kodzie) zmienia jego CRC.**
Po zmianie w ROM-ie trzeba policzyć nową sumę (`tools/upload_crc.py`) i dodać wpis do `fl_crc_table` w
sd2iec-thierer, inaczej sd2iec odpowie 98 UNKNOWN DRIVECODE albo fastload się nie włączy. Zmiany tylko po stronie
C64 nie wymagają zmian w sd2iec, o ile protokół i czasy zostają te same.

## Jak sd2iec wybiera tryb 1541 albo 1581

Odpowiedź na M-R `$FFFE` (`handle_memread` w `src/doscmd.c`):

* zamontowany **D64** → `$67 $FE` (wartość jak w ROM-ie 1541): AR używa trybu 1541 (loader ścieżkowy, turbo SAVE,
  `@S`, szybki `@N`, WHOLE DISK COPY),
* **wszystko inne** (katalog FAT, D71, D81) → `$03 $FF`: AR myśli, że to 1581, otwiera plik DOS-em i używa kodu 1581
  (LOAD/SAVE/scratch). D71/D81 dopiero z PR #3; wcześniej dawały `00` (fastload wyłączony).

**Uwaga na plik ROM-u stacji (XR):** gdy w sd2iec ustawiony jest `XR:plik`, M-R z `$8000+` czyta prawdziwy ROM z pliku
i nadpisanie `$FFFE` nie działa. Z ROM-em 1541 AR zawsze wybiera tryb 1541, także dla plików FAT, i ładowanie się
nie udaje. Wyłączenie: `XR` (bez nazwy), potem `XW`; sprawdzenie: `@X?`.

## Co nie jest obsługiwane w sd2iec

* pliki WARP (`,W`): własny 6-bitowy format sektora, nie mieści się w D64 (potrzebny byłby G64),
* nowe procedury 1581 w V7.3 (exec `$0546` odczyt ścieżek, `$061E` zapis ścieżek): AR ich nie używa,
* funkcje monitora działające na pamięci stacji.

## Sprzęt testowy

Prawdziwy cartridge AR 7.3; SD2IEC z ATmega1284P, płytka M1284P-SW2 (build sd2iec: `config-sw2`); AR uruchamiany też na
Ultimate64. Zmierzone na V7.3 + sd2iec: LOAD 197 bloków 6,7 s, SAVE 68 bloków 3,8 s (tryb 1581, FAT).
