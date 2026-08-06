% run_all_sensitivity.m
% Re-solves the constrained Ramsey problem for all six policy scenarios under
% alternative calibrations of four structural parameters: EPSILONN, OMEGAG, XII, THETAPUB.
% Each parameter is perturbed +/- from baseline.
%
% Each scenario is launched in its own MATLAB subprocess (same pattern as
% run_all_ramsey_baseline.m) so that the `clear; clc;` at the top of
% optimize_ramsey_*.m does not wipe this script's loop state. After all 48
% optimizations finish, aggregate_calibration is run once per (param, side).

ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end

ms_params  = {'EPSILONN','OMEGAG','XII','THETAPUB'};
ms_sides   = {'low','high'};
ms_scens   = {'Exp1_Tax','Exp2_Subsidy','Exp3_Investment','Exp4_Tax_Subsidy','Exp5_Tax_Investment','Exp6_All_Three'};
ms_drivers = {'optimize_ramsey_tax_only','optimize_ramsey_subsidy','optimize_ramsey_ginv','optimize_ramsey_mix','optimize_ramsey_mix','optimize_ramsey_mix'};

ms_matlab = fullfile(matlabroot, 'bin', 'matlab.exe');
if ~exist(ms_matlab, 'file')
    ms_matlab = fullfile(matlabroot, 'bin', 'matlab');
end

fprintf('\n===== Running Ramsey sensitivity (4 params x 2 sides x 6 scenarios = 48 optimizations) =====\n');
ms_overall_tic = tic;

% Flatten into a single task list (easier to resume if needed)
ms_tasks = {};
for ip = 1:numel(ms_params)
    for is = 1:numel(ms_sides)
        for isc = 1:numel(ms_scens)
            ms_tasks(end+1,:) = {ms_params{ip}, ms_sides{is}, ms_scens{isc}, ms_drivers{isc}};  %#ok<SAGROW>
        end
    end
end
ms_N = size(ms_tasks,1);

for ms_k = 1:ms_N
    ms_param = ms_tasks{ms_k,1};
    ms_side  = ms_tasks{ms_k,2};
    ms_scen  = ms_tasks{ms_k,3};
    ms_drv   = ms_tasks{ms_k,4};
    ms_expdir = fullfile(ms_root, ms_param, ms_side, ms_scen);
    if ~exist(ms_expdir, 'dir'); continue; end
    ms_t = tic;
    fprintf('\n--- [%d/%d] %s/%s/%s (%s) ---\n', ms_k, ms_N, ms_param, ms_side, ms_scen, ms_drv);
    ms_cmd = sprintf('"%s" -batch "cd(''%s''); %s"', ms_matlab, ms_expdir, ms_drv);
    ms_status = system(ms_cmd);
    fprintf('   exit=%d, elapsed: %.1f s\n', ms_status, toc(ms_t));
end

% Aggregate per (param, side) — 8 aggregations
fprintf('\n--- Aggregating results per (param, side) ---\n');
for ip = 1:numel(ms_params)
    for is = 1:numel(ms_sides)
        ms_dir = fullfile(ms_root, ms_params{ip}, ms_sides{is});
        if ~exist(ms_dir,'dir'); continue; end
        cd(ms_dir);
        try
            aggregate_calibration;
        catch ME
            fprintf('   WARN aggregating %s/%s: %s\n', ms_params{ip}, ms_sides{is}, ME.message);
        end
    end
end
cd(ms_root);

fprintf('\n===== DONE in %.1f s (%.1f min) =====\n', toc(ms_overall_tic), toc(ms_overall_tic)/60);
fprintf('Next: run generate_welfare_figure.m and generate_parameter_tables.m\n');
