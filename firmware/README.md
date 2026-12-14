# Arduino firmware

The revised sketch keeps the original Arduino lookup-table samples, represented as signed 16-bit centidegrees rather than narrowing floating-point literals to an 8-bit signed type. AVR builds use flash-stored tables. The mapping retains the original PWM calibration and channel assignments, rejects out-of-range values and requires an explicit serial start.

## Dependencies and dry run

- Arduino-compatible board and the Arduino IDE.
- Adafruit PWM Servo Driver library (and its dependencies).
- A serial monitor at 115200 baud.

Open `robot_arm/robot_arm.ino`. The default `ENABLE_MOTORS = false` performs no PWM initialization or writes; sending `s` prints the planned counts instead. For safety, keep servos disconnected during initial testing.

The new sample interval (100 ms) and four stirring repetitions are demonstration defaults based on archived planning data and the report, **not measured firmware timing or a reproduced hardware trial**. The original source used different intervals and repetitions. The original sketch is preserved as `legacy_original.ino.txt`.

## Safety and verification

This is an educational prototype; software range checks do not model collisions, mechanical stops, motor load or emergency stopping. Do not enable motor output without independently checking the mechanical limits, calibration, power supply, mounting, trajectory continuity and a hardware emergency stop. Test with the arm unloaded and keep people and hot liquids away from the test area.

The host-side C++ test checks mapping endpoints, invalid inputs, sample counts and every recorded command:

```bash
mkdir -p build
g++ -std=c++11 -Wall -Wextra -pedantic firmware/tests/test_servo_mapping.cpp -o build/arm-servo-test
build/arm-servo-test
```

Actual Arduino compilation and flashing require the board and toolchain. They have not been performed for this revision.

The separate mock build exercises the sketch's dry-run control flow without a board:

```bash
g++ -std=c++11 -Wall -Wextra -pedantic -Ifirmware/tests/stubs firmware/tests/test_dry_run.cpp -o build/arm-dry-run-test
./build/arm-dry-run-test
```

The mock is not a hardware emulator or an Arduino library compatibility test.
