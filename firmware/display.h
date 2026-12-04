#pragma once
#include <LovyanGFX.hpp>
#include "board.h"

// Kulatý displej GC9A01 1,28" 240×240, nebo (varianta esp32s3_360) GC9B72 2,1" 360×360.
// Piny podle desky v board.h, u obou displejů stejné:
//   VCC -> 3V3, GND -> GND
//   RST -> GPIO 0 (C3) / GPIO 2 (S3), CS -> GPIO 1, DC -> GPIO 10
//   SDA (MOSI) -> GPIO 3, SCL (SCLK) -> GPIO 4
//   BL (podsvícení), pokud ho modul má vyvedené: volný GPIO vybraný v nastavení jasu
//   (u 2,1" modulu GPIO 5), nebo 3V3. SDO a TE 2,1" modulu se nezapojují.

#ifdef BOARD_DISPLAY_GC9B72
namespace lgfx {
inline namespace v1 {
// Panel_GC9B72 z LovyanGFX 1.3.0 (FreeBSD licence, lovyan03/LovyanGFX,
// inicializace podle xboot/xstar fb-gc9b72.c). Projekt používá LovyanGFX 1.2.7,
// která ho ještě nemá, a starší displeje se kvůli němu nemusí přecházet na novou verzi.
struct Panel_GC9B72 : public Panel_GC9xxx {
  Panel_GC9B72(void) {
    _cfg.panel_width = _cfg.memory_width = 360;
    _cfg.panel_height = _cfg.memory_height = 360;
    _cfg.dummy_read_pixel = 16;
    _nop_closing = false;  // stejně jako GC9A01: NOP na konci přenosu panelu vadí
  }

 protected:
  const uint8_t* getInitCommands(uint8_t listno) const override {
    static constexpr uint8_t list0[] = {
        0xFE, 0,
        0xEF, 0,
        0x80, 1, 0x19,
        0x82, 1, 0x09,
        0x83, 1, 0x03,
        0x88, 1, 0x00,
        0x89, 1, 0x38,
        0x8A, 1, 0x40,
        0x8B, 1, 0x0A,
        0x8C, 1, 0x00,
        0x81, 1, 0xFF,
        0x84, 1, 0xFF,
        0x85, 1, 0xFF,
        0x86, 1, 0xFF,
        0x87, 1, 0xFF,
        0x8E, 1, 0xFF,
        0x8F, 1, 0xFF,
        0x98, 1, 0x3E,
        0x99, 1, 0x3E,
        0x7D, 1, 0x72,
        0x70, 10, 0x02, 0x03, 0x03, 0x06, 0x03, 0x03, 0x09, 0x07, 0x09, 0x03,
        0x90, 4, 0x06, 0x06, 0x01, 0x01,
        0x93, 3, 0x02, 0xFF, 0x00,
        0xCB, 1, 0x02,
        0xFB, 2, 0x00, 0x00,
        0xF6, 1, 0xC0,
        0x6C, 7, 0x00, 0x00, 0x22, 0x00, 0xCC, 0x04, 0x58,
        0xAA, 2, 0x0B, 0x00,
        0xEC, 1, 0x07,
        0xF9, 1, 0x40,
        0xEB, 2, 0x01, 0x67,
        0x74, 6, 0x01, 0x60, 0x00, 0x00, 0x00, 0x00,
        0xB5, 3, 0x14, 0x14, 0x14,
        0x6E, 32,
          0x0B, 0x0B, 0x09, 0x09, 0x13, 0x13, 0x11, 0x11,
          0x16, 0x15, 0x01, 0x04, 0x00, 0x0D, 0x1D, 0x00,
          0x00, 0x1D, 0x0D, 0x00, 0x04, 0x08, 0x15, 0x16,
          0x12, 0x12, 0x14, 0x14, 0x0A, 0x0A, 0x0C, 0x0C,
        0x60, 4, 0x38, 0x1C, 0x13, 0x56,
        0x61, 4, 0xF8, 0x0A, 0x13, 0x56,
        0x62, 4, 0xF8, 0x0B, 0x13, 0x56,
        0x63, 4, 0x38, 0x1C, 0x13, 0x56,
        0x64, 6, 0x38, 0x20, 0x72, 0xF8, 0x13, 0x56,
        0x65, 6, 0x78, 0x1A, 0x70, 0x0B, 0x56, 0x13,
        0x66, 6, 0x38, 0x24, 0x72, 0xFC, 0x13, 0x56,
        0x68, 7, 0xB3, 0x08, 0x0E, 0x08, 0x0E, 0x0A, 0x0A,
        0x69, 7, 0xB3, 0x08, 0x0E, 0x08, 0x0E, 0x0A, 0x0A,
        0x6A, 2, 0x00, 0x00,
        0x3A, 1, 0x05,  // COLMOD: 16 bitů na pixel (RGB565)
        0x36, 1, 0x00,  // MADCTL
        0x7C, 2, 0xB6, 0x29,
        0xAC, 1, 0x40,
        0xC3, 1, 0x1A,
        0xC4, 1, 0x24,
        0xC9, 1, 0x2F,
        0xF0, 6, 0x11, 0x17, 0x08, 0x06, 0x05, 0x38,
        0xF1, 6, 0x4D, 0x72, 0x72, 0x2D, 0x34, 0x8F,
        0xF2, 6, 0x11, 0x17, 0x08, 0x06, 0x05, 0x38,
        0xF3, 6, 0x4D, 0x72, 0x72, 0x2D, 0x34, 0x8F,
        0xB4, 1, 0x0A,
        0x35, 1, 0x00,
        0xFE, 0,
        0xEE, 0,
        0x11, 0 + CMD_INIT_DELAY, 120,  // sleep out
        0x29, 0,                        // display on
        0xFF, 0xFF,                     // konec
    };
    switch (listno) {
      case 0: return list0;
      default: return nullptr;
    }
  }
};
}  // namespace v1
}  // namespace lgfx
#endif

