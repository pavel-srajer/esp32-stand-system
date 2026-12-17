# Changelog

[Česky](CHANGELOG.md) · **English**

Release notes. Each version has **New features**, **Improvements** and **Bug fixes** sections (empty ones are left out).
The GitHub Release takes the version's text from here and from [`CHANGELOG.md`](CHANGELOG.md) (`tools/release_notes.py`).

Before raising the version in `VERSION`, rename the "Upcoming" section to the new version with a date
(in both files). Without notes for the new version CI does not create the release.

## v0.23.11 – 2026-12-17

### Bug fixes
- Stand after the second print: the USB-C cable could not be pushed all the way in because the plastic plug body hit the back wall. There is now a 12.4 × 6.6 mm pocket, 1.5 mm deep, around the hole on the outside. The display back cover has a skirt at the bottom that covers the gap above the base next to the display tail, and the base lid reaches up to it. Thanks to the skirt the cover cannot rotate.

## v0.23.10 – 2026-12-16

### Improvements
- 2.1" display (GC9B72): the backlight pin is no longer chosen in the settings, it is always GPIO 5. Brightness is controlled by the backlight and at 0 % the display turns fully off (previously "not connected" could be picked by mistake and only the image was dimmed).
- Brightness 0 %: the display is also put to sleep, so it goes fully dark even on modules where the backlight still glows faintly with the BL pin at zero.

### Bug fixes
- ESP32-S3 with the 2.1" display (GC9B72): downloading aircraft failed with "HTTP -1 (RAM: blok 22 kB)" because there was no large enough memory block for the encrypted connection. The picture is now drawn in two halves, leaving 29 kB more for the connection.
- ESP32-S3: the buffers for radar frames and logos (57 kB) are in PSRAM, leaving more internal RAM for encrypted connections. Without PSRAM they stay in internal RAM.
- System page: the CPU card shows 2 cores and the Xtensa architecture on the ESP32-S3 (previously always "1 core (RISC-V)"), and the RAM card shows PSRAM size and free space.

## v0.23.9 – 2026-12-15

### Bug fixes
- Stand: the bezel extends 1.2 mm behind the display cover, so the edge behind the groove for the cover's teeth is 1.7 mm instead of 0.5 mm and will not break off.
- Stand after the first print: the base cover is printed lid down without supports. The BOOT and RST keys are longer flexible tongues flush with the lid, with a finger dimple and a 1 mm gap, and the pins that press the board buttons are thicker and grow vertically. The cover is fitted from above and held by two flexible latches. The display back cover has flexible arcs with teeth, so it really snaps in. More clearance around the ESP board (0.5 mm), between parts (0.3 mm) and in front of the cover lid. The USB-C opening is smaller, sized to the cable plug.
- Stand: the bezel no longer rests on the base on thin wedges only, it stands on a solid neck as wide as the base (the thin walls could not be printed). The passage for the display tab is open at the back and the base is deeper (48–50 mm), leaving at least 10 mm behind the tab for pins and soldered wires. 2.1" display dimensions now follow caliper measurements. The ring on the 2.1" display cover has a cut-out for the FPC connector at the edge of the display board.

## v0.23.8 – 2026-12-10

### Improvements
- ESP32-S3: the web settings run in their own task, so they answer right away even while the device is downloading data (before they waited for the download to finish). The System page also shows the free stack of the web task.
- ESP32-S3: the image is sent to the display in larger blocks (12 lines instead of 4), so it draws faster, and 4× more airline logos are kept in memory (C3 stays unchanged because of its memory).

### Bug fixes
- After saving the settings the page returns to the settings again. After the restart the device serves the web first and only then starts downloading data; the "Saved" page waits longer for an answer and keeps trying even after 90 s.

## v0.23.7 – 2026-12-10

### Improvements
- Light theme: aircraft labels and the nearest-aircraft details on the radar and the "next 15 min" line of the spot price are bold too.

## v0.23.6 – 2026-12-10

### Improvements
- Light theme: speed and distance in the aircraft detail are drawn in bold so they stand out on the white background.

## v0.23.5 – 2026-12-07

### Improvements
- Stand: the dimensions of the ESP32-C3 and ESP32-S3 Super Mini boards, the USB-C connector and the position of the BOOT and RST buttons are now measured with calipers (previously estimated). The buttons sit close together on the boards, so the flexible tongues in the lid run from the sides towards the middle. New measurement sheet `hardware/krabicka/koty-desek.xlsx` for boards from other makers.
- Stand: the ESP board is held without tape. Two stops sit behind the rear edge of the board and the cover presses on the USB-C connector shell, so the board does not move when the cable is plugged in or pulled out.

## v0.23.5 – 2026-12-07

### Improvements
- Light theme: the brightest colors (yellow, light blue, green) are darkened so they are readable on the white background (speed in the aircraft detail, aircraft labels on the radar).

## v0.23.4 – 2026-12-04

### Improvements
- Light theme: pale colored texts (speed, distance, name day) use the same hue at full saturation, so they are readable on the white background.
- Light theme: past quarter-hours in the spot price chart are lightened instead of darkened.

## v0.23.3 – 2026-12-04

