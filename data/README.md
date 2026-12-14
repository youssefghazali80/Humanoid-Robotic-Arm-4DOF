# Archived trajectory data

- `original_trajectory.mat`: historical MATLAB workspace supplied by the team.
- `original_trajectory.csv`: portable export of the original a/b/c joint matrices (degrees) and corresponding x/y/z vectors (meters), one row per sample. Segment time is relative to each segment, derived from the workspace's 0.1-second sample interval.

The original Arduino lookup data is stored separately in firmware/robot_arm/trajectory_data.h and is not the same revision as this MAT file.

The archive contains references, not measured physical positions.
