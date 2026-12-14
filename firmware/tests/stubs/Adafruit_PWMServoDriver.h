#pragma once
#include <stdint.h>
struct Adafruit_PWMServoDriver {
    unsigned begins = 0;
    unsigned frequencyChanges = 0;
    unsigned writes = 0;
    void begin() { ++begins; }
    void setPWMFreq(uint16_t) { ++frequencyChanges; }
    void setPWM(uint8_t, uint16_t, uint16_t) { ++writes; }
};
