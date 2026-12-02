# Action Replay V7.3 (PAL): deasemblacja

Źródło: zrzut ROM-u z cartridge'a Marcina (`ARv7.3.bin`, 32 KB, 4 banki po 8 KB, w każdym banku `$8000-$9FFF`).
Ekran tytułowy: „ACTION REPLAY V7.3 PROFESSIONAL, DISTRIBUTED BY ATRAX 1991”, fastload „FASTLOAD 20 X (C) DATEL 1990”.

## Pliki

| Plik | Opis |
|------|------|
| `asm/` | **źródła** (Kick Assembler): `ar73.asm` buduje cały ROM, `bankN.asm` i `bankN/*.asm` to moduły z nazwanymi funkcjami (opis niżej); budują się 1:1 do ROM-u |
| `Makefile` | `make` buduje `build/ar73.bin` i `build/bank0..3.bin`, `make verify ROM=...` porównuje z oryginałem, `make drivecheck` pilnuje kodu stacji |
| `drive_code.lock`, `tools/drive_check.py` | sumy CRC kodu stacji wysyłanego przez ROM (sd2iec), opis niżej |
| `spec/`, `Makefile.ca65`, `verify.py`, `tools/gen_src.py` | **archiwum**: specyfikacje adnotacji i generator, z których powstały źródła (ca65), przekonwertowane raz przez `tools/ca65_to_kick.py` |
| `drive/*.s` | kod stacji 1541 zdeasemblowany pod adresami, pod którymi działa w stacji, z nazwami procedur DOS 1541 (901229-05) |
| `drive/gen.py` | wycina bloki kodu stacji z ROM-u i generuje pliki `drive/*.info` |
| `DIFF-V6-FASTLOAD.md`, `tools/diff_v6_code.py` | fastload i fast save względem V6.0 PAL instrukcja po instrukcji, sumy CRC dla SD2IEC |
| `DIFF-V6.md`, `tools/diff_v6.py` | różnice względem V6.0 PAL moduł po module |

Sam obraz ROM-u (`ARv7.3.bin`) i wycięte bloki `drive/*.bin` nie są w repo (`.gitignore` pomija `*.bin`).

## Budowanie (Kick Assembler)

Potrzebne: Java i `KickAss.jar` (Kick Assembler 5.x, sprawdzone na 5.25; nie jest w repo).

```
make KICKASS=/ścieżka/KickAss.jar                      # build/ar73.bin (32 KB) i build/bank0..3.bin
make verify KICKASS=... ROM=/ścieżka/ARv7.3.bin         # porównanie 1:1 z oryginałem, bank po banku
make drivecheck KICKASS=...                             # czy zmienił się kod stacji
make reloctest KICKASS=...                              # test przesuwalności (brak stałych adresów ROM)
```

Bez `make`: `java -jar KickAss.jar asm/ar73.asm -odir build`, potem
`python3 tools/verify_rom.py build/ar73.bin ARv7.3.bin` i `python3 tools/drive_check.py build/ar73.bin`.
W IDE (np. VS Code z rozszerzeniem Kick Assemblera) jako plik główny ustawia się `asm/ar73.asm`.

Układ źródeł:

* `asm/ar73.asm`: segmenty `Bank0..Bank3` (każdy `$8000-$9FFF`, wypełniany zerami do 8 KB) i plik `ar73.bin`
  sklejony z nich przez `.segmentout`. Na nim później można oprzeć warianty pod inne kartridże.
* Każdy plik banku zaczyna się od `.filenamespace bankN`, więc etykiety banków się nie gryzą (np. `bank_call` jest
  w każdym banku). Symbole C64 z `asm/symbols.asm` są globalne.
* Kod kopiowany do RAM-u przed uruchomieniem jest w blokach `.pseudopc $adres { ... }`; etykiety z wnętrza są
  widoczne na zewnątrz i mają adresy w RAM-ie, a etykieta `rom_XXXX` przed blokiem to jego adres w ROM-ie.
