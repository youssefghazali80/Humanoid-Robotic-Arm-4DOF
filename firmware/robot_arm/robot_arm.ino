#include <Wire.h>
#include <Adafruit_PWMServoDriver.h>
#include "trajectory_data.h"
#include "servo_mapping.h"

// Dry-run is intentional. Keep false until the hardware is independently
// calibrated and reviewed. This software has no collision detection or e-stop.
constexpr bool ENABLE_MOTORS = false;
constexpr uint16_t SAMPLE_INTERVAL_MS = 100;
constexpr uint8_t STIR_REPETITIONS = 4;
constexpr uint16_t PWM_FREQUENCY_HZ = 60;
Adafruit_PWMServoDriver pwm;

template <size_t N>
bool validateTrajectory(const int16_t (&table)[N][4]) {
    uint16_t pulse;
    for (size_t step = 0; step < N; ++step)
        for (uint8_t joint = 0; joint < 4; ++joint)
            if (!angleToPulse(joint, readAngle(table, step, joint), pulse)) return false;
    return true;
}

template <size_t N>
bool playTrajectory(const int16_t (&table)[N][4]) {
    for (size_t step = 0; step < N; ++step) {
        uint16_t pulses[4];
        for (uint8_t joint = 0; joint < 4; ++joint)
            if (!angleToPulse(joint, readAngle(table, step, joint), pulses[joint]))
                return false;
        for (uint8_t joint = 0; joint < 4; ++joint) {
            if (ENABLE_MOTORS) pwm.setPWM(calibrations[joint].channel, 0, pulses[joint]);
            Serial.print(pulses[joint]);
            Serial.print(joint == 3 ? '\n' : ',');
        }
        delay(SAMPLE_INTERVAL_MS);
    }
    return true;
}

void setup() {
    Serial.begin(115200);
    if (ENABLE_MOTORS) {
        pwm.begin();
        pwm.setPWMFreq(PWM_FREQUENCY_HZ);
    }
    Serial.println(ENABLE_MOTORS ? "MOTOR MODE: send s to start."
                                : "DRY RUN: send s to print planned PWM counts.");
}

void loop() {
    if (!Serial.available()) return;
    if (Serial.read() != 's') return;
    if (!validateTrajectory(trajectory1) || !validateTrajectory(trajectory2) ||
        !validateTrajectory(trajectory3)) {
        Serial.println("Invalid angle: sequence rejected.");
        return;
    }
    if (!playTrajectory(trajectory1) || !playTrajectory(trajectory2)) {
        Serial.println("Sequence rejected.");
        return;
    }
    for (uint8_t n = 0; n < STIR_REPETITIONS; ++n) {
        if (!playTrajectory(trajectory3)) {
            Serial.println("Sequence rejected.");
            return;
        }
    }
    Serial.println("Sequence complete.");
}
