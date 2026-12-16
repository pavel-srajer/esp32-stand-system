#pragma once
// Rozdíly mezi deskami. Deska se pozná podle čipu, pro který se sestavuje
// (PlatformIO env esp32c3 / esp32s3, v Arduino IDE podle vybrané desky).
#include <Arduino.h>

// Balíček pro Arduino IDE z Release obsahuje fw_board.h s deskou, pro kterou je.
// Při výběru jiné desky v Arduino IDE překlad skončí srozumitelnou chybou.
#if __has_include("fw_board.h")
#include "fw_board.h"
#endif
#if defined(FW_BOARD_ESP32S3_360) && !defined(CONFIG_IDF_TARGET_ESP32S3)
#error "Tento balíček je pro ESP32-S3 Super Mini s displejem 2,1\" 360×360: v Arduino IDE vyber desku ESP32S3 Dev Module."
#endif
#if defined(FW_BOARD_ESP32S3) && !defined(CONFIG_IDF_TARGET_ESP32S3)
#error "Tento balíček je pro ESP32-S3 Super Mini: v Arduino IDE vyber desku ESP32S3 Dev Module (nebo stáhni balíček esp32-c3-gc9a01)."
#endif
#if defined(FW_BOARD_ESP32C3) && !defined(CONFIG_IDF_TARGET_ESP32C3)
#error "Tento balíček je pro ESP32-C3 Super Mini: v Arduino IDE vyber desku ESP32C3 Dev Module (nebo stáhni balíček esp32-s3-gc9a01)."
#endif
#if !defined(CONFIG_IDF_TARGET_ESP32C3) && !defined(CONFIG_IDF_TARGET_ESP32S3)
#error "Podporované desky: ESP32-C3 Super Mini (ESP32C3 Dev Module) a ESP32-S3 Super Mini (ESP32S3 Dev Module)."
#endif

#if defined(CONFIG_IDF_TARGET_ESP32S3)
// ---------------- ESP32-S3 Super Mini ----------------
#define BOARD_PIN_BUTTON 0          // tlačítko BOOT na desce
// displej: stejné piny jako u C3, jen RST nemůže na GPIO 0 (tlačítko BOOT)
#define BOARD_PIN_RST 2
#define BOARD_PIN_CS 1
#define BOARD_PIN_DC 10
#define BOARD_PIN_MOSI 3
#define BOARD_PIN_SCLK 4
#define BOARD_BL_PINS {-1, 5, 6, 7, 8, 9, 11, 12, 13}  // GPIO 19/20 = USB
#define BOARD_WIFI_LOW_TX false     // anténa S3 Super Mini nepotřebuje snížený výkon
#define BOARD_PLANES_LOCAL_MS 2000  // vlastní přijímač v domácí síti
#define BOARD_RADAR_FRAMES 12       // 12 × 5 min = 1 h animace
#define BOARD_RADAR_POOL 32768      // S3 má 512 kB RAM, vejde se i bez PSRAM
#define BOARD_ROUTE_CACHE 12
#define WEB_OWN_TASK 1              // web ve vlastní úloze, odpovídá i během stahování
#define BOARD_PUSH_LINES 12         // řádků na jedno odeslání do displeje (méně přenosů -> rychlejší obraz)
#define BOARD_LOGO_CACHE 48         // log v RAM (i "logo neexistuje")
#define BOARD_LOGO_POOL_X 4         // blok pro loga v RAM = X × 6 272 B (≈ 32 log)
#define BOARD_POOLS_PSRAM 1         // bloky pro radar a loga v PSRAM (když je), viz pool.h
#if defined(FW_BOARD_ESP32S3_360)
// obraz po polovinách (29 kB): zvětšení na 360×360 potřebuje navíc 13 kB na řádky a celý snímek
// by vzal blok, který chybí šifrování (stahování letadel hlásilo "HTTP -1 (RAM: blok 22 kB)")
#define BOARD_FB_PARTS 2
// varianta s kulatým displejem 2,1" 360×360 (řadič GC9B72, modul TZT s piny GND VCC SCL SDA RST DC CS BL SDO TE)
//   PlatformIO env esp32s3_360, v Arduino IDE balíček esp32-s3-gc9b72 (fw_board.h)
#define BOARD_NAME "ESP32-S3 Super Mini"
#define BOARD_DISPLAY_GC9B72 1
#define BOARD_SPI_FREQ 40000000     // 360×360 je 2,25× víc dat; 40 MHz je u GC9B72 jistota
#define BOARD_BL_DEFAULT 5          // modul má pin BL vyvedený -> GPIO 5, jas se řídí PWM
#define BOARD_BL_FIXED 1            // pin BL se nevybírá v nastavení, je vždy BOARD_BL_DEFAULT
#define BOARD_FW_ASSET "firmware-ota-ESP32-S3-GC9B72-"  // + verze + ".bin" = soubor v GitHub Release pro OTA
#else
#define BOARD_FB_PARTS 1            // celý snímek 240×240 najednou (57 kB) -> obraz se kreslí jedním průchodem
#define BOARD_NAME "ESP32-S3 Super Mini"
#define BOARD_SPI_FREQ 80000000     // S3 zvládne rychlejší SPI -> plynulejší animace
#define BOARD_FW_ASSET "firmware-ota-ESP32-S3-GC9A01-"  // + verze + ".bin" = soubor v GitHub Release pro OTA
#endif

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
#define WEB_OWN_TASK 0              // web obsluhuje síťová úloha mezi stahováními (zásobník navíc se nevejde)
#define BOARD_PUSH_LINES 4          // každý kB RAM tu chybí šifrovanému spojení (12 řádků = o 3,8 kB víc)
#define BOARD_LOGO_CACHE 16
#define BOARD_LOGO_POOL_X 1         // 6 272 B ≈ 8 log
#define BOARD_FW_ASSET "firmware-ota-ESP32-C3-GC9A01-"
#endif

// ---------------- displej ----------------
// Obraz se vždy kreslí v rozlišení 240×240 (všechna rozvržení obrazovek), displej
// 360×360 (GC9B72) ho při odeslání zvětší 1,5× s vyhlazením (viz pushHalf v main.cpp).
// Název displeje (web, úvodní obrazovka): řadič, úhlopříčka (desetinná čárka / tečka
// podle jazyka doplní sysinfoDisplayName()) a rozlišení.
#ifdef BOARD_DISPLAY_GC9B72
#define BOARD_PANEL_SIZE 360
#define BOARD_DISPLAY_CHIP "GC9B72"
#define BOARD_DISPLAY_INCH_INT 2
#define BOARD_DISPLAY_INCH_FRAC "1"
#else
#define BOARD_PANEL_SIZE 240
#define BOARD_DISPLAY_CHIP "GC9A01"
#define BOARD_DISPLAY_INCH_INT 1
#define BOARD_DISPLAY_INCH_FRAC "28"
#endif
#ifndef BOARD_BL_DEFAULT
#define BOARD_BL_DEFAULT -1         // většina modulů GC9A01 pin BL nemá
#endif