* Komentarz `// 88C4` na końcu linii to adres instrukcji w oryginalnym ROM-ie (po zmianach przestaje się zgadzać).
* `lda.abs $0024,y` to wymuszony tryb absolutny tam, gdzie oryginał nie używa strony zerowej (ca65: `a:`).
* Teksty są w `.text` z `.encoding "ascii"` (wielkie litery, ASCII = PETSCII).

### Przesuwalność kodu (`make reloctest`)

Kod nie ma już stałych adresów w ROM-ie: każdy argument i każde `.word` wskazujące na `$8000-$9FFF` albo na stronę
I/O-2 jest etykietą, więc kod można przesuwać, wycinać i dopisywać. Zasady:

* Strona I/O-2: ostatnia strona ROM-u (`$9F00-$9FFF`) jest widoczna też pod `$DF00`; adres w I/O-2 pisze się
  `etykieta+IO2`. W trybie ultimax (zamrożenie) bank jest też pod `$E000-$FFFF`: `etykieta+ULTIMAX`
  (np. wektory NMI/IRQ `freeze_nmi+ULTIMAX`).
* Miejsca, które muszą leżeć pod stałym adresem (strona I/O-2, `$9FED`, wektory na końcu banku), mają makro
  `pin(adres)`: przesunięcie kończy się błędem asemblacji.
* RAM kartridża ma stałe adresy z nazwami w `asm/symbols.asm` (`CRAM`, `cram_color`, `cram_io2`, `cram_cfg`...),
  tak samo `AR_CTRL` (`$DE00`) i `ROML_DUMMY` (odczyt w obszarze ROM-u tylko dla opóźnienia).
* Wywołania między bankami: `jsr bank_call+n` i `.word bankN.etykieta`; `bank_call` wylicza bank z młodszego
  bajtu adresu (`sbc #<bank_call`), `.errorif` pilnuje, żeby się mieścił.
* Program LOADER (SAVE LOADER) jest składany z sektorów po 254 bajty z tablicy w banku 3; asercje w
  `bank2/loader_prg.asm` pilnują, żeby `dir_list`, `std_load` i `warp_rx_sector` mieściły się w swoich sektorach.

`tools/reloc_check.py` buduje ROM drugi raz z `-define RELOC_TEST` (bank n zaczyna się od `$8000+(n+1)*$0111`)
i porównuje oba zrzuty bajtów: każdy adres w ROM-ie musi się przesunąć razem z kodem, poza nazwanymi stałymi
adresami kartridża. Stan: 1604 przesunięte odwołania, 45 stałych, 0 błędów. `make reloctest WARNINGS=1` pokazuje
też możliwe wskaźniki ukryte w danych i parach `lda #$xx` (82 pozycje, przejrzane ręcznie: kody klawiszy, teksty,
tablice monitora, kod stacji). Literały, które nie są adresami (kody klawiszy, czasy, flagi), nie dają się
odróżnić automatycznie.

## Kontrola kodu stacji (`make drivecheck`)

`tools/drive_check.py` czyta tablice wysyłania kodu z banku 2 zbudowanego obrazu i liczy:

* dla bloków M-W (bootstrapy 1541, `@S`, kod 1581) sumę CRC dokładnie tak, jak sd2iec (`fl_crc_table`),
* dla strony `$0300` i etapów wysyłanych protokołem 2-bitowym (loader, SAVE, WARP, `@N`, kopiowanie) sumę CRC
  pierwszych `len` bajtów (sd2iec ich nie sumuje, tylko emuluje, więc zmiana tam psuje zgodność tak samo).

Wynik porównuje z `drive_code.lock`. Różnica kończy się błędem i listą zmienionych pozycji: trzeba wtedy
zaktualizować fork sd2iec, a potem `python3 tools/drive_check.py build/ar73.bin --update` i zapisać nowy lock.
Samo przesunięcie kodu stacji w ROM-ie (inny adres, te same bajty) nie jest zmianą. `len` w locku można ręcznie
zmniejszyć do części, która naprawdę jest kodem stacji (etap jest wysyłany całymi stronami, a reszta strony to
kod C64). Loader WARP (3 strony z `$96B5`, wysyłane przez loader ścieżkowy) jest sprawdzany tylko w pierwszej
stronie (etap `Y=$1E`).

