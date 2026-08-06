% FULL_RERUN.m — Cold rebuild of the entire replication package.
% Re-solves every experiment (Dynare transitions, Ramsey optimizations, Monte Carlos)
% and then calls REPLICATE to regenerate every figure and table.
%
% Total wall-clock (reference timings):
%   - Main simulations           ~10 min
%   - Fixed-n appendix           ~1 min
%   - Empirical validation       ~2 min
%   - Ramsey baseline (6 opt)    ~1 h
%   - Ramsey sensitivity (48 opt) ~8 h
%   - Monte Carlo prior predictive (2 × ~9 h)   ~18 h   (skipped by default; set ms_do_mc=true)
%   - REPLICATE (figures/tables) ~3 min
% Default total: ~9 h.  With Monte Carlo: ~27 h.
%
% Every child script calls `clear all`, so we persist REPLICATE-level state through a sentinel
% file and reload after each phase.
%
% Usage:
%   cd AiraudoPappaSeoane_JMCB_replication
%   FULL_RERUN            % everything except Monte Carlo
%   % or, with Monte Carlo:
%   ms_do_mc = true; FULL_RERUN

clear; clc;
fprintf('\n================================================================\n');
fprintf('   FULL COLD REBUILD — Airaudo, Pappa & Seoane (JMCB 2026)       \n');
fprintf('================================================================\n');
ms_fr_tic = tic;

ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end
ms_log_dir = fullfile(ms_root, 'outputs', 'logs');
if ~exist(ms_log_dir, 'dir'); mkdir(ms_log_dir); end
ms_sentinel = fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat');
if ~exist('ms_do_mc','var'); ms_do_mc = false; end
save(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'), 'ms_root', 'ms_fr_tic', 'ms_do_mc');

%% ===== STEP 1/6 : Main simulations (18 Dynare perfect-foresight transitions) =====
fprintf('\n[1/6] Main simulations (~10 min)\n');
try
    cd(fullfile(ms_root, '02_main_simulations', 'experiments'));
    run('main.m');                % clears workspace, produces *.mat files
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    fprintf('  OK: main-simulations .mat files refreshed.\n');
catch ME
    fprintf('  ERROR in main simulations: %s\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== STEP 2/6 : Fixed-n appendix =====
fprintf('\n[2/6] Fixed-n appendix (~1 min)\n');
try
    cd(fullfile(ms_root, '03_fixN_appendix', 'experiments'));
    run('main_fixN.m');
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    fprintf('  OK: fixN.mat refreshed.\n');
catch ME
    fprintf('  ERROR in fixed-n: %s\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== STEP 3/6 : Empirical validation (SVAR + Dynare transitory shock) =====
fprintf('\n[3/6] Empirical validation (~2 min)\n');
try
    cd(fullfile(ms_root, '01_empirical_validation', 'experiments'));
    run('main.m');                % produces ../Figure1_IRF_data_model.png
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    fprintf('  OK: Figure 1 empirical overlay refreshed.\n');
catch ME
    fprintf('  ERROR in empirical validation (%s) — Figure 1 will fall back to shipped PNG.\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== STEP 4/6 : Ramsey baseline (6 optimizations) =====
fprintf('\n[4/6] Ramsey baseline — 6 constrained-welfare optimizations (~1 h)\n');
try
    cd(fullfile(ms_root, '05_ramsey_baseline'));
    run('run_all_ramsey_baseline.m');
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    fprintf('  OK: Ramsey baseline all_results.mat + Exp*/optimal_results.mat refreshed.\n');
catch ME
    fprintf('  ERROR in Ramsey baseline: %s\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== STEP 5/6 : Ramsey sensitivity (48 optimizations) =====
fprintf('\n[5/6] Ramsey sensitivity — 4 params x 2 sides x 6 scenarios = 48 optimizations (~8 h)\n');
try
    cd(fullfile(ms_root, '06_ramsey_sensitivity'));
    run('run_all_sensitivity.m');
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    fprintf('  OK: Ramsey sensitivity optimizations refreshed.\n');
catch ME
    fprintf('  ERROR in Ramsey sensitivity: %s\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== STEP 6a/6 : Monte Carlo prior predictives (optional, ~18 h) =====
if ms_do_mc
    fprintf('\n[6a/6] Monte Carlo prior-predictive exercises (2 × ~9 h)\n');
    try
        cd(fullfile(ms_root, '04_robustness_priors', 'experiments'));
        run('main_density.m');              % produces results_density_3kappas.mat
        close all;
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
        fprintf('  OK: results_density_3kappas.mat refreshed.\n');
    catch ME
        fprintf('  ERROR in main_density: %s\n', ME.message);
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    end
    try
        cd(fullfile(ms_root, '04_robustness_priors', 'experiments'));
        run('main_density_change_ss.m');    % produces results_density_xii_phiin_phitaxb.mat
        close all;
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
        fprintf('  OK: results_density_xii_phiin_phitaxb.mat refreshed.\n');
    catch ME
        fprintf('  ERROR in main_density_change_ss: %s\n', ME.message);
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
    end
else
    fprintf('\n[6a/6] Monte Carlo SKIPPED (set ms_do_mc=true before running to include).\n');
    fprintf('      Figures 5 and 6 will use whatever results_density_*.mat is currently present.\n');
end

%% ===== STEP 6b/6 : Regenerate all figures and tables =====
fprintf('\n[6b/6] Regenerating figures and tables (REPLICATE, ~3 min)\n');
cd(ms_root);
try
    REPLICATE;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
catch ME
    fprintf('  ERROR in REPLICATE: %s\n', ME.message);
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'));
end

%% ===== Summary =====
cd(ms_root);
if exist(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat'),'file'); delete(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'full_rerun_state.mat')); end
fprintf('\n================================================================\n');
if exist('ms_fr_tic','var')
    fprintf('   FULL_RERUN complete in %.1f hours\n', toc(ms_fr_tic)/3600);
else
    fprintf('   FULL_RERUN complete\n');
end
fprintf('================================================================\n');
