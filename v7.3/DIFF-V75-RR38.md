# Action Replay „V7.5” i Retro Replay 3.8p / 3.8q a V6.0, „V7.0” i V7.3

Ciąg dalszy `DIFF-V70.md`. Obrazów ROM nie ma w repozytorium. Wszystkie skrypty przyjmują `.crt` albo `.bin`.

```
python3 tools/upload_crc.py ROM...                 # tablice uploadu kodu stacji i sumy CRC dla sd2iec (szuka we wszystkich bankach)
python3 tools/bytediff.py A B [bank...]            # zakresy różnych bajtów (obrazy o tym samym układzie)
python3 tools/diff_blob.py A bA adrA B bB adrB len [run]   # porównanie dwóch fragmentów kodu instrukcja po instrukcji
```

## Jakie obrazy to są

| Plik(i) | Rozmiar | MD5 surowego ROM-u | Co to jest |
|---|---|---|---|
| `actionr7h.crt` | 32 KB | `3f75c3aa…56dcb` | „V7.0”: przerobiony V6.0 PAL, opis w `DIFF-V70.md` |
| `action_replay_7.5.crt`, `action replay mk v7.5 1989datel.crt`, `Action Replay Professional v7.5 … Action Cartridge Plus MK v7.0h1 Triumwyrat….bin` | 32 KB | `ad43263a…e9090` (**wszystkie trzy identyczne**) | „V7.5”: dalsza przeróbka „V7.0” |
| `rr38pal.crt`, `rr38q_cnet.bin` | 64 KB | `21834dfc…4e0f4` (**identyczne**) | Retro Replay 3.8q |
| `rr38ppal.bin` | 64 KB | `6fe0a110…cc0eb` | Retro Replay 3.8p |

Nagłówek obu CRT AR to „Action Replay 7 Hacked” / „Action Replay 7.5 Hacked”. Nazwa pliku `.bin` z 7.5
(„Action Cartridge Plus MK v7.0h1 Triumwyrat”) też wskazuje na tę samą grupę co „V7.0”.
Z dostarczonych plików nie da się więc porównać dwóch różnych obrazów tej samej wersji: każda wersja to jeden ROM w kilku kopiach.

## Sumy CRC widziane przez sd2iec

| | V6.0 PAL | „V7.0” | „V7.5” | RR 3.8p / 3.8q | V7.3 |
|---|---|---|---|---|---|
| blok M-W | 35 B | 35 B | 35 B | 35 B | 34 B |
| bootstrap 1541 (`$0150`) | 0x2B62 | 0x2B62 | 0x2B62 | 0x2B62 | 0x9F5F |
| @S scratch (`$0300`) | 0x3C49 | 0x3C49 | 0x3C49 | **brak** (RR nie wysyła kodu @S) | 0x82BE |
| 1581 LOAD (`$0500`) | 0xA34E | 0xA34E | 0xA34E | 0xA34E | 0xFB5B |
| 1581 SAVE (M-W `$059B`, M-E `$05F4`) | 0x7082 | 0x7082 | **0x4674** | 0x7082 | 0x6FDC (`$05C6`, M-E `$0641`) |
| loader ścieżkowy 1541 (`$0331`) | kod V6 | kod 7.3 | kod 7.3 | **kod V6** (bajt w bajt) | kod 7.3 |
| WARP | jest | jest | jest | **usunięty** | jest |

### Wnioski dla SD2IEC

* **„V7.5”: jedna nowa suma.** Kod 1581 jest taki sam jak w V6, ale ostatnie bloki M-W zapisu 1581 (12×35 = 420 B
  od ROM `$9A30`) zahaczają o kod stacji 1541 `$0438/$0469`, który w 7.5 zmieniono (niżej). Dlatego suma SAVE 1581 to
  **0x4674** zamiast 0x7082. W gałęzi AR6 (`claude/project-thread-p7kf0s`) tej sumy nie ma, więc **SAVE na plikach
  FAT/D81 (tryb 1581) w „V7.5” nie zadziała**. LOAD i wszystko na D64 działa jak w V6. Poprawka to jedna linia w
  `fl_crc_table`: `{ 0x4674, FL_AR7_1581_SAVE, RXTX_NONE }` (M-E `$05F4` już jest).
