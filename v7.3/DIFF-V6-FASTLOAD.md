# Fastload i fast save: V7.3 a V6.0 PAL instrukcja po instrukcji

Dokładniejsze porównanie części dyskowych (bank 2) po stronie C64 i kodu stacji (1541 i 1581).
Ogólne porównanie wszystkich banków jest w `DIFF-V6.md`.

```
python3 tools/diff_v6_code.py ../Action_Replay_V6.0_6.0_1989_PAL.crt ARv7.3.bin
```

Skrypt deasembluje odpowiadające sobie fragmenty obu ROM-ów i porównuje listy instrukcji. Adresy w operandach
V6 są przeliczane na adresy V7.3 (mapa przesunięć z `tools/diff_v6.py`), więc różnice wynikające tylko z
przesunięcia kodu nie są pokazywane. Zostają prawdziwe zmiany, a w niektórych miejscach różne bajty `#<adres`
(młodsza część adresu ładowana jako wartość natychmiastowa), które też są tylko przesunięciem. Opisano je niżej.

## Wnioski dla SD2IEC

* **Protokół 1541 (LOAD i SAVE) jest taki sam.** Odbiór i nadawanie po stronie C64 (`std_rx`, `turbo_tx`,
  `track_rx`, `warp_rx`) są identyczne, więc czasy na magistrali są te same. Polecenia loadera ścieżkowego
  (`$E0` ścieżka, `$80` sektor, inne: 2 parametry + 3 strony kodu) się nie zmieniły. Kod stacji SAVE (`$044F`)
  jest identyczny bajt w bajt.
* **Inna jest tylko identyfikacja kodu 1541:** bootstrap idzie jako M-W 2×34 B (V6: 2×35 B), CRC 0x9F5F (V6: 0x2B62).
* **Protokół 1581 (loader łańcuchowy i SAVE) jest taki sam**, ale kod jest inaczej rozłożony w pamięci stacji, więc
  ma inne sumy CRC i inny adres startu SAVE:

  | 1581 | V6.0 PAL | V7.3 |
  |------|----------|------|
  | LOAD: M-W | `$0500`, 9×35 B | `$0500`, 9×34 B |
  | LOAD: CRC (`crc16_update` jak w `doscmd.c`) | 0xA34E | **0xFB5B** |
  | LOAD: M-E | `$0500` | `$0500` |
  | SAVE: M-W | `$059B`, 12×35 B | `$05C6`, 12×34 B |
  | SAVE: CRC | 0x7082 | **0x6FDC** |
  | SAVE: M-E | `$05F4` | **`$0641`** |

  (Tabela `fl_crc_table` w sd2iec ma dla AR6 1581 0x4870/0x2925, czyli z jeszcze innej wersji AR.)
  Sumy obliczono tym samym algorytmem co sd2iec (avr-libc `_crc16_update`, start 0xFFFF, po wszystkich bajtach M-W);
  dla V6 i dla bootstrapu 1541 wychodzą znane wartości, więc metoda się zgadza.
* Nowe w 7.3 procedury 1581 (odczyt i zapis całych ścieżek) nie są używane przez LOAD ani SAVE (niżej).

## Strona C64 (bank 2)

| Moduł | Wynik |
|-------|-------|
| `turbo_tx`, `enter_leave`, `dirmatch`, `detect`, `filename`, `warp_rx` | identyczne (tylko przesunięte) |
| `track_rx` | identyczny |
| `std_rx` | jedna zmiana w `open_get_loadaddr` (niżej) |
| `dos_status` | wypisywanie przez `CHROUT` zamiast prosto na ekran (niżej) |
| `load_entry` | dodane wykrywanie stacji przed obsługą ekranu (niżej) |
| `load_main` | usunięte jedno wywołanie komunikatu (niżej) |
| `upload` | bloki M-W 34 zamiast 35 B (niżej) |
| `save` | przestawiona obsługa ekranu; logika zapisu bez zmian (niżej) |
| `warp_save` | ten sam kod; na jego końcu nowe procedury ekranu `scr_cfg`/`scr_blank` |
| `wedge` | usunięte polecenie `@K+` / `@K-` (niżej) |
| `io2` | powrót z banku przez `$DFCF` (zapamiętanie konfiguracji) |

### LOAD

