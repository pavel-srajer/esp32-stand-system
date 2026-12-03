#pragma once
// Rozdíly mezi deskami. Deska se pozná podle čipu, pro který se sestavuje
// (PlatformIO env esp32c3 / esp32s3, v Arduino IDE podle vybrané desky).
#include <Arduino.h>

// Balíček pro Arduino IDE z Release obsahuje fw_board.h s deskou, pro kterou je.
// Při výběru jiné desky v Arduino IDE překlad skončí srozumitelnou chybou.
#if __has_include("fw_board.h")
#include "fw_board.h"
#endif
#if defined(FW_BOARD_ESP32S3) && !defined(CONFIG_IDF_TARGET_ESP32S3)
#error "Tento balíček je pro ESP32-S3 Super Mini: v Arduino IDE vyber desku ESP32S3 Dev Module (nebo stáhni balíček esp32-c3)."
#endif
#if defined(FW_BOARD_ESP32C3) && !defined(CONFIG_IDF_TARGET_ESP32C3)
#error "Tento balíček je pro ESP32-C3 Super Mini: v Arduino IDE vyber desku ESP32C3 Dev Module (nebo stáhni balíček esp32-s3)."
#endif
#if !defined(CONFIG_IDF_TARGET_ESP32C3) && !defined(CONFIG_IDF_TARGET_ESP32S3)
#error "Podporované desky: ESP32-C3 Super Mini (ESP32C3 Dev Module) a ESP32-S3 Super Mini (ESP32S3 Dev Module)."
#endif

#if defined(CONFIG_IDF_TARGET_ESP32S3)
// ---------------- ESP32-S3 Super Mini ----------------
#define BOARD_NAME "ESP32-S3 Super Mini"
#define BOARD_PIN_BUTTON 0          // tlačítko BOOT na desce
// displej GC9A01: stejné piny jako u C3, jen RST nemůže na GPIO 0 (tlačítko BOOT)
#define BOARD_PIN_RST 2
#define BOARD_PIN_CS 1
#define BOARD_PIN_DC 10
#define BOARD_PIN_MOSI 3
#define BOARD_PIN_SCLK 4
#define BOARD_SPI_FREQ 80000000     // S3 zvládne rychlejší SPI -> plynulejší animace
#define BOARD_BL_PINS {-1, 5, 6, 7, 8, 9, 11, 12, 13}  // GPIO 19/20 = USB
#define BOARD_WIFI_LOW_TX false     // anténa S3 Super Mini nepotřebuje snížený výkon
#define BOARD_PLANES_LOCAL_MS 2000  // vlastní přijímač v domácí síti
#define BOARD_RADAR_FRAMES 12       // 12 × 5 min = 1 h animace
#define BOARD_RADAR_POOL 32768      // S3 má 512 kB RAM, vejde se i bez PSRAM
#define BOARD_ROUTE_CACHE 12
#define BOARD_FB_PARTS 1            // celý snímek 240×240 najednou (57 kB) -> obraz se kreslí jedním průchodem
#define BOARD_FW_ASSET "firmware-ota-ESP32-S3-"  // + verze + ".bin" = soubor v GitHub Release pro OTA

#else
// ---------------- ESP32-C3 Super Mini ----------------
#define BOARD_NAME "ESP32-C3 Super Mini"
#define BOARD_PIN_BUTTON 9          // tlačítko BOOT na desce
#define BOARD_PIN_RST 0
#define BOARD_PIN_CS 1
#define BOARD_PIN_DC 10
#define BOARD_PIN_MOSI 3
#define BOARD_PIN_SCLK 4
#define BOARD_SPI_FREQ 40000000     // 80 MHz často funguje taky, 40 je jistota
#define BOARD_BL_PINS {-1, 5, 6, 7, 20, 21}
// ESP32-C3 Super Mini má špatně navrženou anténu; s plným výkonem se často
// nepřipojí k WiFi (hotspot není vidět). Snížení vysílacího výkonu to typicky vyřeší.
#define BOARD_WIFI_LOW_TX true
#define BOARD_PLANES_LOCAL_MS 5000
#define BOARD_RADAR_FRAMES 6        // 6 × 5 min = 30 min
#define BOARD_RADAR_POOL 12288      // každý kB tu chybí šifrovanému spojení
#define BOARD_ROUTE_CACHE 6
#define BOARD_FB_PARTS 3            // obraz po třetinách (19 kB), celý snímek by chyběl pro TLS
#define BOARD_FW_ASSET "firmware-ota-ESP32-C3-"
// Starší verze (do v0.19.x) hledají firmware.bin – Release ho pro C3 obsahuje i nadále
// a nová verze ho použije, kdyby soubor s novým názvem chyběl.
#define BOARD_FW_LEGACY "firmware.bin"
#endif
