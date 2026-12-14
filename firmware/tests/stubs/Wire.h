#pragma once
#include <stdint.h>
#include <stddef.h>
// Minimal host mock for control-flow testing only; not an Arduino emulator.
struct MockSerial {
    bool pending = false;
    size_t numericPrints = 0;
    size_t separators = 0;
    void begin(unsigned long) {}
    int available() { return pending ? 1 : 0; }
    int read() { pending = false; return 's'; }
    void print(uint16_t) { ++numericPrints; }
    void print(char) { ++separators; }
    void println(const char*) {}
};
extern MockSerial Serial;
inline void delay(unsigned long) {}