* **RR 3.8p/3.8q: bez zmian w sd2iec.** Sumy jak w V6. Brak tylko kodu @S, więc RR robi scratch przez zwykły DOS.
  Loader ścieżkowy stacji to dokładnie kod V6, pętle odbioru po stronie C64 (`std_rx`, `turbo_tx`, `track_rx`)
  są jak w V6, tylko przeniesione pod inne adresy.
* RR 3.8p i 3.8q mają **identyczny** kod szybkiego wczytywania i zapisu.

## „V7.5” a „V7.0”

Ten sam układ i te same adresy. Różnice: bank 0 90 B, bank 1 89 B, bank 2 20 B, bank 3 36 B.

* **Bank 2, kod stacji `$0438` (@N) / `$0469` (zapis WHOLE DISK COPY)**, ROM `$9B93-$9BA6`, `$9C0A`. Procedura
  `$0411` (ustawienie ID z bufora poleceń `$0200,Y` do `$12/$13/$16/$17`, potem `STX $08 / LDA #$24 / STA $06`)
  została przestawiona: w 7.5 najpierw ID, potem `STX $08…`, z nowym wejściem `$041F` na drugą część.
  @N dalej woła `$0411`, czyli bierze ID z polecenia. Zapis kopii dysku (`$0487`) woła teraz `$041F`, więc **nie
  ustawia ID z polecenia (`$0209`) i formatuje z ID, które stacja ma w pamięci** (przy kopii jednym napędem
  prawdopodobnie ID dysku źródłowego). Na sd2iec bez znaczenia: tam kopia zapisuje sektory do D64, nie formatuje ścieżek GCR.
* Napisy z powrotem w stylu Datela: „ACTION REPLAY V7.5 PROFESSIONAL (C) DATEL ELECTRONICS 1989”,
  „FASTLOAD V7.5 (C) DATEL 1989”, „REPLAY V7.5”, `F7*INSTALL FASTLOAD`, polecenie `ZAP` przywrócone (w 7.0 `CBM`).
* Bank 0: inna kolejność F3/F7 w menu zamrożenia, `$855F` `ORA #$0F` → `LDA #$7F` (zapis do `$D418` przy powrocie),
  `$8FB6` jeden bajt.
* Bank 1: inne teksty klawiszy funkcyjnych, przepisane kopiowanie linii do bufora klawiatury (`$87AB`),
  klawisz wyłączający kartridż i resetujący z 7.0 został.
* Bank 3: menu narzędzi dyskowych z nową kolejnością klawiszy (`F5 FORMAT`, `F7 DIRECTORY`, `F8 SAVE LOADER`).

## Retro Replay 3.8p / 3.8q

Retro Replay ma 64 KB (8 banków, typ CRT 36). Kod dysku jest w banku 2 (upload `$86FA`, tablice `$87CC`/`$87EF`).
Bank 2 to kod V6 przebudowany od nowa (inne adresy, usunięty WARP), stąd tylko porównanie fragmentów.

* **Kod stacji 1541:** bootstrap i loader ścieżkowy bajt w bajt z V6. Turbo SAVE `$044F` z jedną poprawką:
  przy sprawdzaniu wolnych bloków dodane `BEQ` (V6 odrzucał plik, który zajmuje dokładnie wszystkie wolne bloki).
  Strona z loaderem łańcuchowym (`$0413`) jest okrojona: `JMP $0456` zastąpione NOP-ami, za nią od razu kod 1581.
* **Strona C64:** `std_rx`, `turbo_tx`, `track_rx` instrukcja w instrukcję jak w V6 (różnią się tylko adresy skoków).
  `detect` przyjmuje urządzenia **8–29** (V6: 8–11).
* **3.8p → 3.8q:** w banku 2 w wolnym miejscu (`$9920-$9D13`) dodana obsługa RR-Net (CS8900A, „CodeNet”), polecenie
  `NET` zamiast `SSGET` (bank 1), inny podpis na ekranie (bank 0) i litera wersji (bank 3). Nic w fastloaderze.
