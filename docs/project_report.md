# Project technical notes

## Objective

The original team built and modeled a four-revolute-joint right Poppy-inspired humanoid arm for a tea-stirring demonstration. The work covered standard DH kinematics, differential kinematics, task-space trajectory planning, CAD import into Simscape Multibody, servo actuation and integration of a physical prototype.

## DH model

This table is taken from the project's original DH model and the MATLAB forward-kinematics code. All lengths are meters; the symbolic offsets in this table are radians.

| Joint | θ | d | a | α |
| --- | --- | ---: | ---: | --- |
| 1 | q1 | -0.0759 | 0 | -π/2 |
| 2 | q2 − π/2 | 0 | 0 | π/2 |
| 3 | q3 − π/2 | -0.14056 | 0 | π/2 |
| 4 | q4 − π/2 | 0.01278 | 0.1511 | 0 |

The end-effector position is the translation of T04, the product of the four standard DH transforms. The 6×4 geometric Jacobian maps joint rates to linear/angular velocity. The 3×4 position Jacobian is used for position-only IK; orientation is not independently constrained.

The 2023 inverse-kinematics code used Jacobian pseudoinverse iterations. The numeric revision uses damped least squares, step-size limiting, backtracking and an explicit convergence result. It does not impose joint limits or collision constraints.

## Historical path

The submitted MAT-file records a 5-second approach, a 3-second transition and a 3-second circular segment (0.1-second nominal sample interval; both segment endpoints are retained). The original report describes multiple stirred circles. The historical Arduino arrays have the same number of samples but differ numerically from the saved MATLAB plan; they remain separate datasets.

## Hardware

The report lists four servos, a 3D-printed arm, Arduino, servo driver, wiring, power supply and mounting fasteners. The prototype was physically assembled by the team. The firmware maps four commanded angles to PWM channels 0, 2, 4 and 6. The original code's servo pulse mapping is retained in the revised software, not represented as a verified calibration procedure.

## Evidence and scope

The original report included analytical and simulation comparisons at selected poses and photographs of the demonstrator. The included numerical check independently recomputes 113 archived reference samples using the DH model. Actual robot repeatability, payload, force, closed-loop stability and physical position error were not measured in this repository revision. No AI or computer vision subsystem is claimed.