class LGFX : public lgfx::LGFX_Device {
#ifdef BOARD_DISPLAY_GC9B72
  lgfx::Panel_GC9B72 _panel;
#else
  lgfx::Panel_GC9A01 _panel;
#endif
  lgfx::Bus_SPI _bus;

 public:
  LGFX() {
    {
      auto cfg = _bus.config();
      cfg.spi_host = SPI2_HOST;
      cfg.spi_mode = 0;
      cfg.freq_write = BOARD_SPI_FREQ;
      cfg.freq_read = 16000000;
      cfg.spi_3wire = true;
      cfg.use_lock = true;
      cfg.dma_channel = SPI_DMA_CH_AUTO;
      cfg.pin_sclk = BOARD_PIN_SCLK;
      cfg.pin_mosi = BOARD_PIN_MOSI;
      cfg.pin_miso = -1;
      cfg.pin_dc = BOARD_PIN_DC;
      _bus.config(cfg);
      _panel.setBus(&_bus);
    }
    {
      auto cfg = _panel.config();
      cfg.pin_cs = BOARD_PIN_CS;
      cfg.pin_rst = BOARD_PIN_RST;
      cfg.pin_busy = -1;
      cfg.panel_width = BOARD_PANEL_SIZE;
      cfg.panel_height = BOARD_PANEL_SIZE;
      cfg.offset_x = 0;
      cfg.offset_y = 0;
      cfg.offset_rotation = 0;
      cfg.readable = false;
#ifdef BOARD_DISPLAY_GC9B72
      // GC9B72: bez inverze, pořadí RGB (podle ostatních ovladačů tohoto panelu);
      // obrácené nebo prohozené barvy -> přepni invert / rgb_order
      cfg.invert = false;
      cfg.rgb_order = true;
#else
      cfg.invert = true;
      cfg.rgb_order = false;
#endif
      cfg.dlen_16bit = false;
      cfg.bus_shared = false;
      _panel.config(cfg);
    }
    setPanel(&_panel);
  }
};
