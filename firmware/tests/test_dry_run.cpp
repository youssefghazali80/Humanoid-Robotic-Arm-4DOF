#include <cassert>
#include <iostream>
#include "../robot_arm/robot_arm.ino"

MockSerial Serial;

int main() {
    static_assert(!ENABLE_MOTORS, "Motor output must default to disabled");
    setup();
    loop(); // No serial input must trigger no trajectory commands.
    assert(Serial.numericPrints == 0);
    Serial.pending = true;
    loop();
    const size_t points = pointCount(trajectory1) + pointCount(trajectory2)
                        + STIR_REPETITIONS * pointCount(trajectory3);
    assert(Serial.numericPrints == points * 4);
    assert(Serial.separators == points * 4);
    assert(pwm.begins == 0 && pwm.frequencyChanges == 0 && pwm.writes == 0);
    loop();
    assert(Serial.numericPrints == points * 4);
    std::cout << "Mock dry run passed: " << points << " points, zero PWM operations.\n";
}
