# Historical Simscape model

The original Simulink/Simscape Multibody assembly was saved in MATLAB R2023b. The SLX file and generated import data are preserved, with the hard-coded absolute Windows workspace filename replaced by its local basename and incidental user metadata removed.

Requirements: MATLAB R2023b, Simulink, Simscape and Simscape Multibody. The legacy symbolic scripts additionally use Symbolic Math Toolbox and may require other toolboxes (e.g. angle wrapping).

The model references 11 original STEP assets. Their exact names, sizes and SHA-256 checksums are listed in [the CAD manifest](../hardware/cad/manifest.csv). These large CAD files are not included in the repository.

If you have the original authorized course archive, import just those geometry files from the repository root:

```bash
python tools/import_simscape_assets.py /path/to/EDPT1009_TeamNumber_O_29_M05.zip
```

Then in MATLAB:

```matlab
addpath('simulation')
setup_simulation()
```

Review block parameters and solver settings before running the historical simulation. The historical embedded MATLAB Function blocks were left unchanged: they are **not** the revised numeric functions in `matlab/kinematics/`. The standalone kinematics and archived trajectory replay do not require geometry or the SLX model.

The model package and dependencies were inspected and the geometry file names checked, but loading and simulating it could not be verified without MATLAB/Simscape.