Archiwum (ca65): `make -f Makefile.ca65 src` odtwarza stare źródła `src/` ze specyfikacji (potrzebny `ARv7.3.bin`),
kod stacji: `python3 drive/gen.py ARv7.3.bin`, potem `da65 -i drive/X.info -o drive/X.s drive/X.bin`.

## Mapa kodu stacji (bank 2)

Wysyłanie kodu: `ar_upload` (`$88FF`). X wybiera bootstrap z tabeli `$9E96` (7 bajtów: źródło, adres M-W,
adres M-E, liczba bloków po 34 B), Y wybiera etap z tabeli `$9EC0` (5 bajtów: źródło, liczba stron, adres exec).
Bootstrap idzie przez M-W, potem linia M-E (`$0150`, liczba stron, exec, separator, nazwa, `$A0`), potem
protokołem 2-bitowym strona `$0300` (zawsze z `$93C2`) i strony etapu do `$0400..`.

| ROM | Uruchamiany w stacji | Co to jest | Plik |
|-----|----------------------|------------|------|
| `$8A2F` (67 B, wysyłane 68) | `$0150` | bootstrap 1541 (CRC 0x9F5F) | `drive/boot0150.s` |
| `$93C2` | `$0300` | wspólna strona: odbiór kolejnych stron, `JMP ($0206)`, pętla komend loadera, nadawanie bajtu | `drive/page0300.s` |
| `$94C1` (Y=0) | `$0400-$05F3`, exec `$0331` | LOAD: loader ścieżkowy (`$E0` = cała ścieżka, `$80` = sektor) | `drive/load0400.s` |
| `$8E41` (Y=5) | `$0400-$04FC`, exec `$044F` | SAVE turbo | `drive/save0400.s` |
| `$96B5` (Y=$1E) | `$0400`, exec `$0413` | loader łańcuchowy (sektor po sektorze), 1 strona | `drive/warpload0400.s` |
| `$96B5` (3 strony) | `$0400`, exec `$0400` | loader WARP | `drive/warpload0400.s` |
| `$9115` (Y=$0F) | `$0400`, exec `$0400` | SAVE WARP (`,W`) | `drive/warpsave0400.s` |
| `$9294` (X=$15) | `$0300` | `@S`: szybkie kasowanie (CRC $82BE) | `drive/scratch0300.s` |
| `$998A`, `$9A50`, `$9BC4` | | 1581 (bootstrap, load, save) i szybki format `@N`; jeszcze nieprzeanalizowane | |

Strona druga ładowana przy SAVE (`$8F41..`) to już kod C64 i w stacji służy tylko jako bufor `$0500`.

Porównanie z V6.0 PAL: kod stacji SAVE, WARP SAVE i `@S` jest identyczny bajt w bajt. Strona `$0300` i loader WARP różnią się
tylko adresami (przesunięcie tablic), loader ścieżkowy jest nieco zmieniony, bootstrap ma 68 zamiast 70 bajtów.
Logika SAVE po stronie C64 jest taka sama jak w V6, przesunięta; w 7.3 doszło wywołanie procedury ekranu w innym banku
(`$8F87`/`$8F91`) przed transferem i po nim.

### Sztuczka z separatorem (1541/1571)

Separator z linii M-E jest zapisywany pod `$03A7`, czyli w miejsce opkodu instrukcji `STA $1801`. Przecinek `$2C`
zamienia ją w `BIT $1801` (1541: nic nie robi), `$8D` zostawia `STA $1801` (1571: przełączanie 1/2 MHz, bit 5).
`BIT $03A7` (bit 7) mówi potem kodowi, czy to 1571 (wtedy skoki do ROM-u 1571 `$99B5`, `$9774`).

## SAVE turbo: pełna sekwencja

Po stronie C64 (bank 2): `ar_save_entry` `$8C45` → `ar_save_turbo` `$8CE6`.