### Improvements
- Light theme: colored texts and icons keep the same colors as in the dark theme (yellow stays yellow, green stays green). White and gray texts are black and dark gray on the white background.

## v0.23.2 – 2026-12-04

### Improvements
- Light theme: stronger contrast. Gray texts (IP address, date, city names on the radar) are dark gray instead of light gray, colored texts are darker and readable even in small fonts, yellow is orange instead of brown.

## v0.23.1 – 2026-12-04

### Improvements
- Light theme: more saturated and brighter colours. Coloured text and icons no longer look washed out and grey on the white background (yellow is gold, blue is bright blue, green is rich green).

## v0.23.0 – 2026-12-04

### New features
- **Backup WiFi.** Besides the main network the settings can store a second one (SSID and password). When the main network is not available the device connects to the backup one; while on it, it checks every 15 minutes whether the main one is visible again and switches back. It only falls back to the hotspot when neither works. The network saved so far stays the main one after an update, and the settings backup (with passwords) includes both networks (`ssid2`, `pass2`).
- **Round display stand** in `hardware/krabicka`: a parametric OpenSCAD model (round bezel on a low base, tilted back), no screws (snap-fit display cover and base cover), raised flexible BOOT and RESET keys in the lid, ready STL files for the ESP32-C3 and ESP32-S3 Super Mini with the 1.28" GC9A01 and 2.1" GC9B72 displays, previews and assembly instructions.

### Improvements
- File names in the release now include the display type: packages `esp32-c3-gc9a01-…`, `esp32-s3-gc9a01-…` and `esp32-s3-gc9b72-…`, firmware e.g. `firmware-full-ESP32-S3-GC9B72-vX.Y.Z.bin` and `firmware-ota-ESP32-C3-GC9A01-vX.Y.Z.bin`. Devices on versions up to v0.22.x keep updating: the release also contains the OTA files under the old names.

## v0.22.1 – 2026-12-04

### Improvements
- The splash screen after power-on, the System page and the settings (Firmware section) show the board (ESP32-C3 / S3 Super Mini) and the display (e.g. GC9B72 2.1" 360x360). `/api/status` has `board` and `display` fields.

### Bug fixes
- Light theme: the rotating sweep of the aircraft radar (and other dark backgrounds such as the radar rings) was drawn dark and looked like a piece of the dark theme on the white background. Dark background colours now become light tints of the same colour in the light theme.

## v0.22.0 – 2026-12-04

### New features
- **ESP32-S3 Super Mini with a round 2.1" 360×360 display (GC9B72).** New `esp32s3_360` build with its own package `esp32-s3-360-vX.Y.Z.zip` and OTA file `firmware-ota-ESP32-S3-360-vX.Y.Z.bin`. Wiring is the same as for the S3, plus BL on GPIO 5 (default backlight pin, brightness by time of day). The screens are enlarged 1.5× with smoothing. The guide has its own board choice for this variant.

### Improvements
- The README and the guide (7 languages) describe the 2.1″ display variant, including wiring, downloads and colour fixes. The guide now says that the weather radar on the ESP32-S3 shows 1 h of precipitation.
- Releases no longer include the `firmware.bin` copy for ESP32-C3 devices on older versions (up to v0.19.x). Devices from v0.20.0 only download `firmware-ota-<board>-<version>.bin`.
- Every release has notes (new features, improvements, bug fixes) in Czech and English, taken from this file. After a CHANGELOG change in main, the text of already published versions updates itself (the “Poznámky k vydání” workflow).

## v0.21.0 – 2026-12-03

### New features
- **Day and night display theme.** Selected screens can use a light theme during the day (white background, dark text). Colours are darkened to stay readable on white and airline logos are drawn without a black background. By default only Aircraft detail; the weather radar and note have their own colours.
- Theme switching in the web settings: always dark (default), always light, by set times, or automatically by sunrise and sunset at the device location (calculated offline from the location, with an optional offset in minutes).

### Improvements
- The System page shows the current display theme and today's sunrise and sunset.
- README and guide (7 languages) describe the day and night theme.

### Bug fixes
- Documentation: the System page refreshes every 3 s (the guide and README said 2 s).

## v0.20.0 – 2026-12-03

### New features
- **ESP32-S3 Super Mini support.** One code base, two builds (`esp32c3`, `esp32s3`); board differences are in `firmware/board.h`. On the S3 the whole frame is drawn at once, the display SPI runs at 80 MHz, the weather radar keeps 1 h of history (12 frames), your own aircraft receiver is read every 2 s and WiFi transmits at full power.
- Release files are sorted by board: `esp32-c3-vX.Y.Z.zip` and `esp32-s3-vX.Y.Z.zip` with the file for the first USB flash (`firmware-full-ESP32-xx-vX.Y.Z.bin`), `NAHRANI.txt` instructions and a folder for the Arduino IDE.
- The guide (7 languages) has a board selector and shows wiring, files and settings for the selected board only.

### Improvements
- Files for updates over WiFi are named by board and version (`firmware-ota-ESP32-C3-vX.Y.Z.bin`, `firmware-ota-ESP32-S3-vX.Y.Z.bin`). A `firmware.bin` copy is included for ESP32-C3 devices on older versions.
- Arduino IDE: a separate package per board with the version included; choosing a different board stops the build with a clear error.
