# Změny

**Česky** · [English](CHANGELOG.en.md)

Poznámky k vydáním. Každá verze má sekce **Novinky**, **Vylepšení** a **Opravy chyb** (prázdné se vynechají).
GitHub Release bere text verze odsud a z [`CHANGELOG.en.md`](CHANGELOG.en.md) (`tools/release_notes.py`).

Než zvýšíš verzi v souboru `VERSION`, přejmenuj sekci „Připravuje se“ na novou verzi s datem
(stejně v obou souborech). Bez poznámek k nové verzi CI vydání nevytvoří.

## v0.23.11 – 2026-12-17

### Opravy chyb
- Stojánek po druhém tisku: kabel USB-C se nedal zasunout až na doraz, protože plastová koncovka narážela do zadní stěny. Kolem otvoru je teď zvenku kapsa 12,4 × 6,6 mm hluboká 1,5 mm. Víčko displeje má dole sukni, která zakryje škvíru nad podstavcem vedle výstupku displeje, a víko krytu vede až k ní. Víčko díky sukni nejde pootočit.

## v0.23.10 – 2026-12-16

### Vylepšení
- Displej 2,1" (GC9B72): pin podsvícení se už v nastavení nevybírá, je vždy GPIO 5. Jas se tak řídí podsvícením a při 0 % displej úplně zhasne (dřív šlo omylem zvolit „nepřipojeno“ a ztmavoval se jen obraz).
- Jas 0 %: displej se navíc uspí, takže úplně zhasne i u modulů, kde podsvícení s pinem BL v nule pořád slabě prosvítá.

### Opravy chyb
- ESP32-S3 s displejem 2,1" (GC9B72): stahování letadel selhávalo s hláškou „HTTP -1 (RAM: blok 22 kB)“, protože pro šifrované spojení chyběl dost velký blok paměti. Obraz se teď kreslí po polovinách, takže pro spojení zbývá o 29 kB víc.
- ESP32-S3: zásobník snímků radaru a log (57 kB) je v PSRAM, takže ve vnitřní RAM zbývá víc místa pro šifrovaná spojení. Bez PSRAM zůstává ve vnitřní RAM.
- Stránka Systém: karta CPU ukazuje u ESP32-S3 správně 2 jádra a architekturu Xtensa (dřív vždy „1 jádro (RISC-V)“), karta RAM i velikost a volné místo PSRAM.

## v0.23.9 – 2026-12-15

### Opravy chyb
- Stojánek: rámeček přesahuje 1,2 mm za víčko displeje, takže okraj za drážkou pro zuby víčka má 1,7 mm místo 0,5 mm a neulomí se.
- Stojánek po prvním tisku: kryt podstavce se tiskne víkem dolů a bez podpor. Tlačítka BOOT a RST jsou delší pružné jazýčky v rovině víka s důlkem pro prst a mezerou 1 mm, kolíčky na tlačítka desky jsou silnější a rostou svisle. Kryt se nasazuje shora a drží ho dvě pružné západky. Zadní víčko displeje má pružné oblouky se zuby, takže opravdu zacvakne. Víc vůle kolem desky ESP (0,5 mm), mezi díly (0,3 mm) a před víkem krytu. Otvor pro USB-C je menší, na míru koncovce kabelu.
- Stojánek: rámeček už nesedí na podstavci jen na tenkých klínech, stojí na plném krku v šířce podstavce (tenké stěny se nedaly vytisknout). Průchod výstupku displeje je vzadu otevřený a podstavec je hlubší (48–50 mm), aby za výstupkem zůstalo aspoň 10 mm na piny a připájené drátky. Rozměry 2,1" displeje podle měření posuvkou. Mezikruží na víčku 2,1" displeje má vybrání pro konektor FPC u okraje desky displeje.

## v0.23.8 – 2026-12-10

### Vylepšení
- ESP32-S3: webové nastavení má vlastní úlohu, takže odpovídá hned i ve chvíli, kdy zařízení stahuje data (dřív čekalo, než stahování skončí). Na stránce Systém je u volného zásobníku i úloha webu.
- ESP32-S3: obraz se do displeje posílá po větších blocích (12 řádků místo 4), takže se kreslí rychleji, a v paměti se drží 4× víc log leteckých společností (C3 zůstává kvůli paměti beze změny).

