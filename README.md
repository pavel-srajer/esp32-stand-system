# esp32-stand-system

**Česky** · [English](README.en.md)

Stolní displej na **ESP32-C3 Super Mini** nebo **ESP32-S3 Super Mini** s kulatým displejem **GC9A01 1,28"** (240×240), u S3 i s větším **2,1" GC9B72** (360×360):
letadla v okolí (ADS-B) s logem a trasou, předpověď a upozornění na počasí, animovaný meteoradar ČHMI
s vyhodnocením „kdy u tebe začne pršet“, spotová cena elektřiny a hodiny se jmeninami.
Nastavuje se z telefonu přes WiFi hotspot a sám se aktualizuje z GitHub Releases (OTA).
Rozhraní je **česky, anglicky, německy, italsky, portugalsky, španělsky a vietnamsky**.

Podrobný návod s obrázky (7 jazyků, přepínač nahoře): [`docs/navod.html`](docs/navod.html)

## Obrazovky a ovládání

Ovládá se jedním tlačítkem **BOOT** připájeným na desce (GPIO 9 u C3, GPIO 0 u S3):

- **Krátký stisk:** další zapnutá obrazovka.
- **Dlouhý stisk (0,7–5 s):** akce podle obrazovky, viz tabulka.
- **Držet 5 s:** konfigurační hotspot. Během držení se po obvodu plní oranžový kruh.

| Obrazovka | Co ukazuje | Dlouhý stisk |
|---|---|---|
| **Radar letadel** | letadla kolem domova, barva podle výšky, dole nejbližší letadlo | dosah 10 / 25 / 50 / 100 km |
| **Detail letadla** | logo a název společnosti, volací znak, trasa (PRG → LHR), typ, registrace, výška, rychlost, kurz, vzdálenost. Co se zobrazí, se volí na webu. Letadla v dosahu se mohou automaticky střídat (interval na webu) | další letadlo |
| **Předpověď** | aktuální počasí s ikonou a upozornění (začne pršet za X min, mráz, náledí, silný vítr, bouřky, sněžení, horko), výhled na 2–8 h | obnovit |
| **Meteoradar ČHMI** | animace srážek za posledních 30 min (na S3 za 1 h) na obrysové mapě. Dole je vyhodnocení, např. „Déšť 12 km Z, dorazí asi za 25 min“, a rychlost a směr postupu | poloměr 25 / 50 / 100 / 200 km |
| **Měření ze stanice ČHMI** | teplota, vlhkost, tlak, vítr, srážky (ve výchozím stavu vypnuté) | obnovit |
| **Hodiny** | čas, datum, kdo má svátek, státní svátky (i Velikonoce), teplota, počet letadel (jen když je zapnutý i Radar nebo Detail), IP adresa | obnovit |
| **Spotová cena elektřiny** | aktuální čtvrthodina v Kč/kWh (na 3 desetinná místa), další čtvrthodina, graf dne po 15 min, nejlevnější a nejdražší čas (ve výchozím stavu vypnutá) | zítřek na 30 s |
| **Levná elektřina** | až 3 nejlevnější okna podle nastavení (např. pračka 2 h mezi 8–22 h, auto 4 h přes noc): čas od–do, dnes/zítra, průměrná cena. Okno, které právě běží, svítí zeleně (ve výchozím stavu vypnutá) | – |
| **Poznámka** | vlastní text ze stránky Systém s volitelnou barvou textu a pozadí, velikostí, tučným písmem, kurzívou, podtržením a blikáním. Text se zalomí do kruhu (ve výchozím stavu vypnutá) | ukončí blikání |

