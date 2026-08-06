% run_all_ramsey_baseline.m
% Runs the six constrained Ramsey optimizations at the baseline calibration.
% Each scenario is launched in its own MATLAB subprocess so that the `clear; clc;`
% at the top of optimize_ramsey_*.m does not wipe this script's loop state.
% Produces optimal_results.mat inside each Exp*/ folder and aggregates into all_results.mat.

ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end

ms_scenarios = { ...
    'Exp1_Tax',           'optimize_ramsey_tax_only'; ...
    'Exp2_Subsidy',       'optimize_ramsey_subsidy'; ...
    'Exp3_Investment',    'optimize_ramsey_ginv'; ...
    'Exp4_Tax_Subsidy',   'optimize_ramsey_mix'; ...
    'Exp5_Tax_Investment','optimize_ramsey_mix'; ...
    'Exp6_All_Three',     'optimize_ramsey_mix'; ...
};

ms_matlab = fullfile(matlabroot, 'bin', 'matlab.exe');
if ~exist(ms_matlab, 'file')
    ms_matlab = fullfile(matlabroot, 'bin', 'matlab');  % *nix
end

fprintf('\n===== Running Ramsey baseline (6 scenarios) =====\n');
ms_overall_tic = tic;
for ms_iexp = 1:size(ms_scenarios,1)
    ms_scen = ms_scenarios{ms_iexp,1};
    ms_drv  = ms_scenarios{ms_iexp,2};
    ms_t = tic;
    fprintf('\n--- %s (%s) ---\n', ms_scen, ms_drv);
    ms_cmd = sprintf('"%s" -batch "cd(''%s''); %s"', ms_matlab, fullfile(ms_root, ms_scen), ms_drv);
    ms_status = system(ms_cmd);
    fprintf('   exit=%d, elapsed: %.1f s\n', ms_status, toc(ms_t));
end

% Aggregate
cd(ms_root);
results = struct();
for ms_iexp = 1:size(ms_scenarios,1)
    ms_scen = ms_scenarios{ms_iexp,1};
    ms_mat = fullfile(ms_root, ms_scen, 'optimal_results.mat');
    if exist(ms_mat, 'file')
        ms_r = load(ms_mat);
        ms_r.scenario = ms_scen;
        results.(ms_scen) = ms_r;
    end
end
save('all_results.mat', 'results');

fprintf('\n===== DONE in %.1f s =====\n', toc(ms_overall_tic));
fprintf('Aggregated results saved to %s/all_results.mat\n', ms_root);
fprintf('Next: run generate_Table1 and generate_transition_figures.\n');