1. Nazwa z `@` na początku: najpierw `S:` (kasowanie) przez zwykły kanał 15, potem zapis.
2. `$8D25`: OPEN SA 1 z nazwą przez kernal `$F3D5` (LISTEN, `$F1`, nazwa, UNLISTEN). Błąd → ST=`$85`.
3. `$8D34`: LISTEN, SECOND `$61`, wysyłane są 2 bajty (A = zwykle 0, X = pozostałość z rejestru), UNLISTEN.
   Stacja ich nie zapisuje (trafiają do bufora kanału, który turbo pomija). Adres startowy jedzie w strumieniu turbo.
4. `$8DE2`: upload kodu (X=0, Y=5 → exec `$044F`), wyliczenie liczby bloków (`$8DA2`): `$0200`=liczba bloków,
   `$0201`=rozmiar ostatniego bloku, `$0202/3`=adres startowy.
5. `$8D68`: wysłanie liczby bloków (1 bajt). Odczekanie 256×5 cykli (~1,3 ms), potem `BIT $DD00`:
   CLK zwolniony → **FULL** (`$8F4E`: ST=`$55`).
6. `$8D77..$8D93`: pętla bloków. Każda strona 256 B: [0] = ile bloków zostało po tym (0 = ostatni),
   [1] = rozmiar ostatniego bloku, potem dane (pierwszy blok: [2..3] = adres startowy). `ar_send_page` czeka na
   zwolniony CLK przed każdą stroną.
7. Po ostatniej stronie **nie ma żadnego handshake'u**: `$8D95` → `$8F75` ST=0 → `$8728` przywrócenie stanu
   (czeka na raster `$FC`, 0–20 ms) → powrót do `$8C8B`.
8. `$8C8B`: kernal `$F642` = CLOSE: LISTEN dev, SECOND `$E1`, UNLISTEN.
9. ST=`$55` → „FULL: <A> TRY AGAIN <B> QUIT”. ST bit 7 ustawiony → powrót z C=1, A = ST & `$7F` (błąd BASIC-a).
   W trybie bezpośrednim przy ST≠0 drukowany jest kanał błędów.

Po stronie stacji (`drive/save0400.s`):

* `$044F`: `$82`=`$83`=1 (kanał/SA 1), odbiór liczby bloków. Jeśli wolnych bloków < 256 (`$02FC`=0) i
  liczba−1 ≥ `$02FA` → `STY $1800` (CLK i DATA zwolnione) i `JMP $EB4B` (ponowna inicjalizacja DOS, komunikat 73,
  otwarty plik przepada). Inaczej CLK zostaje w stanie niskim.
* Kopiuje procedurę zapisu sektora z ROM (`$F575..`) do `$0300` (z `RTS` zamiast powrotu do pętli zadań) i odbiornik
  z `$0162..` do `$0600`.
* Pierwszy T/S bierze z bufora, który przydzielił OPEN (`getact`, `$06,X`), uruchamia zadanie `$E0` (kod `$0400`
  w pętli zadań, ścieżka po ścieżce). Na każdy blok: odbiór do `$0500`, link (`nxtts` albo `00,rozmiar−1`), zapis,
  `INC $B6` (licznik bloków kanału).
* Koniec (`$04E6`): kopiuje 9 bajtów do `$0201` i skacze tam: `JSR clsdir` (`$DBA5`, wpis w katalogu), `JSR mapout`
  (`$EEF4`, BAM), `JMP frechn` (`$D227`, zwolnienie kanału SA 1). Stacja sama zamyka plik, CLOSE `$E1` z C64 trafia
  w już zamknięty kanał.
* Błąd zadania (≥2) → `cmder2` (`$E60A`), komunikat błędu z T/S.

### Skąd „?FILE NOT OPEN”

Błąd BASIC-a nr 3 = FILE NOT OPEN, czyli ST=`$83`. Tak wychodzi, gdy stacja nie odpowie na ATN w CLOSE po zapisie:

* LISTEN (`$ED0C` → `$ED36`): ATN i CLK w stan niski, 1 ms czekania, sprawdzenie DATA (`$ED40`). DATA nie jest niskie
  → ST |= `$80` (device not present) i ATN jest od razu zwalniany (`$EDAD` → `$EE03`).
