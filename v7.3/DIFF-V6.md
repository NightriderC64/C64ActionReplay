# Action Replay V7.3 a V6.0 PAL: różnice na poziomie modułów

Porównanie wysokopoziomowe: co zmieniono, dodano lub usunięto w których modułach i bankach.
Podział na moduły pochodzi z `spec/bankN.py` (V7.3). V6.0 PAL ma tylko surowe deasemblacje (`../bank0.s`..`bank3.s`),
więc adresy V6 podane są jako zakresy ROM-u.

Jak to policzono: `tools/diff_v6.py` szuka dla każdego fragmentu V7.3 pasującego fragmentu w całym ROM-ie V6
(ziarna 8-bajtowe, rozszerzane z tolerancją na pojedyncze różne bajty, czyli głównie przesunięte adresy).
Dla każdego modułu wypisuje: ile bajtów ma odpowiednik w V6 („znalezione”), ile jest identycznych, z jakim
przesunięciem względem V6 i które ciągi ≥6 bajtów są nowe. Na końcu listuje fragmenty V6, które w 7.3 nie występują.

```
python3 tools/diff_v6.py ../Action_Replay_V6.0_6.0_1989_PAL.crt ARv7.3.bin
```

Uwaga: plik `.crt` V6 w repo ma 3-bajtową łatkę startu (`$80E0` w banku 0), co nie wpływa na wynik.

## Podsumowanie

* **Układ banków jest ten sam**: bank 0 zamrażanie i menu zamrożenia, bank 1 fastload/BASIC/monitor,
  bank 2 dysk, bank 3 menu narzędzi, kopie i drukarka.
* **Bank 2 (dysk) praktycznie bez zmian.** Każdy moduł ma 93–100% odpowiednika w V6, przesunięty o kilka bajtów.
  Żaden kod V6 z banku 2 nie zniknął (poza kilkoma fragmentami po 16–36 B, które zastąpiono nowymi).
* Większość zmian 7.3 jest w **banku 0** (menu zamrożenia), **banku 1** (taśma, monitor) i **banku 3** (nowa funkcja NOVA).
* **Usunięte z V6:** POKEFINDER (`X` w menu zamrożenia, z ekranem „HOW MANY LIVES NOW?” w banku 3), klawisz `Z`,
  EDIT SCREEN (zastąpiony przez MODIFY TEXT), ekran z notą o prawach autorskich (bank 3, ~520 B),
  obsługa pułapek w monitorze (bank 1, ~1 KB, opis niżej).
* **Dodane w 7.3:** NOVA TRANSFER TO DISK (bank 3), T MODIFY TEXT (bank 0), kontrola „BAD KERNAL” (bank 0),
  „PRESS A KEY” w menu, nowy turbo taśmy w banku 1, zmiany w P PARAMETERS, w kodzie stacji 1581 i w WHOLE DISK COPY.
* Napisy: „ACTION REPLAY V7.3 PROFESSIONAL / DISTRIBUTED BY ATRAX 1991” zamiast „(C) DATEL ELECTRONICS 1989”,
  „FASTLOAD 20 X (C) DATEL 1990” zamiast „FASTLOAD V6.0”.

## Bank 0: zamrażanie i menu zamrożenia

| Moduł (V7.3) | Odpowiednik w V6 | Zmiany |
|------|------|------|
| `cart_header` | ten sam adres | bez zmian |
| `jumptab` | `$8009..` | tablica skoków przebudowana (inne adresy docelowe, ~65 B nowe) |
| `startup` | `$8066..` (+6..+22) | 80% wspólne. Nowy ekran startowy (V7.3, ATRAX), ~60 B nowego kodu |
| `ram_code` | `$8193..` | 69% wspólne, kilka nowych fragmentów (~140 B) w konfiguracji pamięci / kodzie w RAM |
| `restart` | `$838B..` | 73% wspólne, zmiany w sekwencji odtwarzania (~70 B) |
| `menu` | `$8494..` | 74% wspólne. Menu bez `X*POKEFINDER` i bez `Z` (klawisze `_MEDTPHVSKL` zamiast `_MEDTPHVSKLXZ`), `T*EDIT SCREEN` → `T*MODIFY TEXT`, nowy tekst „PRESS A KEY”, ~230 B zmian rozrzuconych po module |
| `helpers` | `$880D..` | 82% wspólne, drobne zmiany |
| `ram_ops` | `$88E8..` | 88% wspólne, drobne zmiany |
| `freeze` | `$8CA4..` | 91% wspólne; zapis stanu przy zamrożeniu prawie bez zmian |
| `bank_call` | `$8EBC..` | bez istotnych zmian |
| `backup_stub` | `$8F1B..` | 96% wspólne (kod startowy kopii `10 SYS2061`) |
| `linker_killer` | `$9026..` | 92% wspólne |
| `params` | `$9156..$91CE` (fragmenty) | **mocno zmieniony**: tylko 36% wspólne, ~380 B nowego kodu (P PARAMETERS) |
| `picsave` | `$92BF..` | 89% wspólne, drobne zmiany |
| `prtdump`, `pokes`, `sprites` | `$9571..`, `$95BF..`, `$95FB..` | 92–100% wspólne |
| `fileio` | `$98F2..` | 59% wspólne. **Nowe**: kontrola „BAD KERNAL” i ~200 B kodu wczytywania/zapisu |
| `modtext` | brak | **nowy moduł**: T MODIFY TEXT („OLD TEXT IS:” / „NEW TEXT IS:”) |
| `device` | `$99E4..` | 96% wspólne (wybór urządzenia) |
| `screen` | `$9AD0..`, `$9DE8` | 71% wspólne, ~80 B nowe |
| `io2` | ten sam adres | prawie bez zmian (sygnatura „ACTREP40”, przełączanie banków) |