### Opravy chyb
- Po uložení nastavení se stránka znovu vrací do nastavení. Po restartu zařízení nejdřív obslouží web a teprve pak začne stahovat data; stránka „Uloženo“ čeká na odpověď déle a zkouší to i po 90 s.

## v0.23.7 – 2026-12-10

### Vylepšení
- Světlý motiv: tučně jsou i popisky letadel a údaje o nejbližším letadle na radaru a řádek „další 15 min“ u spotové ceny.

## v0.23.6 – 2026-12-10

### Vylepšení
- Světlý motiv: rychlost a vzdálenost v detailu letadla jsou psané tučně, aby byly na bílém pozadí dobře vidět.

## v0.23.5 – 2026-12-07

### Vylepšení
- Stojánek: rozměry desek ESP32-C3 a ESP32-S3 Super Mini, konektoru USB-C a poloha tlačítek BOOT a RST jsou změřené posuvkou (dřív odhad). Tlačítka jsou na deskách blízko u sebe, proto pružné jazýčky ve víku vedou od boků ke středu. Nový kótovací list `hardware/krabicka/koty-desek.xlsx` pro desky jiných výrobců.
- Stojánek: deska ESP drží bez pásky. Za zadní hranou desky jsou dvě zarážky a kryt přitlačí plášť konektoru USB-C, takže se deska nehne ani při zasouvání a vytahování kabelu.

## v0.23.5 – 2026-12-07

### Vylepšení
- Světlý motiv: nejsvětlejší barvy (žlutá, světle modrá, zelená) jsou ztmavené, aby byly na bílém pozadí čitelné (rychlost v detailu letadla, popisky letadel na radaru).

## v0.23.4 – 2026-12-04

### Vylepšení
- Světlý motiv: bledé barevné texty (rychlost, vzdálenost, svátek) mají stejný odstín v plné sytosti, takže jsou na bílém pozadí čitelné.
- Světlý motiv: v grafu spotové ceny jsou uplynulé čtvrthodiny zesvětlené místo ztmavených.

## v0.23.3 – 2026-12-04

### Vylepšení
- Světlý motiv: barevné texty a ikony mají stejné barvy jako v tmavém motivu (žlutá zůstane žlutá, zelená zelená). Bílé a šedé texty jsou na bílém pozadí černé a tmavě šedé.

## v0.23.2 – 2026-12-04

### Vylepšení
- Světlý motiv: výraznější kontrast. Šedé texty (adresa IP, datum, názvy měst na radaru) jsou tmavě šedé místo světle šedých, barevné texty tmavší a čitelné i malým písmem, žlutá je oranžová místo hnědé.

## v0.23.1 – 2026-12-04

### Vylepšení
- Světlý motiv: sytější a světlejší barvy. Barevné texty a ikony už na bílém pozadí nepůsobí vybledle a šedě (žlutá je zlatá, modrá zářivě modrá, zelená sytě zelená).

## v0.23.0 – 2026-12-04

### Novinky
- **Záložní WiFi.** V nastavení lze kromě hlavní sítě uložit i druhou (SSID a heslo). Když hlavní síť není dostupná, zařízení se připojí k záložní; na ní každých 15 minut ověří, jestli už je hlavní zase vidět, a vrátí se na ni. Do hotspotu přejde, až když nejde ani jedna. Dosavadní uložená síť zůstává po aktualizaci hlavní, záloha nastavení (s hesly) obsahuje obě sítě (`ssid2`, `pass2`).
- **Stojánek s kulatým displejem** ve složce `hardware/krabicka`: parametrický model v OpenSCADu (kulatý rámeček na nízkém podstavci, nakloněný dozadu), bez šroubků (víčko displeje a kryt podstavce na zacvaknutí), vystouplá pružná tlačítka BOOT a RESET ve víku, hotová STL pro ESP32-C3 i ESP32-S3 Super Mini a displeje 1,28" GC9A01 a 2,1" GC9B72, náhledy a návod na sestavení.

### Vylepšení
- Názvy souborů ve vydání obsahují i typ displeje: balíčky `esp32-c3-gc9a01-…`, `esp32-s3-gc9a01-…` a `esp32-s3-gc9b72-…`, firmware např. `firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin` a `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin`. Zařízení s verzí do v0.22.x se aktualizují dál: vydání obsahuje i OTA soubory se starými názvy.