* SECOND `$E1` idzie już **bez ATN**, nikt go nie potwierdza w ciągu 1 ms → ST |= `$03` (`$EDB0`).
* Razem `$83` → A=3 → ?FILE NOT OPEN.

Prawdziwa 1541 ma sprzętowe potwierdzenie ATN (bramka XOR na DATA), więc nawet gdy jeszcze zapisuje ostatnie sektory,
katalog i BAM, DATA idzie w dół natychmiast. Kernal czeka potem na zwolnienie DATA **bez limitu czasu** (`$ED5A`).
Emulacja musi więc ściągnąć DATA w ciągu ~1 ms od ATN, najprościej od razu po ostatnim bajcie ostatniej strony
(C64 nie patrzy na magistralę aż do swojego ATN), i zwolnić je dopiero w zwykłej obsłudze ATN.

## Szybkie kasowanie `@S` (CRC $82BE)

Linia: `M-E 00 03 "S:nazwa" $A0`. Kod (`drive/scratch0300.s`) robi to co DOS (`parse`, `ffst`/`ffre`), ale dla plików
o typie `& $0F == $0A` (pliki WARP) nie idzie po łańcuchu sektorów, tylko zwalnia w BAM wyliczone pozycje:
od T/S z wpisu katalogu, sektor +2, po przekroczeniu liczby sektorów przejście na nieparzyste/następną ścieżkę,
z pominięciem ścieżki 18, tyle bloków, ile w polu `$1C` wpisu. Inne pliki: skok do zwykłego kasowania DOS (`$C835`).
Koniec przez `sc30` (`01, FILES SCRATCHED`).

## WARP

* Zapis: nazwa kończąca się na `,W` → `$BF`=`$F0` (240 bajtów na blok zamiast 254). Kod stacji `$9115` szuka ciągłego
  obszaru wolnych bloków (przeplot 2, ścieżki po kolei, bez 18), zajmuje je w BAM, tworzy wpis katalogu typu `$CA`
  (zablokowany, typ `$0A`) i zapisuje sektory we własnym formacie.
* Odczyt: C64 (`$880F`) dla pliku typu `$0A` wysyła komendę `$F0` + 2 parametry (liczba bloków), na co loader
  ścieżkowy (`$05A3`) przyjmuje 3 kolejne strony do `$0400` i skacze do `$0400` → `$0456`.
* Format sektora WARP: zwykły nagłówek, potem 320 bajtów na dysku, każdy dekodowany jedną tablicą (`$04E4+X`,
  przeplecioną z kodem) na wartość 6-bitową, z sumą kontrolną XOR. 320 × 6 bitów = 240 bajtów danych. Wartości idą
  do C64 po 3 pary bitów. Na końcu (licznik = 0 albo błąd) stacja robi `JMP $EB4B` (reinit DOS).
* Wniosek dla SD2IEC: zawartość sektorów WARP nie mieści się w zwykłym D64 (to nie są standardowe bloki GCR),
  potrzebny byłby G64 albo własna reprezentacja.

## Źródła strukturalne (`asm/`)

Źródła powstały z plików adnotacji `spec/bankN.py` (moduły, etykiety, opisy, zakresy danych, kod kopiowany do RAM)
przez `tools/gen_src.py` (ca65), który śledził kod od punktów wejścia (też przez trampolinę `bank_call` i procedury
z tekstem po JSR), a potem zostały raz przekonwertowane do Kick Assemblera (`tools/ca65_to_kick.py`).
**Od tej pory edytuje się `asm/`**; spec i generator zostają jako archiwum i nie są już aktualizowane.

Stan: **wszystkie cztery banki są w `asm/`** (bank 0: 23 moduły, bank 1: 18, bank 2: 27, bank 3: 24).
Najdokładniej opisane są części dyskowe (bank 2 w całości, menu dyskowe, kopiowanie i `@H` w banku 3, polecenia
BASIC-a i dyskowe polecenia monitora w banku 1). W banku 0 (zamrażanie i menu zamrożenia) i w częściach taśmowych
nazwane są główne funkcje i moduły; dużo kodu banku 0 jest kopiowane do RAM-u albo modyfikowane w locie i nie ma
jeszcze bloków RELOC.

