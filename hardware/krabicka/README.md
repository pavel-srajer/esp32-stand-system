# Stojánek s kulatým displejem

Tisknutelný stojánek pro zařízení z tohoto repozitáře: kulatý rámeček s displejem sedí na nízkém (12,5 mm)
hranatém podstavci, ve kterém je deska ESP32. Hlava je nakloněná o 15° dozadu, aby na displej bylo dobře
vidět i pod monitorem. Kabel USB-C vede zezadu, tlačítka **BOOT** a **RESET** jsou pružné jazýčky
přímo ve víku podstavce a celé to drží pohromadě **bez šroubků**: zadní víčko displeje i kryt podstavce
se zacvaknou.

| 1,28" GC9A01 (240×240) | 2,1" GC9B72 (360×360) |
|---|---|
| ![1,28" zepředu](nahled/gc9a01-1.28-predek.png) | ![2,1" zepředu](nahled/gc9b72-2.1-predek.png) |
| ![1,28" zezadu](nahled/gc9a01-1.28-zadek.png) | ![2,1" zezadu](nahled/gc9b72-2.1-zadek.png) |
| ![1,28" řez](nahled/gc9a01-1.28-rez.png) | ![2,1" řez](nahled/gc9b72-2.1-rez.png) |

> Firmware pro 2,1" GC9B72 je sestavení `esp32s3_360` (deska ESP32-S3 Super Mini).

## Varianty a rozměry (náklon 15°)

| Displej | Deska | Výška | Rámeček | Podstavec (š × h × v) | STL |
|---|---|---|---|---|---|
| GC9A01 1,28" | ESP32-C3 Super Mini | 52 mm | Ø 43 mm | 36 × 49 × 12,5 mm | [`stl/c3-gc9a01-1.28/`](stl/c3-gc9a01-1.28/) |
| GC9A01 1,28" | ESP32-S3 Super Mini | 52 mm | Ø 43 mm | 36 × 50 × 12,5 mm | [`stl/s3-gc9a01-1.28/`](stl/s3-gc9a01-1.28/) |
| GC9B72 2,1" | ESP32-C3 Super Mini | 73 mm | Ø 64 mm | 39 × 48 × 12,5 mm | [`stl/c3-gc9b72-2.1/`](stl/c3-gc9b72-2.1/) |
| GC9B72 2,1" | ESP32-S3 Super Mini | 73 mm | Ø 64 mm | 39 × 49 × 12,5 mm | [`stl/s3-gc9b72-2.1/`](stl/s3-gc9b72-2.1/) |

Desky C3 a S3 se liší rozměry (22,70 × 17,80 vs. 23,60 × 18,05 mm) a polohou tlačítek, proto se liší lůžko desky
v předním dílu a tlačítka v krytu.

Rámeček stojí na plném krku v šířce podstavce. Průchod výstupku displeje do podstavce je vzadu otevřený
a za výstupkem zůstává aspoň 10 mm volného místa (`pin_room`) na piny nebo připájené drátky, než začne
deska ESP. Proto je podstavec hlubší než výchozích 40 mm.

## Díly a tisk

V každé složce `stl/<deska>-<displej>/` je:

| Soubor | Co to je | Jak tisknout |
|---|---|---|
| `front.stl` | rámeček displeje a podstavec v jednom kuse (vrch podstavce za rámečkem je otevřený) | čelem dolů (už je otočený), bez podpor |
| `disc.stl` | zadní víčko displeje, přitlačí displej k rámečku | vnější stranou dolů |
| `cover.stl` | kryt podstavce: víko s pružnými tlačítky BOOT a RST + zadní stěna s otvorem pro USB-C a dvěma západkami | víkem dolů (už je otočený), kolíčky a západky rostou nahoru, bez podpor |

Žádný díl nepotřebuje podpory a všechno se vejde na podložku 220 × 220 mm. Čelo předního dílu leží na
podložce, takže bude hladké (na texturovaném plátu dostane jeho texturu).

**Tlačítka:** ve víku jsou vedle sebe dva jazýčky dlouhé 14 mm, proříznuté ze tří stran 1 mm širokou
mezerou a ztenčené na 1,4 mm, takže pruží. Ohyb mají vpředu, volný konec nad tlačítkem desky. Tlačítka jsou
v rovině víka, poznáš je podle důlku pro prst a popisku na jazýčku. Zespodu má každý jazýček kolíček Ø 3,6 mm
(u kořene zesílený), který při stisku zmáčkne tlačítko na desce. V klidu je mezi kolíčkem a tlačítkem 0,3 mm
vůle, aby tlačítko nezůstalo stisknuté. Kryt se tiskne víkem dolů, takže kolíčky rostou svisle a nepotřebují
podpory.

