%RUN_DEMO Run the authorised example set and save reproducible outputs.
% This script can be launched from any working directory. It never pauses.

projectRoot = fileparts(mfilename('fullpath'));
addpath(fullfile(projectRoot, 'src'));

C = obtenerConstantes();
results = run_batch(C.folderPath, C.resultsPath, true); %#ok<NASGU>