Wywołania między bankami (`JSR bank_call+n` / `.word adres`) mają w komentarzu bank docelowy i nazwę z jego specu.

### Bank 0: moduły (zamrażanie i menu zamrożenia)

| Moduł | ROM | Zawartość |
|-------|-----|-----------|
| `cart_header`, `jumptab` | `$8000-$805F` | nagłówek CBM80, tablica skoków banku 0 |
| `startup` | `$8060-$8186` | reset, menu startowe: F1 CONFIGURE MEMORY, F3 NORMAL RESET, F5 UTILITIES, F7 INSTALL FASTLOAD |
| `ram_code` | `$8187-$8383` | konfiguracja pamięci, kod uruchamiany z RAM-u |
| `restart` | `$8384-$848C` | F1 BACKUP / F3 RESTART, odtworzenie zamrożonego programu |
| `menu` | `$848D-$87EB` | ekran menu zamrożenia, teksty, klawisze `menu_keys` i obsługa `menu_handlers` (wejście przez RTI) |
| `helpers` | `$87EC-$88F5` | klawiatura, zamiana ekranu, usługi banku 0 |
| `ram_ops` | `$88F6-$8C36` | kopiowanie/pakowanie pamięci (jeszcze nie przeanalizowane) |
| `freeze` | `$8C37-$8E9F` | zapis stanu przy zamrożeniu: strona zerowa, stos, CPU, CIA, VIC |
| `bank_call` | `$8EA0-$8EFF` | trampolina wywołań między bankami |
| `backup_stub` | `$8F00-$8FF0` | `10 SYS2061` i kod startowy zapisywany z kopią (`$0801`) |
| `linker_killer`, `params`, `picsave`, `prtdump`, `pokes`, `sprites`, `modtext` | `$8FF1-$9CAB` | L, K, P, S, H, E, V, T z menu zamrożenia |
| `fileio`, `device` | `$99B1-$9BC1`, `$9CAC-$9DE7` | FILENAME PLEASE, wybór urządzenia (taśma wolna/turbo, dysk 8/9), BAD KERNAL |
| `screen`, `io2` | `$9DE8-$9FFF` | zapis/odtwarzanie ekranu, „ACTREP40”, kod w I/O-2 |

### Bank 1: moduły (fastload, polecenia BASIC-a, monitor)

