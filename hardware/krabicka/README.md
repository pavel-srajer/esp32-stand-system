# Krabička pod monitor

Tisknutelná krabička pro zařízení z tohoto repozitáře. Stojí na stole pod monitorem a displej je nakloněný dozadu
(výchozí náklon je 25° od svislice), takže na něj vidíš z místa u počítače. Kabel USB-C vede ze zadní strany,
tlačítka BOOT a RESET jsou nahoře na víku. Krabička drží pohromadě **bez šroubků**: dno se zacvakne, displej
drží nalisované příložky a čelní deska sedí v rámečku na tření.

| 1,28" GC9A01 (240×240) | 2,1" GC9B72 (360×360) |
|---|---|
| ![1,28" zepředu](nahled/gc9a01-1.28-predek.png) | ![2,1" zepředu](nahled/gc9b72-2.1-predek.png) |
| ![1,28" zezadu](nahled/gc9a01-1.28-zadek.png) | ![2,1" zezadu](nahled/gc9b72-2.1-zadek.png) |
| ![1,28" řez](nahled/gc9a01-1.28-rez.png) | ![2,1" řez](nahled/gc9b72-2.1-rez.png) |

> Podpora displeje 2,1" GC9B72 ve firmwaru přibývá v samostatném PR (sestavení `esp32s3_360`).

## Varianty a rozměry (při náklonu 25°)

| Displej | Deska | Výška | Šířka × hloubka | STL |
|---|---|---|---|---|
| GC9A01 1,28" | ESP32-C3 Super Mini | 55 mm | 50 × 60 mm | [`stl/c3-gc9a01-1.28/`](stl/c3-gc9a01-1.28/) |
| GC9A01 1,28" | ESP32-S3 Super Mini | 55 mm | 50 × 60 mm | [`stl/s3-gc9a01-1.28/`](stl/s3-gc9a01-1.28/) |
| GC9B72 2,1" | ESP32-C3 Super Mini | 74 mm | 70 × 67 mm | [`stl/c3-gc9b72-2.1/`](stl/c3-gc9b72-2.1/) |
| GC9B72 2,1" | ESP32-S3 Super Mini | 74 mm | 70 × 67 mm | [`stl/s3-gc9b72-2.1/`](stl/s3-gc9b72-2.1/) |

Desky C3 a S3 se liší jen délkou (22,52 vs. 23,5 mm). Liší se proto jen dno (lůžko desky), ostatní díly jsou stejné.
Při větším náklonu je krabička nižší (např. 30° → o 2–4 mm), při menším vyšší.

## Díly a tisk

V každé složce `stl/<deska>-<displej>/` je:

| Soubor | Co to je | Kusů | Jak tisknout |
|---|---|---|---|
| `shell.stl` | tělo krabičky | 1 | víkem dolů (už je otočené), bez podpor |
| `bezel.stl` | čelní deska s oknem a čtyřmi kolíčky pro příložky | 1 | čelem dolů, bez podpor; tmavý filament vypadá nejlíp |
| `clamp.stl` | příložka, která tiskne displej k čelní desce | **2** | plochou stranou dolů |
| `base.stl` | dno s lůžkem desky a čtyřmi západkami | 1 | jak leží, bez podpor |
| `rods.stl` | tlačítka BOOT a RESET (kolíky), od každé délky dva kusy (−0,5 / 0 / +0,5 mm) | 1 sada | naležato na seříznuté straně |

Žádný díl nepotřebuje podpory. Všechny se vejdou na podložku 220 × 220 mm.

### Nastavení pro Ender 3 V2 Neo a PETG

| | |
|---|---|
| tryska | 0,4 mm |
| vrstva | 0,2 mm (kolíky klidně 0,16 mm) |
| teplota trysky / podložky | 235–240 °C / 75–80 °C |
| ventilátor | 30–50 % (u můstků nad okénky a otvory klidně víc) |
| perimetry / výplň | 3 / 20 % (tělo), dno a příložky 4 perimetry |
| rychlost | 40–50 mm/s, první vrstva 20 mm/s |
| retrakce | 5–6 mm při 40 mm/s (Bowden), PETG jinak táhne vlásky |
| přilnavost | brim 4–5 mm u kolíků; PETG drží na plátu Enderu dobře, na hladkém PEI použij tenkou vrstvu lepidla jako separátor |

Než vytiskneš celé tělo, vyplatí se zkušební tisk `clamp.stl` a `bezel.stl`: ověříš, jestli příložka jde na
kolíčky ztuha (má jít), a jestli displej sedí v kroužku.

## Co budeš potřebovat

