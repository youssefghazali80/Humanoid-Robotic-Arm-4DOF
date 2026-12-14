#pragma once
#include <stdint.h>

// Historical angle-to-PWM mapping (12-bit PCA9685 counts).
// These are calibration assumptions, not verified mechanical joint limits.
struct ServoCalibration {
    int16_t angleA;
    int16_t angleB;
    uint16_t pulseA;
    uint16_t pulseB;
    uint8_t channel;
};

static const ServoCalibration calibrations[4] = {
    { 9000,-9000,100,590,0},
    {-9000, 9000,110,600,2},
    { 9000,-9000, 90,580,4},
    {    0,18000,100,580,6}
};

// Centidegrees in, PWM counts out. Reject invalid commands instead of extrapolating.
inline bool angleToPulse(uint8_t joint, int16_t centidegrees, uint16_t& pulse) {
    if (joint >= 4) return false;
    const ServoCalibration& c = calibrations[joint];
    const int16_t low = c.angleA < c.angleB ? c.angleA : c.angleB;
    const int16_t high = c.angleA > c.angleB ? c.angleA : c.angleB;
    if (centidegrees < low || centidegrees > high) return false;
    const int32_t numerator = (static_cast<int32_t>(centidegrees)-c.angleA) *
                              (static_cast<int32_t>(c.pulseB)-c.pulseA);
    const int32_t denominator = static_cast<int32_t>(c.angleB)-c.angleA;
    const int32_t value = static_cast<int32_t>(c.pulseA)+numerator/denominator;
    if (value < 0 || value > 4095) return false;
    pulse = static_cast<uint16_t>(value);
    return true;
}
