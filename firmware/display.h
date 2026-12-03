#pragma once
#include <LovyanGFX.hpp>
#include "board.h"

// GC9A01 240x240 kulatý displej, piny podle desky v board.h
//   VCC -> 3V3, GND -> GND
//   RST -> GPIO 0 (C3) / GPIO 2 (S3), CS -> GPIO 1, DC -> GPIO 10
//   SDA (MOSI) -> GPIO 3, SCL (SCLK) -> GPIO 4
// Podsvícení (BL), pokud ho modul má vyvedené, připoj na 3V3.

class LGFX : public lgfx::LGFX_Device {
  lgfx::Panel_GC9A01 _panel;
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
      cfg.panel_width = 240;
      cfg.panel_height = 240;
      cfg.offset_x = 0;
      cfg.offset_y = 0;
      cfg.offset_rotation = 0;
      cfg.readable = false;
      cfg.invert = true;
      cfg.rgb_order = false;
      cfg.dlen_16bit = false;
      cfg.bus_shared = false;
      _panel.config(cfg);
    }
    setPanel(&_panel);
  }
};
