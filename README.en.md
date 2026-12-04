# esp32-stand-system

[Česky](README.md) · **English**

A desk display built on an **ESP32-C3 Super Mini** or **ESP32-S3 Super Mini** with a round **GC9A01 1.28"** display (240×240), on the S3 also the larger **2.1" GC9B72** (360×360):
nearby aircraft (ADS-B) with logo and route, weather forecast and alerts, the animated ČHMI weather radar
with an analysis of “when will it start raining at your place”, the spot electricity price and a clock with name days.
It is set up from your phone through a WiFi hotspot and updates itself from GitHub Releases (OTA).
The interface is available in **Czech, English, German, Italian, Portuguese, Spanish and Vietnamese**.

Detailed illustrated guide (7 languages, switcher at the top): [`docs/navod.html`](docs/navod.html)

> ČHMI is the Czech Hydrometeorological Institute and OTE the Czech electricity market operator. The weather station, radar and electricity price features cover the Czech Republic; aircraft, forecast and everything else work anywhere.

## Screens and controls

Everything is controlled with one **BOOT** button soldered on the board (GPIO 9 on the C3, GPIO 0 on the S3):

- **Short press:** next enabled screen.
- **Long press (0.7–5 s):** an action depending on the screen, see the table.
- **Hold 5 s:** setup hotspot. While holding, an orange ring fills up around the edge.

| Screen | What it shows | Long press |
|---|---|---|
| **Aircraft radar** | aircraft around your home, coloured by altitude, the nearest one at the bottom | range 10 / 25 / 50 / 100 km |
| **Aircraft detail** | airline logo and name, callsign, route (PRG → LHR), type, registration, altitude, speed, track, distance. What is shown is chosen on the web. Aircraft in range can cycle automatically (interval set on the web) | next aircraft |
| **Forecast** | current weather with an icon and alerts (rain starts in X min, frost, black ice, strong wind, thunderstorms, snow, heat), outlook for 2–8 h | refresh |
| **ČHMI weather radar** | animation of precipitation over the last 30 min (1 h on the S3) on an outline map. Below is an analysis, e.g. “Rain 12 km W, arrives in ~25 min”, plus the speed and direction of movement | radius 25 / 50 / 100 / 200 km |
| **ČHMI station measurements** | temperature, humidity, pressure, wind, precipitation (off by default) | refresh |
| **Clock** | time, date, name day, public holidays (including Easter), temperature, number of aircraft (only when Radar or Detail is enabled too), IP address | refresh |
| **Spot electricity price** | current quarter hour in CZK/kWh (3 decimal places), next quarter hour, chart of the day in 15-min steps, cheapest and most expensive time (off by default) | tomorrow for 30 s |
| **Cheap electricity** | up to 3 cheapest windows from your settings (e.g. washer 2 h between 8–22, car 4 h overnight): time from–to, today/tomorrow, average price. A window running right now is green (off by default) | – |
| **Note** | your own text from the System page with optional text and background colour, size, bold, italic, underline and blinking. The text wraps to fit the circle (off by default) | stops blinking |

