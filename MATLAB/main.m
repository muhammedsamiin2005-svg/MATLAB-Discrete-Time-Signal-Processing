function main()
% MAIN Launch the Discrete-Time Signal Processing project.
% Run this function from the repository root after adding MATLAB to the path.

projectRoot = fileparts(fileparts(mfilename("fullpath")));
addpath(genpath(fullfile(projectRoot, "MATLAB")));

fprintf("MATLAB Discrete-Time Signal Processing\n");
fprintf("--------------------------------------\n");
fprintf("Launching the interactive GUI...\n");

discrete_signal_gui();
end
