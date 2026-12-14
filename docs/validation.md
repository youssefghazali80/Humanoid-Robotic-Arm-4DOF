# Validation status

## Executed locally during the portfolio revision

| Check | Result |
| --- | --- |
| Independent Python FK validation | 113 samples; RMS 0.048 mm, max 0.134 mm |
| Python unittest | 4 tests passed (zero pose, rigid transform, finite-difference Jacobian and archived dataset) |
| Host C++ mapping tests | Passed with C++11 and strict warnings: 113 points, 452 recorded joint commands, endpoint and bounds tests |
| Host C++ dry-run sketch mock | Passed: 206 replay points with four circular repetitions, no PWM initialization/writes |
| CAD manifest | All 11 original STEP assets imported and checksums verified; exact SLX reference match |

The Python check compares the original MATLAB reference coordinates with FK evaluated at original saved joint angles. It does not convert those samples into validated hardware commands, and it does not measure real hardware accuracy.

## Not executed

- MATLAB test suite, Simulink and Simscape simulation: MATLAB not installed in the packaging environment.
- Arduino board compilation, library-specific behavior, serial timing and motor operation: board and Arduino CLI unavailable. The mock tests only validate the local sketch's control flow and mapping.
- Hardware testing, collision checking, independent measurement of tracking accuracy, and safety certification.

The revised firmware defaults to no motor communication, and the original source is provided for historical review only. The numeric MATLAB solver is an offline position solver, not a physical robot controller.
