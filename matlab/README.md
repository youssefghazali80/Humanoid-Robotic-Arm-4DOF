# MATLAB software

The supported analysis entry points use numeric standard DH transforms, a geometric Jacobian and a bounded damped least-squares position solver. Joint inputs use radians and positions use meters.

From the repository root in MATLAB R2023b or later:

```matlab
addpath('matlab/kinematics','matlab/trajectory_planning')
results = runtests('matlab/tests');
assert(all([results.Passed]))
replay_archived_trajectory()
```

The original 2023 MATLAB sources are retained under `legacy/` for attribution and reproducibility history. They contain inconsistent units, symbolic-only functions, hard-coded trajectories and unbounded iteration; they are not recommended as runnable entry points. The saved MATLAB trajectory and the original Arduino lookup tables represent different historical revisions. Do not mix them as if they were the same hardware trial.

The revised numeric analysis has no joint limit or collision model. It must not be used directly to actuate physical hardware. MATLAB is not installed in the packaging environment, so the MATLAB test suite has not been executed.