- Po zapnutí se na 3 s ukáže **úvodní obrazovka** s verzí firmwaru, deskou (ESP32-C3 / S3 Super Mini) a displejem (např. „GC9B72 2,1" 360x360“). WiFi se mezitím už připojuje.
- Barvy letadel podle výšky: zelená < 900 m, žlutá < 3 km, oranžová < 6 km, růžová < 9 km, modrá výš, šedá = na zemi.
- **Červená tečka** nahoře znamená, že není připojená WiFi.
- **Denní a noční motiv** (nastavuje se na webu): ve dne mohou vybrané obrazovky, např. Detail letadla, přejít na bílé pozadí s tmavým textem. Barvy se ztmaví, aby byly na bílé čitelné, a loga společností se kreslí bez černého pozadí. Přepíná se ručně, podle času nebo podle východu a západu slunce.
- **Upozornění na zajímavá letadla** (zapíná se na webu): nouzový squawk 7500/7600/7700, vojenská letadla nebo letadla z tvého seznamu. Na radaru blikají červeně, displej se přepne na jejich detail s červeným štítkem (např. „7700 NOUZE“) a blikajícím okrajem. Krátký stisk upozornění potvrdí.

## První nastavení (hotspot)

1. Po prvním zapnutí zařízení vytvoří **otevřenou WiFi `Letadla-XXXX`**. Na displeji je QR kód, kterým se k ní telefon připojí.
2. Telefon by měl sám otevřít stránku s nastavením. Když ne, otevři **http://192.168.4.1**.
3. Nahoře vyber **jazyk**, pak svou WiFi a heslo, polohu domova (střed radaru) a meteostanici ČHMI. Dej **Uložit**.
4. Zařízení se restartuje a připojí k síti.

Nastavení se ukládá do flash paměti a aktualizace ho nesmažou. Později ho otevřeš:
- v prohlížeči na **IP adrese zařízení** (je vidět dole na obrazovce Hodiny),
- nebo podržením tlačítka 5 s, které znovu spustí hotspot.

Když se zařízení po zapnutí třikrát nepřipojí k uložené WiFi (asi 1 min, se záložní sítí asi 2 min), přepne se samo do hotspotu. Pokud v hotspotu 5 minut nikdo nic nenastaví, zkusí znovu uloženou WiFi.

**Záložní WiFi:** v nastavení lze kromě hlavní sítě uložit i druhou (např. hotspot v mobilu). Když hlavní síť není dostupná, zařízení se připojí k záložní; když nejde ani ta, zkouší je střídavě. Na záložní síti každých 15 minut ověří, jestli už je hlavní zase vidět, a případně se na ni vrátí. Prázdný název záložní sítě = bez zálohy. Po aktualizaci zůstává dosavadní síť jako hlavní.

## Webové nastavení

| Sekce | Co se tam nastavuje |
|---|---|
| **Jazyk** | čeština / English / Deutsch / Italiano / Português / Español / Tiếng Việt (displej i web). Jmeniny jsou jen česky, státní svátky se překládají |
| **WiFi** | síť ze seznamu nalezených, heslo; volitelně **záložní síť** (SSID a heslo) |
| **Poloha** | souřadnice, nebo kliknutí do mapy (OpenStreetMap) či vyhledání adresy. Mapa jde jen tehdy, když je telefon online (v domácí síti). Při kliknutí se sama vybere nejbližší stanice ČHMI. Tlačítko **📍 Moje poloha** dá na stránce `http://` (zařízení) jen přibližnou polohu podle IP adresy – zpřesni ji kliknutím do mapy nebo adresou. Podle této polohy se počítá radar letadel, meteoradar i předpověď Open-Meteo |
| **Obrazovky** | které obrazovky se zobrazují a **v jakém pořadí** (přetažením za úchyt ☰), dosah radaru letadel (10–100 km), poloměr meteoradaru (25–200 km), automatické přepínání (vypnuto / 10–60 s; po stisku tlačítka minutu pauza), podklad mapy pro oba radary (žádný / hranice a města / hranice, řeky a města) |
| **Detail letadla** | které údaje se zobrazí (logo, název společnosti, trasa, typ a registrace, výška v m, ft a FL, rychlost a kurz, vzdálenost a směr, pořadí), automatické přepínání letadel v dosahu (vypnuto / každých 3–30 s), jednotky rychlosti (km/h, kt, mph), zobrazení trasy (IATA PRG → LHR / ICAO LKPR → EGLL / město / název letiště) |
| **Zdroj dat o letadlech** | Automaticky (vlastní přijímač → adsb.fi → adsb.lol), jen vlastní přijímač, jen adsb.fi nebo jen adsb.lol. Adresa vlastního přijímače (adsb-feeder/ADSB.im, readsb, tar1090, ultrafeeder): stačí IP, doplní se `:8080/data/aircraft.json`; jiný port nebo cestu zadej celou s `http://`. Vlastní přijímač se čte každých 5 s |
| **Spotová cena elektřiny** | zdroj dat (spotovaelektrina.cz nebo spotovky.cz; když zvolený nejde, použije se automaticky druhý), přirážka v Kč/kWh (distribuce, poplatky) a DPH v %. Při 0 a 0 je to holá burzovní cena. **Nejlevnější okna** (až 3): název, délka 15 min – 8 h a povolený čas od–do (i přes půlnoc; 00:00–00:00 = kdykoli). Hledá se v dnešních a po 13:00 i zítřejších cenách, s přirážkou a DPH |
| **Upozornění na zajímavá letadla** | nouzový squawk, vojenská letadla, vlastní seznam (registrace `OK-NEP`, typ `A388`, hex `49d3c1` nebo začátek volacího znaku `CSA`, oddělené čárkou) a co se stane u nového letadla (přepnout na detail a blikat 15–300 s, nebo jen označit). Funguje s vlastním přijímačem i s internetem; vojenská letadla z internetu se berou ze seznamu adsb.fi `/v2/mil` (každé 2 min). Stejné letadlo se ohlásí znovu nejdřív za 30 min |
| **Noční restart** | vypnuto / jen když dochází paměť (největší volný blok RAM pod 8–32 kB) / každou noc, v kolik hodin. Proběhne v prvních minutách zvolené hodiny, nejdřív hodinu po zapnutí; na stránce Systém je pak v řádku Poslední restart „plánovaný noční restart“ |
| **Přihlášení do webového rozhraní** | uživatel a heslo (HTTP Basic). Prázdné heslo = bez přihlášení. U jména nezáleží na velikosti písmen, heslo může mít diakritiku. Pole prohlížeč sám nevyplňuje. V hotspotu (BOOT 5 s) se přihlášení nevyžaduje, takže zapomenuté heslo jde zrušit zaškrtnutím „Zrušit heslo“ |
| **Meteostanice ČHMI** | stanice pro obrazovku Měření (14 hlavních, nebo vlastní WSI kód) |
| **Jas displeje** | den / večer / noc se začátkem a jasem v %, pin podsvícení. V noci pod 30 % první stisk tlačítka rozsvítí displej na 30 s |
| **Denní / noční motiv** | světlý motiv (bílé pozadí, tmavý text) ve dne, tmavý v noci. Přepínání: vždy tmavý (výchozí) / vždy světlý / podle času (světlý od, tmavý od) / automaticky podle východu a západu slunce v místě zařízení (počítá se offline z polohy, volitelný posun v minutách). Zaškrtnutím se vybere, které obrazovky světlý motiv používají (výchozí jen Detail letadla; meteoradar a poznámka mají vlastní barvy) |
| **Čas (NTP)** | hlavní a záložní NTP server (výchozí `pool.ntp.org`, `time.google.com`) |
| **Firmware** | verze, automatické aktualizace, tlačítko „Zkontrolovat a nainstalovat“ |

Tlačítko **Uložit a restartovat** uloží nastavení a restartuje zařízení. Stránka počká, až zařízení znovu naběhne (pár sekund), a sama se vrátí do nastavení; při zapnutém hesle ukáže, pod jakým jménem se přihlásit. Při prvním nastavení přes hotspot se zařízení přesune do domácí sítě a stránku stačí zavřít.

**Jas a pin podsvícení:**
- **Modul s pinem BL/BLK:** připoj ho na volný GPIO (u C3 5, 6, 7, 20 nebo 21, u S3 5–9 nebo 11–13) a vyber ho v nastavení. Jas se pak řídí PWM podsvícením. Displej 2,1″ (GC9B72) pin BL má, ve variantě `esp32s3_360` je výchozí GPIO 5.
- **Modul bez pinu BL** (většina 7pinových): podsvícení svítí stále a ztmavuje se jen obraz. Černé pozadí proto dál slabě prosvítá.

**Systémové informace** (`http://<IP zařízení>/system`) se obnovují každé 3 s. Ukazují:
- desku a displej, pro které je firmware sestavený (např. ESP32-S3 Super Mini, GC9B72 2,1" 360x360; v JSON `board` a `display`),
- teplotu čipu, vytížení CPU, RAM (volno, minimum, největší blok) a flash,
- WiFi (signál, kanál, IP), dobu běhu a důvod posledního restartu,
- stav všech zdrojů dat (ADS-B, předpověď, meteoradar, loga, trasy, cena elektřiny), nejlevnější okna, zajímavá letadla v dosahu, NTP a aktualizací, aktuální motiv displeje (světlý / tmavý, dnešní východ a západ slunce),
- **vlastní přijímač ADS-B** (když se čte): letadla s polohou / celkem, nejvzdálenější letadlo teď, rekord dosahu dnes, zprávy za sekundu a průměrný signál (dBFS),
- **zálohu nastavení**: „Stáhnout zálohu“ uloží vše do souboru JSON (volitelně i s hesly WiFi a webu), „Obnovit ze souboru“ ho nahraje zpět (i do jiného zařízení) a zařízení se restartuje. API: `GET /api/config[?secrets=1]`, `POST /api/config`.

Nahoře je sekce **Obrazovka**: ukazuje, co je právě na displeji, a tlačítky přepneš na kteroukoli zapnutou obrazovku. Pod ní je pole **Poznámka**: tlačítkem „Uložit a zobrazit“ se text uloží (bez restartu) a hned se ukáže na displeji. Nastavit jde barva textu a pozadí, maximální velikost (velká / střední / malá; když se text nevejde, zmenší se), **tučné**, *kurzíva*, podtržení a **blikání** (pomalé nebo rychlé, střídají se barvy). Blikající poznámka zůstane na displeji, dokud ji nepotvrdíš stiskem tlačítka. Barvy se zaokrouhlí na 256barevnou paletu displeje. Znaky, které písmo neumí (emoji), se vynechají. Automatické přepínání se pak na minutu pozastaví. Totéž ve formátu JSON vrací `/api/status`, přepnout jde i přes `/api/screen?s=<číslo>`.

## Aktualizace firmwaru (OTA z GitHubu)

- Zařízení minutu po startu a pak jednou denně zkontroluje `releases/latest` tohoto repozitáře. Ve webovém nastavení je i tlačítko **„Zkontrolovat a nainstalovat nejnovější verzi“**.
- Když najde novější verzi a jsou zapnuté **automatické aktualizace** (výchozí stav), **restartuje se a stáhne ji hned po startu**. V tu chvíli je RAM volná pro šifrované spojení na server GitHubu. Na displeji je „Aktualizace“ s procenty.
- Přesměrování GitHubu na server se soubory (`release-assets.githubusercontent.com`) si zařízení zjistí samo a první spojení zavře. Je tak otevřené vždy jen jedno šifrované spojení. Stažení se při neúspěchu zkusí až třikrát a během aktualizace web odpovídá jen krátkou stránkou „Aktualizuji…“.
- Paměť má dva oddíly pro program. Když se stahování přeruší, běží dál stará verze a další pokus přijde za den.
- Repozitář musí být **veřejný**, protože zařízení se ke GitHub API připojuje bez tokenu.
- Lokálně sestavený firmware (verze `dev`) se automaticky nepřepisuje, tlačítko na webu ale funguje.

### Jak vydat novou verzi

Do [`CHANGELOG.md`](CHANGELOG.md) a [`CHANGELOG.en.md`](CHANGELOG.en.md) zapiš poznámky k nové verzi (novinky, vylepšení, opravy chyb; z nich se složí text vydání), pak změň číslo v souboru **`VERSION`** (např. `0.11.0`) a pushni do `main`. Jde to i v editoru na GitHubu. Číslo musí stoupat. GitHub Actions (`.github/workflows/firmware.yml`) pak vytvoří tag `v0.11.0` a Release se soubory roztříděnými podle desky:

| Soubor | K čemu |
|---|---|
| `esp32-c3-gc9a01-vX.Y.Z.zip` | ESP32-C3: složka `esp32-c3-gc9a01/` s `firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin` pro první nahrání přes USB (adresa `0x0`), návodem `NAHRANI.txt` a složkou `arduino/firmware/` pro Arduino IDE (s vloženou verzí a deskou) |
| `esp32-s3-gc9a01-vX.Y.Z.zip` | ESP32-S3: totéž pro S3 (`firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin`, `NAHRANI.txt`, `arduino/firmware/`) |
| `esp32-s3-gc9b72-vX.Y.Z.zip` | ESP32-S3 s displejem 2,1" 360×360 (GC9B72): totéž (`firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin`, `NAHRANI.txt`, `arduino/firmware/`) |
| `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin` | ESP32-C3: aktualizace přes WiFi (OTA), stahují si ho zařízení sama |
| `firmware-ota-ESP32-S3-GC9A01-vX.Y.Z.bin` | ESP32-S3: aktualizace přes WiFi (OTA), stahují si ho zařízení sama |
| `firmware-ota-ESP32-S3-GC9B72-vX.Y.Z.bin` | ESP32-S3 s displejem 2,1": aktualizace přes WiFi (OTA) |
| `firmware-ota-ESP32-C3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-360-vX.Y.Z.bin` | přechodné kopie se starými názvy (bez displeje) pro zařízení s verzí do v0.22.x, která hledají jen tyto názvy. Po aktualizaci už stahují soubory s displejem v názvu. |

Ruční push tagu `vX.Y.Z` funguje taky. Každý push do `main` se automaticky zkusí přeložit. Před překladem běží kontroly, které při chybě vydání zastaví:
- `tools/check_web_js.py` – syntaxe JavaScriptu webových stránek ve všech 7 jazycích (chybný znak v překladu by rozbil mapu a ovládání),
- `tools/make_i18n.py --strict` – každý text má překlad do pt / es / vi se stejnými `%s`/`%d` a `firmware/i18n_extra.h` je aktuální,
- `tools/make_docs.py --strict` – každý odstavec návodu má překlad do všech jazyků a `docs/navod.html` je aktuální,
- `tools/release_notes.py` – nová verze v `VERSION` má poznámky v `CHANGELOG.md` i `CHANGELOG.en.md`; při vydání z nich složí text GitHub Release.

## Zapojení

| Displej | ESP32-C3 Super Mini | ESP32-S3 Super Mini |
|---|---|---|
| VCC | 3V3 | 3V3 |
| GND | GND | GND |
| RST | GPIO 0 | **GPIO 2** (nebo přímo 3V3) |
| CS | GPIO 1 | GPIO 1 |
| DC | GPIO 10 | GPIO 10 |
| SDA (MOSI) | GPIO 3 | GPIO 3 |
| SCL (SCLK) | GPIO 4 | GPIO 4 |
| BL (pokud je) | volitelně GPIO 5/6/7/20/21 | volitelně GPIO 5–9/11–13 |
| tlačítko BOOT (na desce) | GPIO 9 | GPIO 0 |

**ESP32-S3:** zapojení je stejné jako u C3, jen RST displeje jde na GPIO 2. Na GPIO 0 je u S3 tlačítko BOOT a jeho stisk by displej resetoval. Podsvícení nedávej na GPIO 19/20, ty patří USB.

**ESP32-S3 s kulatým displejem 2,1" 360×360 (řadič GC9B72, modul s piny GND VCC SCL SDA RST DC CS BL SDO TE):** stejné zapojení jako u S3 výše, navíc **BL → GPIO 5** (výchozí pin podsvícení, jas se řídí PWM podle denní doby). SDO a TE se nezapojují. Je to samostatné sestavení (`esp32s3_360`, balíček `esp32-s3-gc9b72-…`): obrazovky se kreslí v 240×240 a při odeslání na displej se zvětší 1,5× s vyhlazením, takže rozvržení zůstává stejné. SPI displeje běží na 40 MHz.

Piny a další rozdíly desek jsou ve `firmware/board.h`, konfigurace displeje ve `firmware/display.h`.

### Rozdíly ESP32-C3 a ESP32-S3

Kód je společný, deska se pozná při sestavení podle čipu (PlatformIO `esp32c3` / `esp32s3`, v Arduino IDE podle vybrané desky). Displej 2,1″ GC9B72 má vlastní sestavení `esp32s3_360` (makro `FW_BOARD_ESP32S3_360`).

| | ESP32-C3 Super Mini | ESP32-S3 Super Mini |
|---|---|---|
| Procesor | 1 jádro 160 MHz | 2 jádra 240 MHz s FPU |
| Animace radaru | 6 snímků (30 min) | 12 snímků (1 h) |
| SPI displeje | 40 MHz | 80 MHz (plynulejší animace) |
| Vlastní přijímač letadel | každých 5 s | každé 2 s |
| Cache tras letadel | 6 | 12 |
| Vysílací výkon WiFi | snížený (špatná anténa) | plný |
| Soubory v Release | `esp32-c3-gc9a01-vX.Y.Z.zip`, OTA `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin` | `esp32-s3-gc9a01-vX.Y.Z.zip`, OTA `firmware-ota-ESP32-S3-GC9A01-vX.Y.Z.bin` |

Sestavení S3 je pro běžnou variantu se 4 MB flash a 2 MB PSRAM (čip ESP32-S3FH4R2) a funguje i na deskách s větší flash. Veřejná API letadel (15 s), radar ČHMI (5 min) a počasí (10 min) se stahují stejně často na obou deskách, častěji data nevycházejí nebo to API nedovolí.

### Krabička

Tisknutelný stojánek (kulatý rámeček s displejem na nízkém podstavci, nakloněný dozadu, USB-C zezadu, vystouplá pružná tlačítka BOOT a RESET ve víku, bez šroubků) je ve složce
[`hardware/krabicka`](hardware/krabicka/README.md): parametrický model v OpenSCADu, hotová STL pro ESP32-C3 i ESP32-S3
Super Mini a displeje 1,28" GC9A01 a 2,1" GC9B72, náhledy a návod na sestavení.

![Krabička](hardware/krabicka/nahled/gc9a01-1.28-predek.png)

## První nahrání přes USB

**A) Hotový obraz z Release (nejjednodušší).** Stáhni balíček pro svou desku, `esp32-c3-gc9a01-vX.Y.Z.zip` nebo `esp32-s3-gc9a01-vX.Y.Z.zip`, rozbal ho a soubor `firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin` nebo `firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin` nahraj na adresu `0x0` v prohlížeči přes https://espressif.github.io/esptool-js/, nebo příkazem:

```bash
esptool.py --chip esp32c3 write_flash 0x0 esp32-c3-gc9a01/firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin   # ESP32-C3
esptool.py --chip esp32s3 write_flash 0x0 esp32-s3-gc9a01/firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin   # ESP32-S3
esptool.py --chip esp32s3 write_flash 0x0 esp32-s3-gc9b72/firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin   # ESP32-S3 + 2,1" GC9B72
```

**B) Arduino IDE.** Stáhni z Release balíček pro svou desku (`esp32-c3-gc9a01-vX.Y.Z.zip`, `esp32-s3-gc9a01-vX.Y.Z.zip` nebo `esp32-s3-gc9b72-vX.Y.Z.zip` pro displej 2,1"), rozbal ho a otevři `arduino/firmware/firmware.ino`. Při výběru jiné desky v Arduino IDE překlad skončí chybou s popisem, co vybrat. Kód je v `.cpp`/`.h` souborech ve stejné složce. Soubor `fw_version.h` nese číslo verze, takže fungují i automatické aktualizace.
- Deska (esp32 od Espressif 2.0.17): **ESP32C3 Dev Module**, *USB CDC On Boot: Enabled*, *Partition Scheme: Minimal SPIFFS (1.9MB APP with OTA)*, *Flash Mode: DIO*.
- Pro ESP32-S3: **ESP32S3 Dev Module**, *USB CDC On Boot: Enabled*, *Flash Size: 4MB*, *PSRAM: QSPI PSRAM*, *Partition Scheme: Minimal SPIFFS (1.9MB APP with OTA)*, *Flash Mode: DIO*.
- Knihovny: **LovyanGFX 1.2.7**, **ArduinoJson 7.2.1**, **PNGdec 1.1.7**.

**C) PlatformIO**