1. **`load_entry` (`$864D`).** V6: `scr_cfg` (`$8F9E`, ustawienie z banku 0 `$9F00`), jeśli wynik = 0, to przed
   `load_main` wołany jest bank 0 `$8051`, a po nim bank 0 `$8054` (obsługa ekranu na czas ładowania).
   7.3 dodaje przed tym `JSR detect_drive` z `BEQ`/`BMI`: obsługa ekranu jest robiona tylko dla stacji typu
   1541/1571. Bez fastloadu i dla 1581 od razu idzie `load_main`.
2. **`load_main` (`$8787`).** Ścieżka wyboru loadera jest ta sama: brak fastloadu → kernal, 1581 → loader
   łańcuchowy (`upload` X=7, M-E `$0500`), 1541/1571 → wg ustawienia z banku 0 loader łańcuchowy
   (X=0, Y=`$1E`, exec `$0413`) albo ścieżkowy (Y=0, exec `$0331`). Usunięte w 7.3: w V6 w gałęzi 1541/1571, gdy `JSR $9FA2` (`io2_bank_saving`) da 0, było jeszcze
   `DEX / LDY #$86 / JSR $9FAE` (`io2_bank_search`, wywołanie przez I/O-2); w 7.3 tego wywołania nie ma.
   Nie sprawdzałem dokładnie, co robiło. `LDA #$CC`→`#$B5` to tylko nowy adres loadera WARP.
3. **`upload` (`$88C4`).** Jedyna zmiana logiki: blok M-W ma 34 bajty (`LDA #$22`, `CPY #$22`) zamiast 35
   (`#$23`). Liczba bloków w tabeli deskryptorów została ta sama, więc wysyłane jest mniej bajtów:
   bootstrap 1541 68 B (V6 70), kod 1581 9×34 i 12×34 B. `LDA #$CD`→`#$C2` to nowy adres strony `$0300`.
4. **`open_get_loadaddr` (`$8218`, `std_rx`).** V6 po `JSR dos_open_sa` miało `BCS` na wyjście z błędem; w 7.3 tego
   skoku nie ma (błąd wychodzi dalej przez ST w `$90`). Wpis w tablicy skoków banku 2 (`$811E`), który w V6 wskazywał
   tę procedurę, w 7.3 wskazuje `$C000`.
5. **`dos_status` (`$829C`).** Trzy wywołania `JSR $E716` (wypisanie znaku prosto na ekran) zamienione na
   `JSR $FFD2` (CHROUT). Kanał błędów da się więc przekierować (np. na drukarkę). Podobnie `$8C40`
   (`LDA #$0D / JMP $FFD2`, V6: `JMP $E716`).

### SAVE

Logika zapisu (`ar_save_turbo`, wyliczanie bloków, pętla stron, FULL, CLOSE przez `$F642`) jest **bez zmian**.
Zmieniło się tylko otoczenie:

* V6: przed `dsk_enter` `scr_cfg`; jeśli 0, to bank 0 `$8051`. Po transferze i `CLOSE` znów `scr_cfg`, jeśli 0,
  to bank 0 `$8054`.
* 7.3: najpierw `dsk_enter` (`$8D47`), potem `scr_cfg`; jeśli 0, to bank 0 `$801B` i `scr_blank`
  (bank 0 `$8012`, A=4, Y=`$84`, X=6). Na końcu transferu (`$8F75`, przed `dsk_leave`): jeśli 0, to znowu
  `scr_blank` i bank 0 `$801E`. Po `CLOSE` nic już nie jest wołane.

Dla magistrali oznacza to, że **czas między ostatnią stroną a ATN od `CLOSE` może być w 7.3 trochę inny** (obsługa
ekranu jest teraz przed `dsk_leave`, a nie po `CLOSE`). Nie zmienia to wniosku z README: stacja musi potwierdzić
ATN sprzętowo, bez względu na to, co robi.

### Usunięte polecenie `@K`

V6 w wedge (`$8C13`) miało `@K+` / `@K-`: gdy `scr_cfg` ≠ 0, drugi znak `+` albo `-` dawał A=0 lub 2 i szło to do banku 0
(`LDY #$08 / JMP $9FAE`). Wyglądało to na włączanie i wyłączanie tej samej opcji ekranu z poziomu BASIC-a.
W 7.3 porównanie z `K` zniknęło.

## Kod stacji 1541

