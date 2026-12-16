#pragma once
#include <Arduino.h>
#include <esp_heap_caps.h>

// Velký pevný blok pro snímky radaru / loga. Na S3 s PSRAM leží v PSRAM, aby ve vnitřní
// RAM zbyl souvislý blok pro šifrování (TLS bere paměť jen z vnitřní RAM). Bez PSRAM
// se vezme z vnitřní RAM – alokuje se hned po startu, dokud je halda nerozdrobená.
inline uint8_t* poolAlloc(size_t n) {
  void* p = heap_caps_malloc(n, MALLOC_CAP_SPIRAM | MALLOC_CAP_8BIT);
  if (!p) p = heap_caps_malloc(n, MALLOC_CAP_INTERNAL | MALLOC_CAP_8BIT);
  if (p) memset(p, 0, n);
  else Serial.printf("[Paměť] blok %u B se nepodařilo alokovat!\n", (unsigned)n);
  return (uint8_t*)p;
}