### Nastavení pro Ender 3 V2 Neo a PETG

| | |
|---|---|
| tryska | 0,4 mm |
| vrstva | 0,2 mm (kryt klidně 0,16 mm kvůli jazýčkům) |
| teplota trysky / podložky | 235–240 °C / 75–80 °C |
| ventilátor | 30–50 % (u můstků nad okénky a otvory klidně víc) |
| perimetry / výplň | 3 / 20 %; kryt 100 % výplň nebo aspoň 4 perimetry (jazýčky a západky) |
| rychlost | 40–50 mm/s, první vrstva 20 mm/s |
| retrakce | 5–6 mm při 40 mm/s (Bowden), PETG jinak táhne vlásky |
| přilnavost | PETG drží na plátu Enderu dobře, na hladkém PEI použij tenkou vrstvu lepidla jako separátor |

Než vytiskneš všechno, vyplatí se vytisknout přední díl a `disc.stl`: ověříš, jestli displej sedí v rámečku
a víčko zacvakne (má jít ztuha).

## Co budeš potřebovat

- displej a desku propojené **připájenými drátky** (asi 6–8 cm, nejlépe silikonové lanko 28–30 AWG);
  zapojení je v hlavním [README](../../README.md#zapojení),
- žádné šrouby ani lepidlo; volitelně 4 samolepicí nožičky.

## Sestavení

1. **Drátky.** Připájej drátky k displeji (do plošek výstupku, drátky veď ze zadní strany displeje
   dozadu k desce; vejde se i rovná kolíková lišta s piny dozadu) a k desce.
   Pod deskou nesmí nic trčet víc než 1,5 mm (výška podpěry).
2. **Displej.** Otevřeným vrchem podstavce vlož displej zezadu sklem do rámečku, výstupkem s drátky dolů
   do průchodu do podstavce. Průchod je vzadu otevřený, takže výstupek s piny a drátky projede zezadu.
3. **Víčko displeje.** Zatlač víčko zezadu do rámečku, až zacvakne do drážky. Okraj víčka má čtyři pružné
   oblouky se zuby (0,6 mm), které se při zatlačení prohnou dovnitř a zapadnou do drážky. Mezikruží na víčku
   tlačí na okraj desky displeje. Ven jde víčko vypáčit zářezem nahoře. Dole má víčko sukni, která zapadne
   do průchodu krkem a zakryje škvíru nad podstavcem; víčko proto jde vložit jen jedním směrem a nepootočí se.
   U 2,1" displeje má mezikruží nahoře vybrání pro konektor FPC, který je na desce u okraje naproti výstupku.
4. **Deska.** Polož desku součástkami nahoru na podpěru v podstavci, anténou dopředu k zarážce a konektorem
   USB-C dozadu. Vpředu ji drží zarážka a boční lišty, vzadu dvě zarážky vedle konektoru USB-C (kolem desky
   je 0,5 mm vůle).
5. **Kryt.** Nasaď kryt shora: zadní stěnou za konektor USB-C, přední hranou víka těsně za rámeček, a zatlač,
   až obě západky cvaknou do okének v bocích a víko dosedne na lišty. Zezadu zasouvat nejde, kolíčky
   tlačítek by narazily do konektoru USB-C. Přítlak na spodku víka dosedne na plášť konektoru USB-C a drží
   desku dole, takže se nehne ani při zasouvání a vytahování kabelu. V průchodu krkem víko pokračuje dopředu
   až k sukni víčka displeje. Připoj kabel USB-C: otvor 9,6 × 4,2 mm je na míru kovové koncovce a zvenku
   je kolem něj kapsa 12,4 × 6,6 mm hluboká 1,5 mm pro plastovou koncovku, aby konektor dojel až na doraz.

Kryt jde ven, když malým plochým šroubovákem zatlačíš zuby západek přes okénka v bocích dovnitř a kryt
zvedneš nahoru.

Když tlačítko nereaguje, kolíček nedosáhne: zmenši v OpenSCADu `key_gap` (např. na 0,1). Když tlačítko
zůstává stisknuté, zvětši ho. Pokud je obraz otočený vzhůru nohama, stačí to změnit ve firmwaru
(`setRotation`), krabičku není potřeba měnit.

## Úpravy v OpenSCADu

Model je v [`krabicka.scad`](krabicka.scad). Otevři ho v [OpenSCAD](https://openscad.org/) a v panelu Customizer
nastav, co potřebuješ. Nejdůležitější parametry:

| Parametr | Výchozí | Význam |
|---|---|---|
| `board` | `C3` | deska `C3` nebo `S3` |
| `display` | `GC9A01_128` | displej `GC9A01_128` nebo `GC9B72_21` |
| `tilt` | 15 | náklon hlavy dozadu od svislice (°), 0 = svisle |
| `box_depth` | 40 | nejmenší hloubka podstavce (prohloubí se kvůli `pin_room`) |
| `pin_room` | 10 | volné místo za výstupkem displeje na piny a drátky (mm) |
| `disp_t_override` | 0 | změřená tloušťka modulu displeje, když se liší od tabulky |
| `fit` | 0,3 | vůle mezi díly (čím přesnější tiskárna, tím menší) |
| `board_gap` | 0,5 | vůle mezi deskou ESP a zarážkami kolem ní |
| `lid_gap` | 0,8 | mezera mezi přední hranou víka a rámečkem |
| `snap` | 0,6 | jak hluboko zuby víčka displeje zacvaknou do drážky |
| `clip_bump` | 0,6 | jak hluboko zapadnou zuby západek krytu |
| `key_gap` | 0,3 | vůle mezi kolíčkem jazýčku a tlačítkem na desce |
| `key_d`, `peg_d` | 5, 3,6 | průměr důlku pro prst a kolíčku pod jazýčkem |
| `tongue_len`, `slot` | 14, 1 | délka jazýčku a šířka prořezu kolem něj |
| `tongue_t` | 1,4 | tloušťka jazýčku (tenčí = měkčí tlačítko) |
| `usb_press_gap` | 0 | mezera mezi přítlakem v krytu a pláštěm USB-C; když deska v krytu hraje, dej −0,2 |
| `label` | `true` | vyrýt nápisy BOOT a RST do víka |

OpenSCAD po vykreslení vypíše výšku stojánku a rozměry podstavce. Díly vyexportuješ přepnutím `part`
(F6, Export STL), nebo spusť `./build.sh` (např. `TILT=10 ./build.sh`), který vygeneruje STL všech variant
a náhledy.

## Z čeho jsou rozměry

| Díl | Rozměr | Zdroj |
|---|---|---|
| GC9A01 1,28" | DPS 38 × 45,5 mm, tloušťka 4,5 mm, aktivní plocha Ø 32,4 mm | [datasheet 1,28" TFT](https://cdn.shopify.com/s/files/1/1509/1638/files/1_28inchTFT_datasheet.pdf), [ProtoSupplies](https://protosupplies.com/product/ips-lcd-128-round-pcb-gc9a01/) |
| GC9A01 1,28" | doporučené okno Ø 33 mm | [lcddisplay.co](https://lcddisplay.co/en/1-28-240x240-circular-display-spi-interface/) |
| GC9B72 2,1" | DPS 59,37 × 67,42 mm, výstupek 30,49 mm | změřeno posuvkou (2026-12-15) |
| GC9B72 2,1" | sklo Ø 55,92, aktivní Ø 52,92, tloušťka 3,51 mm, 10 kolíků (výkres 59,24 × 67,47, výstupek 30) | výkres výrobce (TZT) |
| ESP32-C3 Super Mini | DPS 22,70 × 17,80 × 0,90 mm, USB-C přečnívá 1,63 mm, tlačítka 9,19 mm od hrany s USB-C a 5,72 mm od boku, BOOT vlevo | změřeno posuvkou (deska TENSTAR ROBOT), [`koty-desek.xlsx`](koty-desek.xlsx) |
| ESP32-S3 Super Mini | DPS 23,60 × 18,05 × 1,09 mm, USB-C přečnívá 1,76 mm, tlačítka 8,68 mm od hrany s USB-C a 5,05 mm od boku, BOOT vlevo | změřeno posuvkou, [`koty-desek.xlsx`](koty-desek.xlsx) |

Rozměry desek jsou změřené na konkrétních kusech. Desky Super Mini od jiných výrobců se můžou lišit hlavně
polohou tlačítek. Pak vyplň kótovací list [`koty-desek.xlsx`](koty-desek.xlsx) (obrázek s kótami je
[`koty-desek.png`](koty-desek.png)) a hodnoty přepiš do funkce `board_dims()` v `krabicka.scad`.
Rozměry displejů jsou ve funkci `disp_dims()`.

Odhadnutá zůstává jen **šířka výstupku s kolíky u 1,28" displeje** (18 mm; podle ní je široký průchod
z rámečku do podstavce).