```bash
pio run -e esp32c3 -t upload && pio device monitor   # ESP32-C3
pio run -e esp32s3 -t upload && pio device monitor   # ESP32-S3
pio run -e esp32s3_360 -t upload && pio device monitor   # ESP32-S3 + 2,1" GC9B72
```

Pokud se deska nechce nahrávat, podrž BOOT, stiskni RESET a BOOT pusť.

## Zdroje dat

Všechny jsou zdarma a bez registrace.

| Data | Zdroj | Jak často |
|---|---|---|
| Letadla (ADS-B) | jen když je zapnutý Radar, Detail nebo upozornění (Hodiny pak ukazují i počet letadel; se samotnými Hodinami se letadla nestahují). Vlastní přijímač v domácí síti (`aircraft.json`, 5 s), jinak [adsb.fi](https://adsb.fi) (open data, osobní nekomerční použití), záložně [adsb.lol](https://adsb.lol) (bez klíče max. 500 dotazů/den). Server, který odpoví 429 nebo 403, se na 1–10 min vynechá. airplanes.live od 11/2026 bez registrace odpovídá 403, proto se už nepoužívá | 15 s |
| Loga společností | [Jxck-S/airline-logos](https://github.com/Jxck-S/airline-logos), 90×90 PNG podle ICAO kódu z volacího znaku (CSA123 → CSA) | při zobrazení; v RAM komprimovaně ~8 log a **trvale ve flash ~120 log** (přežijí restart, stahuje se jen nové logo). Jednou týdně jeden dotaz na GitHub, jestli se sbírka změnila; pokud ano, každé logo se při dalším zobrazení ověří podmíněným dotazem (nezměněné se nestahuje) |
| Názvy společností | [Virtual Radar Server standing data](https://github.com/vradarserver/standing-data) (CC0), 5 905 společností podle ICAO kódu. Uložené ve firmwaru, generuje `tools/make_airlines.py` | – |
| Trasa letu | [adsb.lol routeset](https://api.adsb.lol) (ověří trasu proti poloze letadla, u nevěrohodné „?“), záložně [adsbdb.com](https://www.adsbdb.com) | při zobrazení, 6 v paměti |
| Předpověď | [Open-Meteo](https://open-meteo.com): aktuální stav, srážky po 15 min na 2 h, hodinová a denní předpověď | 15 min |
| Meteoradar | ČHMI, kompozit max. odrazivosti `maxz/png_masked`, posledních 6 snímků po 5 min. Názvy se počítají z času (UTC), stahují se jen nové snímky; výpis adresáře (přes 300 kB) jen jako záloha | 5 min |
| Měření ze stanice | ČHMI otevřená data, 10min měření `10m-<WSI>-<YYYYMMDD>.json` | 10 min |
| Cena elektřiny | výsledky denního trhu [OTE](https://www.ote-cr.cz) v Kč po 15 min přes [spotovaelektrina.cz](https://spotovaelektrina.cz) nebo [spotovky.cz](https://spotovky.cz) (volba v nastavení, druhý zdroj je záloha). Zítřek je k dispozici kolem 13:00 | 30 min |
| Mapa | [Natural Earth](https://www.naturalearthdata.com) (hranice, řeky; volné dílo), česká města z janpipek/cli-plotting-talk. Uložená ve firmwaru | – |
| Jmeniny | hermajan/timely, ověřeno proti xnekv03/nameday-api. Uložené ve firmwaru | – |

**Vyhodnocení radaru:** v nejnovějším snímku se najdou nejbližší srážky (vzdálenost, směr, intenzita podle barvy). Porovnáním nejstaršího a nejnovějšího snímku se určí, kam a jak rychle se srážky posouvají. Z domova se pak díváme proti směru pohybu, co a kdy k nám dorazí, případně kdy přestane. Výsledek je i na prvním řádku upozornění na obrazovce Předpověď, kde nahrazuje modelový odhad.

## Struktura

| Soubor | Obsah |
|---|---|
| `firmware/main.cpp` | stahování ADS-B a ČHMI stanice, vykreslování obrazovek, tlačítko, jas, úvodní obrazovka |
| `firmware/portal.cpp` | hotspot, captive portál, webové nastavení, stránka Systém, překlady webu |
| `firmware/radar.cpp` | meteoradar ČHMI: stažení, ořez, komprese a vyhodnocení pohybu srážek |
| `firmware/forecast.cpp` | předpověď Open-Meteo a upozornění |
| `firmware/price.cpp` | spotová cena elektřiny, nejlevnější okna |
| `firmware/logo.cpp`, `route.cpp` | loga společností, trasa letu |
| `firmware/logostore.cpp` | trvalé úložiště log ve flash (oddíl `spiffs`, 128 kB, dílky 512 B, CRC, týdenní kontrola změn) |
| `firmware/png_net.cpp` | dekódování PNG přímo ze sítě (sdílený statický dekodér) |
| `firmware/http_body.h` | čtení HTTP/1.1 odpovědí včetně chunked |
| `firmware/ota.cpp` | kontrola GitHub Releases a OTA |
| `firmware/sysinfo.cpp` | data pro stránku Systém, plánovaný noční restart |
| `firmware/settings.cpp` | nastavení v NVS, záloha a obnova (JSON) |
| `firmware/i18n.cpp`, `i18n_extra.h` | překlady pt / es / vi (vyhledání podle anglického textu), generuje `tools/make_i18n.py` |
| `firmware/i18n.h` | jazyky: `tr("česky", "English", "Deutsch", "Italiano")`; portugalština, španělština a vietnamština se hledají podle anglického textu v `i18n_extra.h` |
| `tools/i18n_extra.json` | překlady pt / es / vi podle anglického textu; `python3 tools/make_i18n.py` z nich vygeneruje `firmware/i18n_extra.h` a vypíše, co chybí (kontroluje i `%s`/`%d`) |
| `tools/make_fonts.py` | písmo pro displej z efontJA (LovyanGFX) + složená vietnamská písmena (`tools/viet_glyphs.py`, formát písma `tools/u8g2font.py`), výstup `firmware/fonts_cz.h` |
| `tools/check_web_js.py` | kontrola JavaScriptu webu ve všech jazycích (běží v CI, potřebuje Node.js) |
| `docs/src/navod.cs.html` | návod – **zdroj** v češtině (upravuje se tady) |
| `docs/i18n/navod.<jazyk>.json` | překlady návodu (en, de, it, pt, es, vi) po odstavcích, klíčem je český text |
| `tools/make_docs.py` | sestaví `docs/navod.html` (všechny jazyky + přepínač) a vypíše odstavce bez překladu; `--dump` vypíše české bloky |
| `CHANGELOG.md`, `CHANGELOG.en.md`, `tools/release_notes.py` | poznámky k vydáním (novinky, vylepšení, opravy chyb), z nichž se skládá text GitHub Release. Po změně CHANGELOGu v `main` workflow `.github/workflows/release-notes.yml` sám přepíše text už vydaných verzí |
| `firmware/board.h` | rozdíly desek ESP32-C3 / ESP32-S3 / ESP32-S3 s displejem 2,1″ (piny, tlačítko, limity, soubor pro OTA) |
| `firmware/display.h` | konfigurace displeje (GC9A01, nebo GC9B72 včetně jeho inicializace) |
| `firmware/fonts_cz.h` | písmo s diakritikou, generuje `tools/make_fonts.py` |
| `firmware/mapdata.h` | obrysová mapa, generuje `tools/make_map.py` |
| `firmware/namedays.h` | česká jména v kalendáři |
| `firmware/airlines.h` | názvy leteckých společností, generuje `tools/make_airlines.py` |

## Paměť

Následující platí hlavně pro ESP32-C3 (S3 má víc RAM a limity v `board.h` má vyšší). ESP32-C3 nemá PSRAM a každé šifrované spojení potřebuje asi 45 kB RAM. Proto:
- se displej kreslí **po třetinách** do 19kB bufferu místo 57 kB,
- dekodér PNG je **jeden a statický** a PNG se dekóduje rovnou při stahování,
- letadla i ceny elektřiny se z JSON čtou **po jedné položce**,
- radar má **trvalý pracovní buffer** a jeho snímky i loga společností (komprimovaná, ~8 v 6,3 kB) mají **pevné místo** (snímky za sebou v bloku 12 kB, při silném dešti se vynechají nejstarší). Dřív se každých 5 minut alokovaly znovu a halda se rozdrobila tak, že pro šifrované spojení nezbyl blok („SSL – Memory allocation failed“),
- aktualizace se stahuje **hned po restartu** a vždy jen **jedním** šifrovaným spojením (přesměrování GitHubu se řeší zvlášť),
- webové stránky se posílají **po malých kouscích**, takže nepotřebují velký volný blok RAM,
- webové rozhraní obsluhuje **síťová úloha mezi stahováními**: web a šifrované spojení (~45 kB) tak nepotřebují paměť současně a pomalé posílání stránky nezastaví displej ani tlačítko (když zařízení zrovna stahuje, web odpoví o pár sekund později). Hlavní smyčku (displej, tlačítko) hlídá watchdog – kdyby se zasekla na víc než 5 s, zařízení se restartuje,
- předpověď se čte s filtrem a s časy jako čísla, takže dokument JSON zabere zhruba polovinu paměti.

Na stránce Systém sleduj u RAM hodnotu **minimum**. Když zůstává nad ~15 kB, je vše v pořádku.

`fonts_cz.h` obsahuje z písma efont jen latinku (všechny jazyky rozhraní včetně češtiny) a složená vietnamská písmena: asi 100 kB pro 13 velikostí a řezů místo jednotek MB. Jen díky tomu se firmware vejde do OTA oddílů.

## Ladění

- **Sériová linka (115200)** vypisuje stav WiFi, OTA, počet letadel, snímky radaru, trasy a loga a všechny veličiny ČHMI (kód, čas, hodnota).
- **Chybí hodnota z ČHMI stanice:** zkontroluj ve výpisu kód veličiny a případně ho uprav nahoře v `main.cpp` (`EL_TEMP`, `EL_HUM`, …).
- **Barvy jsou obrácené:** přepni `cfg.invert` v `display.h`. U displeje 2,1″ (GC9B72) je výchozí `false`; prohozenou červenou a modrou opraví `cfg.rgb_order`.
- **Nejde se přihlásit do webu:** podrž BOOT 5 s, připoj se k hotspotu `Letadla-XXXX`, otevři http://192.168.4.1 (bez hesla), zaškrtni „Zrušit heslo“ a ulož. Tam uvidíš i uložené jméno.
- **Záloha před přeflashováním:** stránka Systém → „Stáhnout zálohu“ (s hesly), po nahrání firmwaru „Obnovit ze souboru“.