- After power-on a **splash screen** with the firmware version, the board (ESP32-C3 / S3 Super Mini) and the display (e.g. “GC9B72 2.1" 360x360”) is shown for 3 s. WiFi is already connecting meanwhile.
- Aircraft colours by altitude: green < 900 m, yellow < 3 km, orange < 6 km, pink < 9 km, blue higher, grey = on the ground.
- A **red dot** at the top means WiFi is not connected.
- **Day and night theme** (set on the web): during the day, selected screens such as Aircraft detail can switch to a white background with dark text. Colours are darkened to stay readable on white and airline logos are drawn without a black background. Switching is manual, by time, or by sunrise and sunset.
- **Alerts for interesting aircraft** (enabled on the web): emergency squawk 7500/7600/7700, military aircraft or aircraft from your list. They blink red on the radar, and the display switches to their detail with a red label (e.g. “7700 EMERGENCY”) and a blinking edge. A short press acknowledges the alert.

## First setup (hotspot)

1. On first power-on the device creates an **open WiFi `Letadla-XXXX`**. The display shows a QR code that connects your phone to it.
2. The phone should open the settings page by itself. If not, open **http://192.168.4.1**.
3. At the top choose the **language**, then your WiFi and password, your home location (centre of the radar) and the ČHMI weather station. Press **Save**.
4. The device restarts and connects to your network.

Settings are stored in flash and survive updates. You can open them later:
- in the browser at the **device IP address** (shown at the bottom of the Clock screen),
- or by holding the button for 5 s, which starts the hotspot again.

If the device fails to connect to the saved WiFi three times after power-on (about 1 min, about 2 min with a backup network), it switches to the hotspot by itself. If nobody changes anything in the hotspot for 5 minutes, it tries the saved WiFi again.

**Backup WiFi:** besides the main network the settings can store a second one (e.g. your phone's hotspot). When the main network is not available the device connects to the backup one; if that fails too, it keeps trying them in turn. While on the backup network it checks every 15 minutes whether the main one is visible again and switches back if so. Empty backup network name = no backup. After an update the network saved so far stays the main one.

## Web settings

| Section | What you set there |
|---|---|
| **Language** | čeština / English / Deutsch / Italiano / Português / Español / Tiếng Việt (display and web). Name days are Czech only, public holidays are translated |
| **WiFi** | network from the list of found ones, password; optionally a **backup network** (SSID and password) |
| **Location** | coordinates, or a click on the map (OpenStreetMap) or an address search. The map only works when the phone is online (in your home network). The nearest ČHMI station is selected automatically. The **📍 My location** button can only give an approximate location from the IP address on the device’s `http://` page – refine it on the map or with an address. The aircraft radar, weather radar and Open-Meteo forecast are all computed for this location |
| **Screens** | which screens are shown and **in what order** (drag by the ☰ handle), aircraft radar range (10–100 km), weather radar radius (25–200 km), automatic rotation (off / 10–60 s; a button press pauses it for a minute), map background for both radars (none / borders and cities / borders, rivers and cities) |
| **Aircraft detail** | which items are shown (logo, airline name, route, type and registration, altitude in m, ft and FL, speed and track, distance and direction, number), automatic cycling of aircraft in range (off / every 3–30 s), speed units (km/h, kt, mph), route format (IATA PRG → LHR / ICAO LKPR → EGLL / city / airport name) |
| **Aircraft data source** | Automatic (own receiver → adsb.fi → adsb.lol), own receiver only, adsb.fi only or adsb.lol only. Own receiver address (adsb-feeder/ADSB.im, readsb, tar1090, ultrafeeder): an IP is enough, `:8080/data/aircraft.json` is added; for another port or path enter the full URL with `http://`. The own receiver is read every 5 s |
| **Spot electricity price** | data source (spotovaelektrina.cz or spotovky.cz; if the chosen one fails, the other is used automatically), surcharge in CZK/kWh (distribution, fees) and VAT in %. With 0 and 0 it is the bare exchange price. **Cheapest windows** (up to 3): name, length 15 min – 8 h and allowed time from–to (also over midnight; 00:00–00:00 = any time). Searched in today’s and, after 13:00, tomorrow’s prices, incl. surcharge and VAT |
| **Alerts for interesting aircraft** | emergency squawk, military aircraft, your own list (registration `OK-NEP`, type `A388`, hex `49d3c1` or callsign prefix `CSA`, comma-separated) and what happens for a new aircraft (switch to detail and blink for 15–300 s, or only mark it). Works with your own receiver and with the internet; for internet sources military aircraft come from the adsb.fi `/v2/mil` list (every 2 min). The same aircraft is announced again after 30 min at the earliest |
| **Night restart** | off / only when memory runs low (largest free RAM block below 8–32 kB) / every night, at what hour. It happens in the first minutes of the chosen hour, at the earliest one hour after power-on; the System page then shows “scheduled night restart” as the last reset reason |
| **Web interface login** | user and password (HTTP Basic). Empty password = no login. The user name is not case-sensitive, the password may contain accents. The browser does not autofill the fields. The hotspot (BOOT 5 s) never asks for a login, so a forgotten password can be removed with “Remove password” |
| **ČHMI weather station** | station for the Measurements screen (14 main ones, or your own WSI code) |
| **Display brightness** | day / evening / night with start time and brightness in %, backlight pin. At night below 30 % the first button press lights the display up for 30 s |
| **Day / night theme** | light theme (white background, dark text) during the day, dark at night. Switching: always dark (default) / always light / by set times (light from, dark from) / automatically by sunrise and sunset at the device location (calculated offline from the location, optional offset in minutes). Tick which screens use the light theme (default only Aircraft detail; weather radar and note have their own colours) |
| **Time (NTP)** | primary and backup NTP server (default `pool.ntp.org`, `time.google.com`) |
| **Firmware** | version, automatic updates, “Check and install” button |

**Save and restart** stores the settings and restarts the device. The page waits until the device is back up (a few seconds) and returns to the settings by itself; with a password set it shows the user name to log in with. During the first setup through the hotspot the device moves to your home network and you can simply close the page.

**Brightness and backlight pin:**
- **Module with a BL/BLK pin:** connect it to a free GPIO (on the C3 5, 6, 7, 20 or 21, on the S3 5–9 or 11–13) and select it in the settings. Brightness is then controlled by PWM on the backlight. The 2.1″ display (GC9B72) has a BL pin; in the `esp32s3_360` build it defaults to GPIO 5.
- **Module without a BL pin** (most 7-pin ones): the backlight is always on and only the image is dimmed. A black background therefore still glows slightly.

**System information** (`http://<device IP>/system`) refreshes every 3 s. It shows:
- the board and display the firmware is built for (e.g. ESP32-S3 Super Mini, GC9B72 2.1" 360x360; `board` and `display` in the JSON),
- chip temperature, CPU load, RAM (free, minimum, largest block) and flash,
- WiFi (signal, channel, IP), uptime and the reason for the last restart,
- the status of all data sources (ADS-B, forecast, weather radar, logos, routes, electricity price), cheapest windows, interesting aircraft in range, NTP and updates, the current display theme (light / dark, today’s sunrise and sunset),
- **own ADS-B receiver** (when it is used): aircraft with position / total, the farthest aircraft right now, today’s range record, messages per second and average signal (dBFS),
- **settings backup**: “Download backup” saves everything to a JSON file (optionally with WiFi and web passwords), “Restore from file” uploads it again (also to another device) and the device restarts. API: `GET /api/config[?secrets=1]`, `POST /api/config`.

At the top is the **Screen** section: it shows what is on the display right now and its buttons switch to any enabled screen. Below it is the **Note** field: “Save and show” stores the text (without a restart) and shows it on the display right away. You can set text and background colour, maximum size (large / medium / small; text that does not fit is made smaller), **bold**, *italic*, underline and **blinking** (slow or fast, the colours alternate). A blinking note stays on the display until you acknowledge it with the button. Colours are rounded to the display’s 256-colour palette. Characters the font cannot draw (emoji) are left out. Automatic rotation then pauses for a minute. The same data in JSON is returned by `/api/status`; you can also switch screens with `/api/screen?s=<number>`.

## Firmware updates (OTA from GitHub)

- A minute after start and then once a day the device checks `releases/latest` of this repository. The web settings also have a **“Check and install the latest version”** button.
- When it finds a newer version and **automatic updates** are enabled (default), **it restarts and downloads it right after boot**, when RAM is free for the encrypted connection to the GitHub server. The display shows “Update” with a percentage.
- The device resolves GitHub’s redirect to the file server (`release-assets.githubusercontent.com`) itself and closes the first connection, so only one encrypted connection is ever open. A failed download is retried up to three times, and during the update the web interface only answers with a short “Updating…” page.
- The flash has two program partitions. If a download is interrupted, the old version keeps running and the next attempt comes a day later.
- The repository must be **public**, because the device connects to the GitHub API without a token.
- Locally built firmware (version `dev`) is not overwritten automatically, but the button on the web still works.

### Releasing a new version

Write the notes for the new version into [`CHANGELOG.md`](CHANGELOG.md) and [`CHANGELOG.en.md`](CHANGELOG.en.md) (new features, improvements, bug fixes; the release text is built from them), then change the number in the **`VERSION`** file (e.g. `0.11.0`) and push to `main`. You can also do it in the GitHub editor. The number must go up. GitHub Actions (`.github/workflows/firmware.yml`) then creates the tag `v0.11.0` and a Release with the files sorted by board:

| File | Purpose |
|---|---|
| `esp32-c3-gc9a01-vX.Y.Z.zip` | ESP32-C3: folder `esp32-c3-gc9a01/` with `firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin` for the first flash over USB (address `0x0`), the guide `NAHRANI.txt` and the `arduino/firmware/` folder for the Arduino IDE (with the version and board included) |
| `esp32-s3-gc9a01-vX.Y.Z.zip` | ESP32-S3: the same for the S3 (`firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin`, `NAHRANI.txt`, `arduino/firmware/`) |
| `esp32-s3-gc9b72-vX.Y.Z.zip` | ESP32-S3 with the 2.1" 360×360 display (GC9B72): the same (`firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin`, `NAHRANI.txt`, `arduino/firmware/`) |
| `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin` | ESP32-C3: update over WiFi (OTA), the devices fetch it themselves |
| `firmware-ota-ESP32-S3-GC9A01-vX.Y.Z.bin` | ESP32-S3: update over WiFi (OTA), the devices fetch it themselves |
| `firmware-ota-ESP32-S3-GC9B72-vX.Y.Z.bin` | ESP32-S3 with the 2.1" display: update over WiFi (OTA) |
| `firmware-ota-ESP32-C3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-360-vX.Y.Z.bin` | temporary copies under the old names (without the display) for devices on versions up to v0.22.x, which only look for these names. After updating they download the files with the display in the name. |

Pushing a `vX.Y.Z` tag by hand works too. Every push to `main` is built automatically. Before the build, checks run that stop the release on error:
- `tools/check_web_js.py` – JavaScript syntax of the web pages in all 7 languages (a wrong character in a translation would break the map and controls),
- `tools/make_i18n.py --strict` – every text has a pt / es / vi translation with the same `%s`/`%d` and `firmware/i18n_extra.h` is up to date,
- `tools/make_docs.py --strict` – every paragraph of the guide is translated into all languages and `docs/navod.html` is up to date,
- `tools/release_notes.py` – a new version in `VERSION` has notes in both `CHANGELOG.md` and `CHANGELOG.en.md`; on release it builds the GitHub Release text from them.

## Wiring

| Display | ESP32-C3 Super Mini | ESP32-S3 Super Mini |
|---|---|---|
| VCC | 3V3 | 3V3 |
| GND | GND | GND |
| RST | GPIO 0 | **GPIO 2** (or directly 3V3) |
| CS | GPIO 1 | GPIO 1 |
| DC | GPIO 10 | GPIO 10 |
| SDA (MOSI) | GPIO 3 | GPIO 3 |
| SCL (SCLK) | GPIO 4 | GPIO 4 |
| BL (if present) | optionally GPIO 5/6/7/20/21 | optionally GPIO 5–9/11–13 |
| BOOT button (on the board) | GPIO 9 | GPIO 0 |

**ESP32-S3:** the wiring is the same as on the C3, only the display RST goes to GPIO 2. On the S3, GPIO 0 is the BOOT button and pressing it would reset the display. Do not put the backlight on GPIO 19/20, those belong to USB.

**ESP32-S3 with the round 2.1" 360×360 display (GC9B72 controller, module with pins GND VCC SCL SDA RST DC CS BL SDO TE):** same wiring as the S3 above, plus **BL → GPIO 5** (default backlight pin, brightness is PWM-controlled by time of day). SDO and TE stay unconnected. It is a separate build (`esp32s3_360`, package `esp32-s3-gc9b72-…`): the screens are drawn at 240×240 and enlarged 1.5× with smoothing when sent to the display, so the layout stays the same. The display SPI runs at 40 MHz.

Pins and other board differences are in `firmware/board.h`, the display configuration in `firmware/display.h`.

### ESP32-C3 vs. ESP32-S3

The code is shared; the board is detected at build time from the chip (PlatformIO `esp32c3` / `esp32s3`, in the Arduino IDE from the selected board). The 2.1″ GC9B72 display has its own build `esp32s3_360` (macro `FW_BOARD_ESP32S3_360`).

| | ESP32-C3 Super Mini | ESP32-S3 Super Mini |
|---|---|---|
| CPU | 1 core 160 MHz | 2 cores 240 MHz with FPU |
| Radar animation | 6 frames (30 min) | 12 frames (1 h) |
| Display SPI | 40 MHz | 80 MHz (smoother animation) |
| Own aircraft receiver | every 5 s | every 2 s |
| Flight route cache | 6 | 12 |
| WiFi TX power | reduced (poor antenna) | full |
| Release files | `esp32-c3-gc9a01-vX.Y.Z.zip`, OTA `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin` | `esp32-s3-gc9a01-vX.Y.Z.zip`, OTA `firmware-ota-ESP32-S3-GC9A01-vX.Y.Z.bin` |

The S3 build targets the common variant with 4 MB flash and 2 MB PSRAM (ESP32-S3FH4R2 chip) and also works on boards with more flash. Public aircraft APIs (15 s), the ČHMI radar (5 min) and weather (10 min) are fetched equally often on both boards, because the data is not published more often or the APIs do not allow it.

### Stand

A printable stand (round display bezel on a low base, tilted back, USB-C at the rear, raised flexible BOOT and RESET keys in the lid,
no screws) is in [`hardware/krabicka`](hardware/krabicka/README.md) (instructions in Czech): a parametric OpenSCAD model,
ready STL files for the ESP32-C3 and ESP32-S3 Super Mini with the 1.28" GC9A01 and 2.1" GC9B72 displays, and previews.

![Enclosure](hardware/krabicka/nahled/gc9a01-1.28-predek.png)

## First flash over USB

**A) Prebuilt image from a Release (easiest).** Download the package for your board, `esp32-c3-gc9a01-vX.Y.Z.zip` or `esp32-s3-gc9a01-vX.Y.Z.zip`, unzip it and flash `firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin` or `firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin` to address `0x0` in the browser via https://espressif.github.io/esptool-js/, or with:

```bash
esptool.py --chip esp32c3 write_flash 0x0 esp32-c3-gc9a01/firmware-full-ESP32-C3-GC9A01-vX.Y.Z.bin   # ESP32-C3
esptool.py --chip esp32s3 write_flash 0x0 esp32-s3-gc9a01/firmware-full-ESP32-S3-GC9A01-vX.Y.Z.bin   # ESP32-S3
esptool.py --chip esp32s3 write_flash 0x0 esp32-s3-gc9b72/firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin   # ESP32-S3 + 2.1" GC9B72
```

**B) Arduino IDE.** Download the package for your board from the Release (`esp32-c3-gc9a01-vX.Y.Z.zip`, `esp32-s3-gc9a01-vX.Y.Z.zip` or `esp32-s3-gc9b72-vX.Y.Z.zip` for the 2.1" display), unzip it and open `arduino/firmware/firmware.ino`. If a different board is selected in the Arduino IDE, the build stops with an error saying what to choose. The code is in the `.cpp`/`.h` files in the same folder. `fw_version.h` carries the version number, so automatic updates work too.
- Board (esp32 by Espressif 2.0.17): **ESP32C3 Dev Module**, *USB CDC On Boot: Enabled*, *Partition Scheme: Minimal SPIFFS (1.9MB APP with OTA)*, *Flash Mode: DIO*.
- For the ESP32-S3: **ESP32S3 Dev Module**, *USB CDC On Boot: Enabled*, *Flash Size: 4MB*, *PSRAM: QSPI PSRAM*, *Partition Scheme: Minimal SPIFFS (1.9MB APP with OTA)*, *Flash Mode: DIO*.
- Libraries: **LovyanGFX 1.2.7**, **ArduinoJson 7.2.1**, **PNGdec 1.1.7**.

**C) PlatformIO**

```bash
pio run -e esp32c3 -t upload && pio device monitor   # ESP32-C3
pio run -e esp32s3 -t upload && pio device monitor   # ESP32-S3
pio run -e esp32s3_360 -t upload && pio device monitor   # ESP32-S3 + 2.1" GC9B72
```

If the board does not want to flash, hold BOOT, press RESET and release BOOT.

## Data sources

All of them are free and need no registration.

| Data | Source | How often |
|---|---|---|
| Aircraft (ADS-B) | only when Radar, Detail or alerts are enabled (the Clock then also shows the aircraft count; with the Clock alone no aircraft are downloaded). Own receiver in the home network (`aircraft.json`, 5 s), otherwise [adsb.fi](https://adsb.fi) (open data, personal non-commercial use), with [adsb.lol](https://adsb.lol) as backup (max. 500 requests/day without a key). A server answering 429 or 403 is skipped for 1–10 min. airplanes.live answers 403 without registration since 11/2026, so it is no longer used | 15 s |
| Airline logos | [Jxck-S/airline-logos](https://github.com/Jxck-S/airline-logos), 90×90 PNG by the ICAO code from the callsign (CSA123 → CSA) | on display; ~8 kept compressed in RAM and **~120 stored permanently in flash** (they survive a restart, only new logos are downloaded). Once a week one request to GitHub checks whether the collection changed; if so, each logo is revalidated with a conditional request the next time it is shown (unchanged ones are not downloaded) |
| Airline names | [Virtual Radar Server standing data](https://github.com/vradarserver/standing-data) (CC0), 5,905 airlines by ICAO code. Stored in the firmware, generated by `tools/make_airlines.py` | – |
| Flight route | [adsb.lol routeset](https://api.adsb.lol) (checks the route against the aircraft position, “?” when implausible), backup [adsbdb.com](https://www.adsbdb.com) | on display, 6 cached |
| Forecast | [Open-Meteo](https://open-meteo.com): current conditions, precipitation in 15-min steps for 2 h, hourly and daily forecast | 15 min |
| Weather radar | ČHMI, maximum reflectivity composite `maxz/png_masked`, last 6 images every 5 min. File names are computed from the time (UTC) and only new images are downloaded; the directory listing (over 300 kB) is only a fallback | 5 min |
| Station measurements | ČHMI open data, 10-minute measurements `10m-<WSI>-<YYYYMMDD>.json` | 10 min |
| Electricity price | [OTE](https://www.ote-cr.cz) day-ahead market results in CZK per 15 min via [spotovaelektrina.cz](https://spotovaelektrina.cz) or [spotovky.cz](https://spotovky.cz) (chosen in the settings, the other is the backup). Tomorrow is available around 13:00 | 30 min |
| Map | [Natural Earth](https://www.naturalearthdata.com) (borders, rivers; public domain), Czech cities from janpipek/cli-plotting-talk. Stored in the firmware | – |
| Name days | hermajan/timely, checked against xnekv03/nameday-api. Stored in the firmware | – |

**Radar analysis:** the newest image is searched for the nearest precipitation (distance, direction, intensity by colour). Comparing the oldest and newest image gives where and how fast the precipitation moves. From your home we then look against the direction of movement to see what will arrive and when, or when it will stop. The result also appears as the first alert line on the Forecast screen, where it replaces the model estimate.

## Structure

| File | Contents |
|---|---|
| `firmware/main.cpp` | ADS-B and ČHMI station downloads, screen drawing, button, brightness, splash screen |
| `firmware/portal.cpp` | hotspot, captive portal, web settings, System page, web translations |
| `firmware/radar.cpp` | ČHMI weather radar: download, crop, compression and precipitation movement analysis |
| `firmware/forecast.cpp` | Open-Meteo forecast and alerts |
| `firmware/price.cpp` | spot electricity price, cheapest windows |
| `firmware/logo.cpp`, `route.cpp` | airline logos, flight route |
| `firmware/logostore.cpp` | permanent logo store in flash (`spiffs` partition, 128 kB, 512 B slots, CRC, weekly change check) |
| `firmware/png_net.cpp` | PNG decoding straight from the network (shared static decoder) |
| `firmware/http_body.h` | reading HTTP/1.1 responses including chunked |
| `firmware/ota.cpp` | GitHub Releases check and OTA |
| `firmware/sysinfo.cpp` | data for the System page, scheduled night restart |
| `firmware/settings.cpp` | settings in NVS, backup and restore (JSON) |
| `firmware/i18n.h` | languages: `tr("česky", "English", "Deutsch", "Italiano")`; Portuguese, Spanish and Vietnamese are looked up by the English text in `i18n_extra.h` |
| `firmware/i18n.cpp`, `i18n_extra.h` | pt / es / vi translations (lookup by English text), generated by `tools/make_i18n.py` |
| `tools/i18n_extra.json` | pt / es / vi translations keyed by the English text; `python3 tools/make_i18n.py` generates `firmware/i18n_extra.h` and lists what is missing (also checks `%s`/`%d`) |
| `tools/make_fonts.py` | display font from efontJA (LovyanGFX) + composed Vietnamese letters (`tools/viet_glyphs.py`, font format `tools/u8g2font.py`), output `firmware/fonts_cz.h` |
| `tools/check_web_js.py` | checks the web JavaScript in all languages (runs in CI, needs Node.js) |
| `docs/src/navod.cs.html` | the guide – **source** in Czech (edit it here) |
| `docs/i18n/navod.<lang>.json` | guide translations (en, de, it, pt, es, vi) per paragraph, keyed by the Czech text |
| `tools/make_docs.py` | builds `docs/navod.html` (all languages + switcher) and lists untranslated paragraphs; `--dump` prints the Czech blocks |
| `CHANGELOG.md`, `CHANGELOG.en.md`, `tools/release_notes.py` | release notes (new features, improvements, bug fixes) from which the GitHub Release text is built. After a CHANGELOG change in `main` the workflow `.github/workflows/release-notes.yml` rewrites the text of already published versions |
| `firmware/board.h` | ESP32-C3 / ESP32-S3 / ESP32-S3 with 2.1″ display differences (pins, button, limits, OTA file) |
| `firmware/display.h` | display configuration (GC9A01, or GC9B72 including its init sequence) |
| `firmware/fonts_cz.h` | font with accents, generated by `tools/make_fonts.py` |
| `firmware/mapdata.h` | outline map, generated by `tools/make_map.py` |
| `firmware/namedays.h` | Czech name day calendar |
| `firmware/airlines.h` | airline names, generated by `tools/make_airlines.py` |

## Memory

The following applies mainly to the ESP32-C3 (the S3 has more RAM and higher limits in `board.h`). The ESP32-C3 has no PSRAM and every encrypted connection needs about 45 kB of RAM. Therefore:
- the display is drawn **in thirds** into a 19 kB buffer instead of 57 kB,
- there is **one static PNG decoder** and PNGs are decoded while downloading,
- aircraft and electricity prices are read from JSON **one item at a time**,
- the radar has a **permanent work buffer**, and its images as well as airline logos (compressed, ~8 in 6.3 kB) have a **fixed place** (images back to back in a 12 kB block; in heavy rain the oldest are left out). They used to be re-allocated every 5 minutes, which fragmented the heap so badly that no block was left for an encrypted connection (“SSL – Memory allocation failed”),
- updates are downloaded **right after a restart** and always over **a single** encrypted connection (GitHub’s redirect is resolved separately),
- web pages are sent **in small chunks**, so they do not need a large free block of RAM,
- the web interface is served by the **network task between downloads**: the web and an encrypted connection (~45 kB) never need memory at the same time, and sending a page slowly does not stall the display or the button (while the device is downloading, the web answers a few seconds later). The main loop (display, button) is guarded by a watchdog – if it hangs for more than 5 s, the device restarts,
- the forecast is parsed with a filter and with numeric timestamps, so its JSON document takes about half the memory.

On the System page watch the RAM **minimum**. If it stays above ~15 kB, everything is fine.

`fonts_cz.h` contains only the Latin characters of the efont font (all interface languages including Czech) plus composed Vietnamese letters: about 100 kB for 13 sizes and styles instead of several MB. Only thanks to that the firmware fits into the OTA partitions.

## Debugging

- **Serial console (115200)** prints WiFi and OTA status, number of aircraft, radar images, routes and logos and all ČHMI quantities (code, time, value).
- **A ČHMI station value is missing:** check the quantity code in the output and adjust it at the top of `main.cpp` if needed (`EL_TEMP`, `EL_HUM`, …).
- **Colours are inverted:** toggle `cfg.invert` in `display.h`. On the 2.1″ display (GC9B72) the default is `false`; swapped red and blue are fixed with `cfg.rgb_order`.
- **Cannot log in to the web:** hold BOOT for 5 s, connect to the hotspot `Letadla-XXXX`, open http://192.168.4.1 (no password), tick “Remove password” and save. You will also see the saved user name there.
- **Backup before reflashing:** System page → “Download backup” (with passwords), after flashing use “Restore from file”.