| Blok | Wynik |
|------|-------|
| `boot0150` | identyczny poza 2×`NOP` usuniętymi z pętli odbioru (`$018B`): stacja jest gotowa na kolejny bajt o 4 cykle wcześniej. Próbkowanie bitów (9/19/35/47 cykli) bez zmian |
| `page0300` | identyczna; zmienione tylko 3 adresy skoków w kod loadera (`$05BC`→`$05BD`, `$060D`→`$0600`, `$05AD`→`$05A3`) |
| `save0400` (SAVE `$044F`) | **identyczny bajt w bajt** |
| `load0400` (loader ścieżkowy) | 3 zmiany, opisane niżej |
| loader łańcuchowy / WARP (`$96B5`) | ta sama zmiana odczytu nagłówka co w `load0400`, reszta identyczna |

Zmiany w loaderze ścieżkowym (`$0400`):

1. **Dekodowanie nagłówka sektora.** V6 czytał 3 bajty GCR nagłówka do `$0700` i sam liczył numer sektora z tablic
   w ROM-ie DOS (`LDA $F8C0,X / ORA $F8A0,Y`). 7.3 czyta 4 bajty przez `STA ($30),Y` (wcześniej `$31`=`$07`) i woła
   procedurę ROM-u `$F82B` (dekodowanie nagłówka GCR), która zostawia numer sektora w `$54`. Wynik jest ten sam,
   kod krótszy o ok. 10 bajtów. Na protokół nie ma to wpływu.
2. **Licznik prób.** V6: `$C2`=0 i `BMI` (128 nagłówków), 7.3: `$C2`=`$7F` i `BNE` (127). Po wyczerpaniu w obu
   wersjach wysyłane jest `$FF` i koniec zadania (`JMP $F418`).
3. **Komenda „inna” (`$05A3`, ładowanie WARP).** V6 czytał jeden parametr, skakał do `$0600` i tam (w kodzie
   skopiowanym razem z czytnikiem sektora) czytał drugi i robił `JMP $031A`. 7.3 robi to samo w jednym miejscu:
   2 parametry do `$8C`/`$8D`, X=3 strony, `INC $0207`, `JMP $031A`. Czytnik sektora (`$80`) jest teraz od `$0600`
   (V6: `$060D`), tablica nadawania od `$060B` (V6: `$0618`).

## Kod stacji 1581

Kod 1581 to jeden ciągły blok w ROM-ie (V6 `$99B0`, 7.3 `$998A`), ładowany do stacji od `$0500` w dwóch częściach
(tabela `$9E96`, X=7 / `$23` część pierwsza, X=`$0E` / `$1C` część druga).

| Procedura | V6 | 7.3 | Wynik |
|-----------|----|-----|-------|
| loader łańcuchowy (M-E `$0500`) | `$0500-$0545` | `$0500-$0545` | identyczny (inny adres procedury nadawania) |
| nadawanie / odbiór bajtu, pomocnicze | `$0547-$05F2` | `$0572-$061D` | identyczne, przesunięte o `$2B` |
| SAVE (M-E V6 `$05F4`, 7.3 `$0641`) | `$05F4-$06EC` | `$0641-$0739` | identyczny (tylko adresy wywołań) |
| M-E `$0546` (X=`$23`) | `RTS` | **nowe**: odczyt całych ścieżek | |
| M-E `$061E` (X=`$1C`) | `RTS` (`$05F3`) | **nowe**: zapis całych ścieżek | |

Nowe procedury 7.3:

* `$0546`: w pętli odbiera numer ścieżki (0 = koniec), czyta sektory 0..39 (`CPX #$28`) zadaniem `$80` i wysyła
  każdy: bajt stanu, potem 256 bajtów.
* `$061E`: w pętli odbiera numer ścieżki (bit 7 = koniec), dla sektorów 0..39 odbiera 256 bajtów do `$0400`
  i zapisuje zadaniem `$90`.

To odpowiednik loadera ścieżkowego i zapisu ścieżek dla 1581. Z kodu C64 wynika, że na razie nic ich nie używa:
X=`$23` jest w `upload_track_loader`, ale `load_main` kieruje 1581 zawsze do loadera łańcuchowego; X=`$1C` jest w
WHOLE DISK COPY (bank 3), ale ono odrzuca 1581 komunikatem „DISKCOPY IS FOR 1541 ONLY”. Wygląda to na
niedokończoną obsługę kopiowania dysków 1581. Dla SD2IEC nie trzeba ich obsługiwać.

Po kodzie 1581 w obu wersjach przesyłana jest jeszcze końcówka, która jest już kodem szybkiego formatu `@N` (część
druga M-W kończy się w V6 na `$073E`, w 7.3 na `$075D`). Różnice w tym miejscu dotyczą formatu, nie zapisu.