| Moduł | ROM | Zawartość |
|-------|-----|-----------|
| `cart_header`, `jumptab`, `stubs` | `$8000-$80E8` | nagłówek, tablica skoków (m.in. `jt_block_read`/`jt_block_write` dla `@H`) |
| `init` | `$80E9-$81E6` | zimny start z fastloadem („FASTLOAD 20 X”), NMI |
| `basic_cmds`, `basic_tab`, `basic_cmds2` | `$81E7-$87F4` | polecenia: `/` `%` `^` `\` `@` `&` `$`, OLD, DELETE, LINESAVE, MERGE, AUTO, MONITOR, APPEND, COPY, BOOT, ZAP, BACKUP, PLIST, SLIST, ON, OFF |
| `fkeys`, `iec` | `$87F5-$89EB` | klawisze funkcyjne, wczytywanie linii, TALK/LISTEN, kanał błędów |
| `tape`, `bank_call` | `$89EC-$8CAF` | turbo taśma, trampolina |
| `monitor` | `$8CB0-$9546` | monitor: pętla poleceń i polecenia X M R L F C H T G D : ; P S V N I , B |
| `mon_asm` | `$9547-$9908` | disasembler i asembler |
| `mon_drive` | `$9909-$9B62` | dostęp do pamięci stacji (M-R/M-W), odczyt/zapis bloków (B-P, U1/U2) |
| `mon_cmds`, `misc`, `io2` | `$9B63-$9FFF` | tablica poleceń monitora, domyślne teksty klawiszy F, kod w I/O-2 |

### Bank 2: moduły

| Moduł | ROM | Zawartość |
|-------|-----|-----------|
| `header` | `$8000-$80ED` | nagłówek CBM80, NMI w czasie transferu, wypisywanie adresu końca, `bank_call`, `listen_cmd` |
| `jumptab` | `$80EE-$8123` | tablica skoków banku 2 (LOAD, SAVE, VERIFY, wedge, katalog, status, SAVE LOADER) |
| `std_rx` | `$8124-$8238` | odbiór dla loadera łańcuchowego (kod w `$0100`), `rx_byte`, `bus_init` |
| `turbo_tx` | `$8239-$829B` | nadawanie bajtu/strony protokołem 2-bitowym |
| `dos_status` | `$829C-$82FF` | kanał błędów, DEVICE NOT PRESENT |
| `warp_rx` | `$8300-$8407` | odbiór sektorów WARP |
| `track_rx` | `$8408-$864C` | loader ścieżkowy po stronie C64: odbiór ścieżek, składanie łańcucha sektorów |
| `load_entry` | `$864D-$8697` | wejście LOAD/VERIFY |
| `enter_leave` | `$8698-$8786` | zapis/odtworzenie stanu maszyny (`dsk_enter`, `dsk_leave`) |
| `load_main` | `$8787-$8859` | główna procedura LOAD: wyszukiwanie w katalogu, wybór loadera |
| `dirmatch` | `$885A-$88C3` | porównywanie nazw z wpisami katalogu (w `$013F`) |
| `upload` | `$88C4-$89D0` | M-W/M-E/M-R i wysyłanie kodu do stacji |
| `detect` | `$89D1-$8A2E` | wykrywanie stacji (`$1F`: `$80` 1581, `$40` 1571, `$20` 1541) |
| `drv_boot` | `$8A2F-$8A71` | bootstrap 1541 (kod stacji) |
| `filename` | `$8A72-$8B32` | przygotowanie nazwy pliku |
| `wedge` | `$8B33-$8C44` | polecenia `@` |
| `save` | `$8C45-$8E40` | SAVE po stronie C64 |
| `drv_save` | `$8E41-$8F3D` | SAVE turbo (kod stacji) |
| `warp_save` | `$8F3E-$9114` | SAVE WARP po stronie C64 (kodowanie 6-bitowe) |
| `drv_wsave` | `$9115-$931E` | WARP save + `@S` (kod stacji) |
| `save_loader` | `$931F-$93C1` | SAVE LOADER (menu dysku F7) i kod sektora startowego T18 S6 |
| `drv_pages` | `$93C2-$9989` | kod stacji: strona `$0300`, loader ścieżkowy, loader WARP/łańcuchowy |
| `drv_1581` | `$998A-$9D5C` | kod stacji 1581 i szybki format `@N` (1541, exec `$0438`) |
| `loader_prg` | `$9D5D-$9E23` | program LOADER zapisywany na dysk (`$0801`) |
| `dir_list` | `$9E24-$9E95` | wyświetlanie katalogu (`@$`) |
| `tables` | `$9E96-$9F7F` | deskryptory wysyłania kodu stacji |
| `io2` | `$9F80-$9FFF` | procedury widoczne jako `$DF80-$DFFF`, przełączanie banków |

### Bank 3: moduły

| Moduł | ROM | Zawartość |
|-------|-----|-----------|
| `cart_header`, `jumptab` | `$8000-$803B` | nagłówek CBM80, tablica skoków banku 3 |
| `stubs` | `$803C-$8066` | NMI (RUN/STOP+RESTORE wraca do menu zamrożenia w banku 1), wywołania SAVE z banku 2 |
| `format` | `$8067-$80E6` | F5 FORMAT: DISK NAME, ID NUMBER, `N:` przez wedge banku 2; wysyłanie polecenia i status |
| `ram_init` | `$80E7-$8119` | wektory kernala i zerowanie RAM systemowego |
| `print` | `$811A-$8152` | `print_inline`/`print_at`: tekst po JSR, koniec na bajcie z bitem 7 albo 0 |
| `menus` | `$8153-$826D` | wejście do menu, nagłówek „ACTION REPLAY V7.3”, BACKUP MENU, UTILITIES MENU, F3 katalog |
| `slideshow` | `$826E-$8336` | TAPE SLIDESHOW |
| `nova` | `$8337-$8503` | NOVA TRANSFER TO DISK: pliki z taśmy (Nova turbo albo kernal) zapisywane na dysk |
| `menu_engine` | `$8504-$86E2` | rysowanie menu (F1-F7 + pozycje A, B, C...), teksty pozycji, tablica obsługi (RTS) |
| `std_save` | `$86E3-$8737` | wejście DISK FILECOPY, zwykły zapis IEC z mapowanym kartridżem |
| `backup` | `$8738-$87BD` | DISK SAVE TURBO / WARP, TAPE SAVE TURBO / SUPERTURBO, F7 SAVE LOADER, wpisywanie nazwy, F2 DOS COMMAND |
| `device` | `$87BE-$880A` | sprawdzenie kernala („BAD KERNAL”), F1 urządzenie 8/9, wyjście do fastloadu |
| `blocks` | `$880B-$8855` | „BLOCKS”: ile bloków zajmie kopia jako plik turbo i jako WARP |
| `bank_call` | `$8856-$88A9` | trampolina wywołań między bankami |
| `disk_std` | `$88AA-$8979` | DISK SAVE - STANDARD (kernal SAVE, kod w `$0347`) |
| `at_header` | `$897A-$89F8` | `@H`: zmiana nazwy i ID w BAM (odczyt/zapis bloku przez bank 1) |
| `tape_turbo` | `$89F9-$8D6C` | turbo/superturbo na taśmę: zapis, odczyt, nagłówek „RB”, kod startowy w buforze taśmy (`$0351`) |
| `printer` | `$8D6D-$93BB` | zrzut ekranu na drukarkę (tekst i bitmapa) |
| `filecopy` | `$93BC-$9732` | DISK FILECOPY: wybór plików Y/N, odczyt fastloaderem banku 2, zapis turbo/WARP na jeden lub kilka dysków |
| `copy_ui` | `$9733-$9936` | ekran opcji kopiowania (urządzenia, MULTI OUTPUT, WARP SAVE, IGNORE ERRORS, BAM COPY), komunikaty „INSERT ... DISK” |
| `diskcopy` | `$9937-$9CB5` | WHOLE DISK COPY (tylko 1541): pętla kopiowania w RAM `$0800` z mapowanym bankiem 2 |
| `free`, `io2` | `$9CB6-$9FFF` | wolne miejsce, procedury widoczne jako `$DFC3-$DFFF` |

### Polecenia `@` (wedge)

| Polecenie | Obsługa | Co robi |
|-----------|---------|---------|
| `@` | `print_status` | czyta i wypisuje kanał błędów |
| `@$` | `dir_list` | wyświetla katalog bez ładowania |
| `@S:nazwa` | `at_scratch` | 1541: własny kod stacji (szybkie kasowanie plików WARP), inne stacje: zwykłe `S:` |
| `@N:nazwa,id` | `at_new` | pyta „ARE YOU SURE?”, na 1541 szybki format (kod stacji z `$9BC4`, exec `$0438`), inaczej `N:` |
| `@=n` | `at_devnum` | zmienia numer urządzenia (M-W `$0077`: n+`$20`, n+`$40`) i ustawia `$BA` |
| `@R...` | `at_rename` | zamienia `*` na `$A0`, wysyła jako zwykłe polecenie |
| `@H:nazwa,id` | `at_header` | zmiana nazwy dysku bez formatowania, obsługa w banku 3 (`$897A`, BAM T18 offset `$90`, 1581: T40 offset `$04`) |
| inne | `dos_cmd` | tekst idzie bez zmian do kanału 15 |

Nazwa zaczynająca się od `@:` przy SAVE: najpierw `S:` przez kanał 15, potem zapis.