## v0.22.1 – 2026-12-04

### Vylepšení
- Úvodní obrazovka po zapnutí, stránka Systém a nastavení (sekce Firmware) ukazují desku (ESP32-C3 / S3 Super Mini) a displej (např. GC9B72 2,1" 360x360). V `/api/status` jsou pole `board` a `display`.

### Opravy chyb
- Světlý motiv: otáčející se paprsek radaru letadel (a další tmavé podklady, např. kruhy radaru) se kreslil tmavě a na bílém pozadí vypadal jako kus tmavého motivu. Tmavé podkladové barvy se teď ve světlém motivu mění na světlé odstíny stejné barvy.

## v0.22.0 – 2026-12-04

### Novinky
- **ESP32-S3 Super Mini s kulatým displejem 2,1" 360×360 (GC9B72).** Nové sestavení `esp32s3_360` s vlastním balíčkem `esp32-s3-360-vX.Y.Z.zip` a OTA souborem `firmware-ota-ESP32-S3-360-vX.Y.Z.bin`. Zapojení je stejné jako u S3, navíc BL na GPIO 5 (výchozí pin podsvícení, jas podle denní doby). Obrazovky se zvětší 1,5× s vyhlazením. Návod má pro tuto variantu vlastní volbu desky.

### Vylepšení
- README a návod (7 jazyků) popisují variantu s displejem 2,1″ včetně zapojení, souborů ke stažení a řešení barev. Návod u meteoradaru nově uvádí, že ESP32-S3 ukazuje srážky za 1 h.
- Vydání už neobsahuje kopii `firmware.bin` pro ESP32-C3 se starší verzí (do v0.19.x). Zařízení od v0.20.0 stahují jen `firmware-ota-<deska>-<verze>.bin`.
- Každé vydání má poznámky (novinky, vylepšení, opravy chyb) česky i anglicky, převzaté z tohoto souboru. Po změně CHANGELOGu v main se text už vydaných verzí sám aktualizuje (workflow „Poznámky k vydání“).

## v0.21.0 – 2026-12-03

### Novinky
- **Denní a noční motiv displeje.** Vybrané obrazovky mohou ve dne používat světlý motiv (bílé pozadí, tmavý text). Barvy se pro bílé pozadí ztmaví, aby zůstaly čitelné, a loga leteckých společností se kreslí bez černého pozadí. Výchozí je jen Detail letadla; meteoradar a poznámka mají vlastní barvy.
- Přepínání motivu ve webovém nastavení: vždy tmavý (výchozí), vždy světlý, podle nastaveného času, nebo automaticky podle východu a západu slunce v místě zařízení (počítá se offline z polohy, s volitelným posunem v minutách).

### Vylepšení
- Stránka Systém ukazuje aktuální motiv displeje a dnešní východ a západ slunce.
- README a návod (7 jazyků) popisují denní a noční motiv.

### Opravy chyb
- Dokumentace: stránka Systém se obnovuje každé 3 s (návod a README uváděly 2 s).

## v0.20.0 – 2026-12-03

### Novinky
- **Podpora ESP32-S3 Super Mini.** Jeden kód, dvě sestavení (`esp32c3`, `esp32s3`); rozdíly desek jsou ve `firmware/board.h`. Na S3 se kreslí celý snímek najednou, SPI displeje běží na 80 MHz, meteoradar má 1 h historie (12 snímků), vlastní přijímač letadel se čte každé 2 s a WiFi vysílá plným výkonem.
- Vydání má soubory roztříděné podle desky: `esp32-c3-vX.Y.Z.zip` a `esp32-s3-vX.Y.Z.zip` se souborem pro první nahrání přes USB (`firmware-full-ESP32-xx-vX.Y.Z.bin`), návodem `NAHRANI.txt` a složkou pro Arduino IDE.
- Návod (7 jazyků) má volbu desky a ukazuje zapojení, soubory a nastavení jen pro vybranou desku.

### Vylepšení
- Soubory pro aktualizaci přes WiFi se jmenují podle desky a verze (`firmware-ota-ESP32-C3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-vX.Y.Z.bin`). Pro ESP32-C3 se starší verzí se přikládá i kopie `firmware.bin`.
- Arduino IDE: samostatný balíček pro každou desku s vloženou verzí; při výběru jiné desky překlad skončí srozumitelnou chybou.
