% aggregate_calibration.m
% Helper: collects the 6 Exp*/optimal_results.mat files in the current folder
% into a single all_results.mat keyed by scenario name.
% Expected to be run from inside one calibration folder, e.g. EPSILONN/low/.

ms_scens = {'Exp1_Tax','Exp2_Subsidy','Exp3_Investment','Exp4_Tax_Subsidy','Exp5_Tax_Investment','Exp6_All_Three'};
results = struct();
for isc = 1:numel(ms_scens)
    ms_f = fullfile(ms_scens{isc}, 'optimal_results.mat');
    if exist(ms_f, 'file')
        ms_r = load(ms_f);
        ms_r.scenario = ms_scens{isc};
        results.(ms_scens{isc}) = ms_r;
    else
        fprintf('WARN: missing %s\n', ms_f);
    end
end
save('all_results.mat', 'results');
fprintf('Aggregated %d scenarios into %s\n', numel(fieldnames(results)), fullfile(pwd, 'all_results.mat'));
