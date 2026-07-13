%MAIN Backwards-compatible entry point for the non-interactive demo.
projectRoot = fileparts(fileparts(mfilename('fullpath')));
run(fullfile(projectRoot, 'run_demo.m'));