- displej a desku propojené **připájenými drátky** (asi 10–12 cm, nejlépe lanko 0,14–0,25 mm²);
  zapojení je v hlavním [README](../../README.md#zapojení),
- žádné šrouby; volitelně kapku vteřinového lepidla a 4 samolepicí nožičky.

## Sestavení

1. **Drátky.** Připájej drátky k displeji (z boku nebo zezadu na ploškách výstupku, kolíkovou lištu nepájej)
   a k desce. Spoje na desce veď tak, aby nic netrčelo pod ní víc než 3 mm (výška podpěry).
2. **Displej na čelní desku.** Vlož displej sklem do okna čelní desky, výstupkem nahoru do mezery ve vymezovacím
   kroužku. Na kolíčky nasaď obě příložky výstupky k displeji a zatlač je až na doraz (ztuha, případně jemně
   poklepej). Když příložka drží volně, kápni na kolíček vteřinové lepidlo, nebo konec kolíčku roztav
   hrotem páječky, aby vznikla hlavička.
3. **Čelní deska do těla.** Drátky protáhni otvorem v čele dovnitř a čelní desku s displejem zatlač zepředu
   do rámečku, dokud nedosedne na horní doraz. Drží na tření, případně ji zajisti kapkou lepidla po stranách.
4. **Tlačítka.** Otoč tělo víkem dolů a zevnitř zasuň oba kolíky do vodítek (tenčím hrotem dovnitř krabičky).
   Nákružek jim nedovolí vypadnout víkem ven.
5. **Deska do dna.** Polož desku součástkami nahoru na podpěru na dně, konektorem USB-C k zadní hraně a druhým
   koncem k zarážce. Můžeš ji přichytit tenkou oboustrannou páskou nebo kapkou tavného lepidla u zarážky.
6. **Dno.** Zasuň dno do těla tak, aby konektor USB-C seděl v otvoru v zadní stěně, a zatlač, až všechny čtyři
   západky cvaknou do okének v bocích. Krabičku otoč a připoj kabel USB-C zezadu.

Kolíky leží volně na tlačítkách desky a horní konec vyčnívá asi 0,7 mm nad víko. Když tlačítko nereaguje, dej
delší kolík; když je kolík zapuštěný pod víkem nebo tlačítko zůstává stisknuté, kratší.
Dno jde zase ven: malým plochým šroubovákem zatlač zuby západek přes okénka v bocích dovnitř.

## Úpravy v OpenSCADu

Model je v [`krabicka.scad`](krabicka.scad). Otevři ho v [OpenSCAD](https://openscad.org/) a v panelu Customizer
nastav, co potřebuješ. Nejdůležitější parametry:

| Parametr | Výchozí | Význam |
|---|---|---|
| `board` | `C3` | deska `C3` nebo `S3` |
| `display` | `GC9A01_128` | displej `GC9A01_128` nebo `GC9B72_21` |
| `tilt` | 25 | náklon displeje dozadu od svislice (°). Čím větší, tím nižší krabička |
| `extra_height` | 0 | přidá výšku nad displej, když chceš vyšší krabičku |
| `tab_up` | `true` | výstupek s kolíky nahoru (dole by konektory narážely do dna) |
| `boot_side` | −1 | na které straně USB-C je tlačítko BOOT (−1 vlevo, 1 vpravo při pohledu shora, USB vzadu) |
| `disp_t_override` | 0 | změřená tloušťka modulu displeje, když se liší od tabulky |
| `fit` | 0,2 | vůle čelní desky v rámečku (čím volnější tiskárna, tím menší) |
| `rod_head_gap` | 0,7 | o kolik tlačítka (kolíky) vyčnívají nad víko |
| `peg_hole` | 2,6 | otvor v příložce pro kolíček Ø 2,5 (když příložka nejde nasadit, zvětši o 0,1) |
| `clip_bump` | 0,8 | jak hluboko zapadne zub západky dna (menší = dno jde lehčeji) |
| `label` | `true` | vyrýt nápisy BOOT a RST na víko |

Pro výšku pod monitorem je rozhodující `tilt`: OpenSCAD po vykreslení vypíše výšku krabičky.
Pak `part` přepni na jednotlivé díly (F6, Export STL), nebo spusť `./build.sh` (např. `TILT=30 ./build.sh`),
který vygeneruje STL všech variant a náhledy.

## Z čeho jsou rozměry

| Díl | Rozměr | Zdroj |
|---|---|---|
| GC9A01 1,28" | DPS 38 × 45,5 mm, tloušťka 4,5 mm, aktivní plocha Ø 32,4 mm | [datasheet 1,28" TFT](https://cdn.shopify.com/s/files/1/1509/1638/files/1_28inchTFT_datasheet.pdf), [ProtoSupplies](https://protosupplies.com/product/ips-lcd-128-round-pcb-gc9a01/) |
| GC9A01 1,28" | doporučené okno Ø 33 mm | [lcddisplay.co](https://lcddisplay.co/en/1-28-240x240-circular-display-spi-interface/) |
| GC9B72 2,1" | DPS 59,24 × 67,47 mm, sklo Ø 55,92, aktivní Ø 52,92, tloušťka 3,51 mm, výstupek 30 mm, 10 kolíků | výkres výrobce (TZT) |
| ESP32-C3 Super Mini | 22,52 × 18 mm, součástky jen na horní straně | [espboards.dev](https://www.espboards.dev/esp32/esp32-c3-super-mini/), [datasheet (TH3D)](https://www.th3dstudio.com/wp-content/uploads/2024/05/ESP32-C3-SuperMini-datasheet.pdf) |
| ESP32-S3 Super Mini | 23,5 × 18 mm | [espboards.dev](https://www.espboards.dev/esp32/esp32-s3-super-mini/) |

Co žádný zdroj v číslech neuvádí, a je proto odhadnuté (před tiskem ověř posuvkou):

- **poloha tlačítek BOOT a RESET na desce** (model počítá s tlačítky po stranách USB-C, střed 2,6 mm od hrany
  a 6,6 mm od osy desky) a strana, na které je BOOT (`boot_side`),
- **tloušťka DPS desky** (1,0 mm) a **výška konektoru USB-C** (3,3 mm),
- **šířka výstupku s kolíky u 1,28" displeje** (18 mm; ovlivňuje jen mezeru ve vymezovacím kroužku).

Rozměry desek a polohu tlačítek uprav ve funkci `board_dims()` v `krabicka.scad`, rozměry displejů v `disp_dims()`.