Usunięte z V6 w banku 0: `$9B86-$9DE7` (~610 B, obsługa `T*EDIT SCREEN`, tablica klawiszy wskazuje tu `$9BD3`),
fragmenty POKEFINDER/`Z` (`$9127-$9155`, `$919E-$91CE`, okolice `$87DB`, `$9146`), poza tym dużo drobnych kawałków po 20–90 B
w `startup`/`ram_code`/`menu` (zastąpionych nowym kodem).

## Bank 1: fastload, polecenia BASIC-a, monitor

| Moduł (V7.3) | Odpowiednik w V6 | Zmiany |
|------|------|------|
| `cart_header`, `stubs` | ten sam adres / bank 0 V6 | `stubs` 95% wspólne (część pochodzi z kodu, który w V6 był w banku 0) |
| `jumptab` | `$8009..` | przebudowana (inne adresy) |
| `init` | `$80B4..`, `$80E3..` | 52% wspólne. „FASTLOAD 20 X (C) DATEL 1990”, nowe sprawdzenie kartridża pod `$8000` (CBM80) przed resetem |
| `basic_cmds`, `basic_tab`, `basic_cmds2` | `$8181..$8637` | 68–89% wspólne. **Zestaw poleceń BASIC-a identyczny** (`/ $ % ^ \ @ &`, OLD, DELETE, LINESAVE, MERGE, AUTO, MONITOR, APPEND, COPY, BOOT, ZAP, BACKUP, PLIST, SLIST, ON, OFF); usunięty fragment V6 `$83EB-$8498` (174 B) |
| `fkeys`, `iec` | `$87D0..`, `$8940..` | 73–81% wspólne, nowe domyślne teksty klawiszy F (`LOAD"",7`, `SAVE"`) |
| `tape` | fragmenty `$8808..` | **przepisany**: tylko 21% wspólne. Nowy turbo taśmy (ładowanie przez kod w `$0100`, zapis), ~560 B nowego kodu; z V6 zniknęły `$89AB-$8A3B` |
| `bank_call` | `$8A79` | bez zmian |
| `monitor` | `$8A86..` | 69% wspólne. Lista poleceń ta sama (`XMRLFCHTGD:;PSVNA>I,B*$@-`), ale `B` w 7.3 to wybór banku (`mon_b`); w V6 `B` prowadziło do obsługi pułapek (niżej). Ok. 680 B nowego kodu w kilku miejscach |
| `mon_asm` | `$92D9..` | 88% wspólne (disasembler/asembler) |
| `mon_drive` | `$96BE..` | 81% wspólne (M-R/M-W, B-P, U1/U2) |
| `mon_cmds` | `$9918..` | 85% wspólne |
| `misc` | bank 0 V6 `$9CED..` | 90% wspólne, ale w V6 ten kod był w **banku 0** (przeniesiony do banku 1) |
| `io2` | `$9F00` / bank 3 V6 | 55% wspólne, przebudowane (wektory fastloadu `$DF82`/`$DF89`) |

Usunięte z V6 w banku 1: `$9AA0-$9EC8` (~1 KB) i kawałki `$8AE1-$8B07`, `$94E5-$951D`. To obsługa do 5 pułapek
(tablice `$0840-$0859`, w kodzie wstawiany `JSR $DFD3`, przy wejściu do monitora po zamrożeniu oryginalne bajty
są odtwarzane, `$9AA2`, wołane z `$8B05`). W 7.3 tego mechanizmu nie ma (najpewniej; nie szukano go w innej postaci).

## Bank 2: dysk (fastload, SAVE, WARP, wedge `@`)

Najważniejszy bank dla SD2IEC i **prawie identyczny z V6**. Moduły są przesunięte o −7..+36 bajtów,
różnice to głównie adresy po przesunięciu.

