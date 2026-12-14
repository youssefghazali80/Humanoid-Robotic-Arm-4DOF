function model = setup_simulation()
%SETUP_SIMULATION Load the archival model with local paths (no physical IO).
here = fileparts(mfilename('fullpath'));
model = 'Assembly_R_Simscape';
root = fileparts(here);
cad = fullfile(root,'hardware','cad');
manifest = readtable(fullfile(cad,'manifest.csv'),'TextType','string');
for n = 1:height(manifest)
    if ~isfile(fullfile(cad,manifest.filename(n)))
        error('Missing CAD geometry: %s. See simulation/README.md.',manifest.filename(n))
    end
end
addpath(cad,here);
load_system(fullfile(here,[model '.slx']));
workspace = get_param(model,'ModelWorkspace');
workspace.DataSource = 'MATLAB File';
workspace.FileName = fullfile(here,'Assembly_R_DataFile1.m');
reload(workspace);
open_system(model);
end
