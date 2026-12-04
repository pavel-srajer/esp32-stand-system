# Krabička pod monitor

Tisknutelná krabička pro zařízení z tohoto repozitáře. Stojí na stole pod monitorem a displej je nakloněný dozadu
(výchozí náklon je 25° od svislice), takže na něj vidíš z místa u počítače. Kabel USB-C vede ze zadní strany,
tlačítko BOOT se mačká kolíkem nahoře na víku.

| 1,28" GC9A01 (240×240) | 2,1" GC9B72 (360×360) |
|---|---|
| ![1,28" zepředu](nahled/gc9a01-1.28-predek.png) | ![2,1" zepředu](nahled/gc9b72-2.1-predek.png) |
| ![1,28" zezadu](nahled/gc9a01-1.28-zadek.png) | ![2,1" zezadu](nahled/gc9b72-2.1-zadek.png) |
| ![1,28" řez](nahled/gc9a01-1.28-rez.png) | ![2,1" řez](nahled/gc9b72-2.1-rez.png) |

> Firmware zatím umí jen displej GC9A01 1,28". Krabička pro 2,1" GC9B72 je připravená dopředu.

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
| `bezel.stl` | čelní deska s oknem, na ni se přišroubuje displej | 1 | čelem dolů, bez podpor; tmavý materiál vypadá nejlíp |
| `clamp.stl` | příložka, která tiskne displej k čelní desce | **2** | plochou stranou dolů |
| `base.stl` | dno s lůžkem desky | 1 | jak leží |
| `rods.stl` | kolík tlačítka BOOT ve třech délkách (−0,5 / 0 / +0,5 mm) | 1 sada | naležato |

PLA nebo PETG, vrstva 0,2 mm, 3 perimetry, výplň 15–20 %.

## Co budeš potřebovat

- 4× samořezný šroub M2 × 6 (příložky displeje),
- 4× samořezný šroub M2 × 8 (dno),
- displej a desku propojené vodiči (zapojení je v hlavním [README](../../README.md#zapojení)),
- volitelně 4 samolepicí nožičky a kapku lepidla.

## Sestavení

1. **Displej na čelní desku.** Vlož displej sklem do okna čelní desky (výstupek s kolíky nahoru, v mezeře
   vymezovacího kroužku). Přes zadní stranu dej obě příložky výstupky k displeji a přišroubuj je čtyřmi šroubky
   M2 × 6. Utahuj jen tak, aby displej nedrnčel.
2. **Vodiče.** K displeji připoj vodiče (dupont nebo připájené), dlouhé asi 10–12 cm.
3. **Čelní deska do těla.** Vodiče protáhni otvorem v čele dovnitř a čelní desku s displejem zatlač zepředu do
   rámečku, dokud nedosedne na horní doraz. Drží na tření, případně ji zajisti kapkou lepidla po stranách.
4. **Deska do dna.** Polož desku součástkami nahoru na podpěru na dně, konektorem USB-C k zadní hraně a druhým
   koncem k zarážce. Zespodu může být přichycená kouskem oboustranné pásky. Připoj vodiče z displeje.
5. **Kolík BOOT.** Zastrč kolík shora do otvoru ve víku. Má viset volně, dosedat na tlačítko BOOT a hlavička má
   být asi 0,7 mm nad víkem. Když tlačítko nereaguje, použij delší kolík, když hlavička leží na víku a tlačítko
   „nepouští", kratší.
6. **Dno.** Nasaď dno zespodu a přišroubuj ho čtyřmi šroubky M2 × 8. Pak připoj kabel USB-C zezadu.

Malý otvor vedle kolíku vede nad tlačítko RESET: v případě potřeby ho zmáčkneš kancelářskou sponkou.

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
| `rod_head_gap` | 0,7 | o kolik hlavička kolíku BOOT vyčnívá nad víko |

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