| Moduł (V7.3) | Odpowiednik w V6 | Zmiany |
|------|------|------|
| `header`, `jumptab`, `std_rx`, `warp_rx`, `track_rx` | te same adresy | bez zmian (`warp_rx` bajt w bajt pod tym samym adresem, `track_rx` w 99%) |
| `turbo_tx`, `dos_status` | +2 | bez zmian |
| `load_entry`, `enter_leave`, `load_main`, `dirmatch`, `upload`, `detect` | −7..−1 | bez zmian logiki (`load_main` 90% identyczne, reszta 93–100%) |
| `drv_boot` | −1 | bootstrap 1541: wysyłane 68 zamiast 70 B (CRC 0x9F5F zamiast 0x2B62), drobna zmiana |
| `filename`, `wedge` | +1..+5 | bez zmian logiki |
| `save` | +36 | logika ta sama, 16 B nowe (`$8D48`) |
| `drv_save` | +36 | **bajt w bajt** |
| `warp_save` | +11 | ~24 B nowe (`$8F77`, `$8F91`): wywołanie procedury ekranu w innym banku przed i po transferze |
| `drv_wsave` (WARP save + `@S`) | +11 | **bajt w bajt** |
| `save_loader` | +11 | bez zmian |
| `drv_pages` | +11..+23 | strona `$0300` i loader WARP tylko przesunięte; loader ścieżkowy z dwiema małymi zmianami (`$94F7`, `$966C`), loader WARP/łańcuchowy jedna (`$98FF`) |
| `drv_1581` | −39..+38 | **zmieniony kod stacji 1581**: ~80 B nowe (`$99D0-$99FB`, `$9AA8-$9AC9`) |
| `loader_prg`, `dir_list` | −6..−39 | bez zmian |
| `tables` | −6 | 16 B zmienione w deskryptorach wysyłania (`$9EA8`) |
| `io2` | ten sam adres | bez zmian |

Wniosek dla SD2IEC: kod 1541 (LOAD, SAVE, WARP, `@S`) z V6 i 7.3 jest wymienny; różni się bootstrap (CRC)
i trochę loader ścieżkowy. Kod 1581 w 7.3 jest inny niż w V6, więc sumy CRC 1581 w `fl-ar6.c` trzeba by
policzyć osobno dla 7.3.

## Bank 3: menu narzędzi, kopie, drukarka

| Moduł (V7.3) | Odpowiednik w V6 | Zmiany |
|------|------|------|
| `jumptab` | `$8009..` | przebudowana |
| `stubs`, `format`, `print`, `menus`, `slideshow` | +9 / −42..−27 | 81–100% wspólne, nagłówek „ACTION REPLAY V7.” |
| `ram_init` | banki 0/1 V6 | 74% wspólne, kod złożony z fragmentów, które w V6 były w bankach 0 i 1 |
| `nova` | brak | **nowy moduł** (~460 B): NOVA TRANSFER TO DISK, przenoszenie plików z taśmy (Nova turbo albo kernal) na dysk, menu F1 DISK TURBO / F3 FILE TYPE / F5 START TRANSFER |
| `menu_engine` | −458 | 87% wspólne, nowe pozycje menu (NOVA) |
| `std_save`, `backup`, `device`, `blocks`, `bank_call`, `disk_std`, `at_header` | −458 | 79–100% wspólne, drobne zmiany |
| `tape_turbo` | −458 | 89% wspólne, ~90 B zmian; z V6 zniknęły `$8BB5-$8CA7` i `$8CDE-$8D15` (~300 B) |
| `printer` | −87 | 99% wspólne |
| `filecopy`, `copy_ui` | +410 | 93–95% wspólne |
| `diskcopy` | +231..+338 | 77% wspólne, ~190 B nowego kodu w pętli WHOLE DISK COPY |
| `free` | | wolne miejsce (wypełnienie podobne do V6) |
| `io2` | ten sam adres | 78% wspólne |

Usunięte z V6 w banku 3: `$9365-$9569` (~520 B, część POKEFINDER: „HOW MANY LIVES NOW?”, „LOSE A LIFE AND REFREEZE”,
„INSTALLED”, „POKE”) i `$9DB0-$9FB9` (~520 B, ekran „NOTICE 1988 COPYRIGHT ACT”). Miejsce po nich zajęła NOVA
i przesunięte `filecopy`/`copy_ui`/`diskcopy`.

## Kolejne kroki (jeśli potrzebne)

* Dokładne porównanie wybranego modułu na poziomie instrukcji (np. `drv_1581`, loader ścieżkowy, `params`, `tape`).
* Potwierdzenie, czym w V6 było `Z` w menu zamrożenia i polecenie monitora `B` (pułapki).
