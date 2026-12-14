# 4-DOF Humanoid Robotic Arm

A robotics engineering team project combining robot kinematics, task-space motion planning, MATLAB/Simulink simulation, Arduino servo control and a physical Poppy-inspired arm. The original demonstration moves the right arm toward a cup and executes a stirring motion.

**EDPT1009 Robotics · German University in Cairo · 2023**

<p align="center">
  <img src="media/arm-prototype.jpg" alt="Physical arm prototype with servo wiring" width="270">
  <img src="media/robot-assembly.jpg" alt="Assembled humanoid demonstrator" width="270">
</p>

## Hardware demonstrations

- [Full humanoid prototype performing the stirring motion (11 seconds, muted)](media/full-prototype-demo.mp4)
- [Original hardware demonstration excerpt (12 seconds, muted)](media/hardware-demo.mp4)

[Technical project notes](docs/project_report.md) · [Validation details](docs/validation.md)

## My contribution

I contributed across the software side of the team project: forward and inverse kinematics, Jacobian-based differential kinematics, task-space trajectory planning, MATLAB/Simulink simulation and Arduino-based servo control. Mechanical design, fabrication and physical arm integration were carried out by other team members. This repository acknowledges the entire team; the hardware prototype was a collaborative result.

## Technical overview

- **Manipulator:** four revolute joints, three-dimensional end-effector position.
- **Model:** standard Denavit–Hartenberg transforms and geometric Jacobian.
- **Motion planning:** a curved approach, a straight-line transition and a circular stirring segment.
- **Simulation:** MATLAB R2023b, Simulink and Simscape Multibody with imported CAD geometry.
- **Firmware:** Arduino and PCA9685-compatible PWM servo driver, with recorded joint command tables.
- **Portfolio revision:** standalone numeric FK/IK with bounded iteration, validated archived trajectory replay, fixed-point command data and a dry-run-first firmware sketch.

```mermaid
flowchart TD
    A["Cartesian reference trajectory"] --> B["Position inverse kinematics"]
    B --> C["Joint angle samples"]
    C --> D["Forward kinematics / MATLAB verification"]
    C --> E["Servo calibration and PWM mapping"]
    E --> F["Arduino + servo driver"]
    F --> G["Physical four-joint arm"]
```

The diagram describes the software workflow; the historical MATLAB plan and the source Arduino command arrays are **different archived revisions**, not a verified end-to-end transfer of the same trajectory.

## Numerical validation

![Forward kinematics of the archived trajectory and numerical discrepancies](media/trajectory-validation.png)

The saved MATLAB data contains **113 samples** over three segments. Recomputing positions from the supplied DH parameters and saved joint angles gives the following consistency check:

| Segment | Samples | RMS discrepancy | Maximum discrepancy |
| --- | ---: | ---: | ---: |
| 1 — approach | 51 | 0.022 mm | 0.081 mm |
| 2 — transition | 31 | 0.013 mm | 0.022 mm |
| 3 — circular | 31 | 0.086 mm | 0.134 mm |
| All | 113 | 0.048 mm | 0.134 mm |

These are **model-to-saved-data differences**, not measured physical positioning errors. The hardware photos and muted demonstration clips document the original prototype; no new hardware performance experiment was conducted.

## Getting started

### 1. Reproduce the archived numerical check (Python)

```bash
python -m pip install -r requirements.txt
python tools/validate_archived_trajectory.py
python -m unittest discover -s tests -v
```

The independent Python check uses NumPy and the included CSV file. No MATLAB installation or physical arm is needed.

### 2. Explore the revised MATLAB kinematics

From the repository root in MATLAB:

```matlab
addpath('matlab/kinematics','matlab/trajectory_planning')
results = runtests('matlab/tests');
assert(all([results.Passed]))
replay_archived_trajectory();
```

The standalone numeric scripts use radians and meters. They are intended for simulation and analysis only, without collision avoidance or limits. See [MATLAB notes](matlab/README.md).

### 3. Inspect the Arduino firmware

Open [robot_arm.ino](firmware/robot_arm/robot_arm.ino) in the Arduino IDE. Install the Adafruit PWM Servo Driver library. The revised sketch defaults to **dry-run mode** with motor initialization and PWM writes disabled. Send `s` over serial at 115200 baud to inspect the planned PWM counts.

Run locally available host-side tests:

```bash
mkdir -p build
g++ -std=c++11 -Wall -Wextra -pedantic firmware/tests/test_servo_mapping.cpp -o build/arm-servo-test
./build/arm-servo-test
g++ -std=c++11 -Wall -Wextra -pedantic -Ifirmware/tests/stubs firmware/tests/test_dry_run.cpp -o build/arm-dry-run-test
./build/arm-dry-run-test
```

See [firmware notes](firmware/README.md) for hardware safety and calibration requirements. Do not activate the arm without independent hardware verification.

### 4. Open the historical Simscape model

The original SLX and model import data are included. Full visualization requires the 11 large STEP geometry files from the original authorized project archive, which are excluded from normal Git storage. See [simulation setup](simulation/README.md) for the asset manifest and importer.

## Repository layout

| Directory | Contents |
| --- | --- |
| [matlab/](matlab/) | Numeric kinematics, trajectory replay, MATLAB tests and historical source |
| [firmware/](firmware/) | Arduino sketch, fixed-point samples, mapping tests and original sketch |
| [simulation/](simulation/) | Historical Simscape model, data and setup instructions |
| [data/](data/) | Archived MATLAB trajectory MAT file and portable CSV |
| [hardware/cad/](hardware/cad/) | CAD dependency manifest and import instructions |
| [tools/](tools/) | Trajectory validation and CAD import utilities |
| [tests/](tests/) | Independent numerical checks |
| [media/](media/) | Original hardware photos, two muted demonstration clips and numerical validation plot |
| [docs/](docs/) | Technical notes, validation status and attribution |

## Team and attribution

This project was developed by the EDPT1009 Robotics team at the German University in Cairo:

- Karim W. Taher
- Alaa H. Amin
- Yousef A. Hamouda
- Abdelrahman M. Monier
- Youssef M. Ghazaly

The original Arduino source acknowledges a servo-mapping example by Ahmad Nejrabi (Robojax). Poppy humanoid designs, servo CAD and third-party libraries retain their respective attribution and licensing terms. The original submission does not specify a project-wide open-source license, so no new blanket license is asserted here. See [attribution](docs/attribution.md).

## Status

Educational prototype and portfolio revision. Python numerical checks and host-side C++ mapping/mocked dry-run tests passed. MATLAB, Arduino board compilation, Simscape execution and actual motor operation were not available for retesting. The legacy files and original physical demonstration are not proof that the revised firmware has been deployed.
