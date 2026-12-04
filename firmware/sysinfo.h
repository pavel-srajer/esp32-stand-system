#pragma once
#include <Arduino.h>
#include <ArduinoJson.h>

// Systémové informace pro webové rozhraní (/system, /api/status).
void sysinfoBegin();               // spustí měření vytížení CPU
void sysinfoJson(JsonObject o);    // naplní JSON
int sysinfoCpuLoad();              // vytížení CPU za poslední sekundu [%]
// použitý displej, např. "GC9B72 2,1\" 360x360" (v angličtině s desetinnou tečkou)
const char* sysinfoDisplayName();

// Plánovaný noční restart (nastavení gCfg.rbMode); volat jednou za minutu.
void sysinfoNightlyRestart();

// Údaje aplikace (letadla, počasí, úlohy) – implementováno v main.cpp
void appStatusJson(JsonObject o);
