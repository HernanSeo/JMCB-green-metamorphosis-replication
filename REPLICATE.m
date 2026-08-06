% REPLICATE.m — Master driver for the full replication package
% Airaudo, Pappa & Seoane (JMCB 2026) — "The green metamorphosis of a small open economy"
%
% Produces exactly the 16 figures that appear in the May 2026 paper:
%   Main text:  Figure 1, 2, 3, 4, 5, 6, 7, 8
%   Appendix:   Figure A.1, A.2, A.3, A.4, A.5, A.6, A.7, A.8
%
% Folder order follows the order in which results appear in the paper:
%   01_empirical_validation/   Figure 1  (SVAR on Chilean data + model overlay)
%   02_main_simulations/       Figures 2, 4, 7 + appendix A.1, A.2, A.3, A.4, A.5
%   03_fixN_appendix/          Figure 3  (baseline vs fixed-n)
%   04_robustness_priors/      Figures 5, 6  (prior-predictive bands)
%   05_ramsey_baseline/        Table 4, Figures A.6, A.7, A.8
%   06_ramsey_sensitivity/     Figure 8, appendix parameter tables
%
% NOT regenerated here:
%   - Tables 1, 2, 3  (typeset directly in the manuscript; the joint calibration
%     behind Table 3 is reproduced by 00_calibration/main_calibration.m)

clear; clc;
ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end

fprintf('\n================================================================\n');
fprintf('   REPLICATION PACKAGE — Airaudo, Pappa & Seoane (JMCB 2026)     \n');
fprintf('================================================================\n');
ms_overall_tic = tic;

ms_out_fig = fullfile(ms_root, 'outputs', 'figures');
if ~exist(ms_out_fig, 'dir'); mkdir(ms_out_fig); end
ms_log_dir = fullfile(ms_root, 'outputs', 'logs');
if ~exist(ms_log_dir, 'dir'); mkdir(ms_log_dir); end
% start with a clean error log; every caught error below is appended to it
ms_errlog = fullfile(ms_root, 'outputs', 'logs', 'replicate_errors.log');
if exist(ms_errlog, 'file'); delete(ms_errlog); end

% Persist core variables to a sentinel file inside the package (folder-local, so
% concurrent runs of different package copies cannot collide). Almost every
% subordinate script does `clear all`; each step reloads from the sentinel.
ms_sentinel_main = fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat');
save(ms_sentinel_main, 'ms_root', 'ms_out_fig', 'ms_overall_tic');

%% [1/6] Figure 1 — empirical oil-shock IRF (regenerates via SVAR_Chile + Dynare model_energy)
fprintf('\n[1/6] Figure 1 — empirical oil-shock IRF\n');
% main.m uses `clear all`, so we persist every variable we need across the call.
ms_emp_dir = fullfile(ms_root, '01_empirical_validation', 'experiments');
ms_emp_png = fullfile(ms_root, '01_empirical_validation', 'Figure1_IRF_data_model.png');
save(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_step_state.mat'), 'ms_root','ms_out_fig','ms_emp_dir','ms_emp_png');
try
    cd(ms_emp_dir); addpath(ms_emp_dir);
    evalc('run(''main.m'')');
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_step_state.mat'));
    fprintf('  Figure 1 regenerated from SVAR_Chile + model_energy.\n');
catch ME
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_step_state.mat'));
    fprintf('  Regeneration failed (%s). Using the shipped reference PNG instead.\n', ME.message);
    ms_log_error(sprintf('Figure 1 regeneration failed (fallback PNG used): %s', ME.message));
end
if exist(ms_emp_png, 'file')
    copyfile(ms_emp_png, fullfile(ms_out_fig, 'Figure1_IRF_data_model.png'));
else
    fprintf('  WARNING: Figure1_IRF_data_model.png not available.\n');
end
cd(ms_root);

%% [2/6] Main simulations — Figures 2, 4, 7 and appendix A.1-A.5
fprintf('\n[2/6] Main simulations (Figures 2, 4, 7 and A.1-A.5)\n');
ms_figdir = fullfile(ms_root, '02_main_simulations', 'figures');
ms_expdir = fullfile(ms_root, '02_main_simulations', 'experiments');

addpath(ms_expdir); cd(ms_expdir);
% Scripts that feed figures appearing in the May 2026 paper.
ms_scripts = {'make_Figure2','make_Figure4','make_Figure7', ...
              'plots_sens_onegraph', ...                         % -> new Figure A.3
              'plots_baseline_transition_200', ...               % -> new Figure A.1
              'plots_transitions_eg_tech', ...                   % -> new Figure A.5
              'make_figure_iota120', ...                         % -> new Figure A.2
              'make_figure4_modified'};                          % -> new Figure A.4
ms_idx = 1;
while ms_idx <= numel(ms_scripts)
    save(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_jmcb2026_state.mat'), ...
         'ms_idx','ms_scripts','ms_root','ms_figdir','ms_expdir','ms_out_fig');
    ms_scen = ms_scripts{ms_idx};
    try
        run(fullfile(ms_figdir, [ms_scen '.m']));
    catch ME
        fprintf('  ERROR in main-simulations %s: %s\n', ms_scen, ME.message);
        ms_log_error(sprintf('main-simulations %s: %s', ms_scen, ME.message));
    end
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_jmcb2026_state.mat'));
    ms_idx = ms_idx + 1;
end
if exist(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_jmcb2026_state.mat'), 'file'); delete(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_jmcb2026_state.mat')); end
cd(ms_root);
% Rename script outputs to match the new (May 2026) paper numbering.
% Format: {script_output_name, paper_figure_name}
for pair = {{'Figure2','Figure2'}, ...
            {'Figure4','Figure4'}, ...
            {'Figure7','Figure7'}, ...
            {'figureA1','FigureA1'},          ...   % plots_baseline_transition_200 -> A.1
            {'figure_iota120','FigureA2'},    ...   % make_figure_iota120          -> A.2
            {'figure_sens_appendix','FigureA3'}, ... % plots_sens_onegraph         -> A.3
            {'figure4_modified','FigureA4'},  ...   % make_figure4_modified        -> A.4
            {'figureA5','FigureA5'}}                % plots_transitions_eg_tech    -> A.5
    src = fullfile(ms_figdir, 'plots', [pair{1}{1} '.pdf']);
    dst = fullfile(ms_out_fig, [pair{1}{2} '.pdf']);
    if exist(src, 'file'); copyfile(src, dst); end
end

%% [3/6] Figure 3 — baseline vs fixed-n (fixN appendix)
load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
fprintf('\n[3/6] Figure 3 (baseline vs fixed-n)\n');
try
    cd(fullfile(ms_root, '03_fixN_appendix', 'experiments'));
    addpath(pwd);
    run(fullfile(ms_root, '03_fixN_appendix', 'figures', 'make_Figure3.m'));
    close all;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));          % restores ms_root, ms_out_fig
    ms_src = fullfile(ms_root, '03_fixN_appendix', 'figures', 'plots', 'Figure3.pdf');
    if exist(ms_src,'file'); copyfile(ms_src, fullfile(ms_out_fig, 'Figure3.pdf')); end
catch ME
    fprintf('  ERROR in Figure 3: %s\n', ME.message);
    ms_log_error(sprintf('Figure 3: %s', ME.message));
end

%% [4/6] Figures 5 and 6 — prior-predictive bands
load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
fprintf('\n[4/6] Figures 5 and 6 (sensitivity bands)\n');
try
    cd(fullfile(ms_root, '04_robustness_priors', 'experiments'));
    if exist('results_density_3kappas.mat','file')
        run(fullfile(ms_root, '04_robustness_priors', 'figures', 'make_Figure5.m')); close all;
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
        ms_src = fullfile(ms_root, '04_robustness_priors', 'figures', 'plots', 'Figure5.pdf');
        if exist(ms_src,'file'); copyfile(ms_src, fullfile(ms_out_fig, 'Figure5.pdf')); end
    else
        fprintf('  SKIP Figure 5: results_density_3kappas.mat not found\n');
    end
    cd(fullfile(ms_root, '04_robustness_priors', 'experiments'));
    if exist('results_density_xii_phiin_phitaxb.mat','file')
        run(fullfile(ms_root, '04_robustness_priors', 'figures', 'make_Figure6.m')); close all;
        load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
        ms_src = fullfile(ms_root, '04_robustness_priors', 'figures', 'plots', 'Figure6.pdf');
        if exist(ms_src,'file'); copyfile(ms_src, fullfile(ms_out_fig, 'Figure6.pdf')); end
    else
        fprintf('  SKIP Figure 6: results_density_xii_phiin_phitaxb.mat not found\n');
    end
catch ME
    fprintf('  ERROR in Figures 5/6: %s\n', ME.message);
    ms_log_error(sprintf('Figures 5/6: %s', ME.message));
end

%% [5/6] Ramsey baseline — Table 4, Figures A.6, A.7, A.8
load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
fprintf('\n[5/6] Ramsey baseline (Table 4, Figures A.6, A.7, A.8)\n');
try
    cd(fullfile(ms_root, '05_ramsey_baseline'));
    generate_Table1;                  % Table 4 of the paper
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
    cd(fullfile(ms_root, '05_ramsey_baseline'));
    generate_transition_figures;      % writes FigureA9/A10/A11 in old naming
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
    % Rename the three Ramsey-transition outputs to the new (May 2026) figure numbers.
    ramsey_rename = {{'FigureA9_brown_energy.pdf','FigureA6_brown_energy.pdf'}, ...
                     {'FigureA10_consumption.pdf','FigureA7_consumption.pdf'}, ...
                     {'FigureA11_carbon_tax.pdf', 'FigureA8_carbon_tax.pdf'}};
    for k = 1:numel(ramsey_rename)
        old_file = fullfile(ms_out_fig, ramsey_rename{k}{1});
        new_file = fullfile(ms_out_fig, ramsey_rename{k}{2});
        if exist(old_file,'file')
            if exist(new_file,'file'); delete(new_file); end
            movefile(old_file, new_file);
        end
    end
catch ME
    fprintf('  ERROR in Ramsey baseline: %s\n', ME.message);
    ms_log_error(sprintf('Ramsey baseline: %s', ME.message));
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
end

%% [6/6] Ramsey sensitivity — Figure 8, appendix parameter tables
fprintf('\n[6/6] Ramsey sensitivity (Figure 8, parameter tables)\n');
try
    cd(fullfile(ms_root, '06_ramsey_sensitivity'));
    generate_welfare_figure;          % writes Figure9_Welfare_Ramsey_sensitivity in old naming
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
    % Rename Figure 9 -> Figure 8 to match the new (May 2026) paper numbering.
    welfare_rename = {{'Figure9_Welfare_Ramsey_sensitivity.pdf','Figure8_Welfare_Ramsey_sensitivity.pdf'}, ...
                      {'Figure9_Welfare_Ramsey_sensitivity.png','Figure8_Welfare_Ramsey_sensitivity.png'}};
    for k = 1:numel(welfare_rename)
        old_file = fullfile(ms_out_fig, welfare_rename{k}{1});
        new_file = fullfile(ms_out_fig, welfare_rename{k}{2});
        if exist(old_file,'file')
            if exist(new_file,'file'); delete(new_file); end
            movefile(old_file, new_file);
        end
    end
    cd(fullfile(ms_root, '06_ramsey_sensitivity'));
    generate_parameter_tables;
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
catch ME
    fprintf('  ERROR in Ramsey sensitivity: %s\n', ME.message);
    ms_log_error(sprintf('Ramsey sensitivity: %s', ME.message));
    load(fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs', 'replicate_core_state.mat'));
end

%% Summary
cd(ms_root);
fprintf('\n--- Summary ---\n');
d = dir(fullfile(ms_out_fig, '*.pdf'));
d2 = dir(fullfile(ms_out_fig, '*.png'));
fprintf('Figures in outputs/figures/ (%d total):\n', length(d) + length(d2));
for k=1:length(d2); fprintf('  %s\n', d2(k).name); end
for k=1:length(d);  fprintf('  %s\n', d(k).name);  end
ms_out_tab = fullfile(ms_root, 'outputs', 'tables');
if exist(ms_out_tab,'dir')
    d = dir(fullfile(ms_out_tab, '*.tex'));
    fprintf('Tables in outputs/tables/ (%d total):\n', length(d));
    for k=1:length(d); fprintf('  %s\n', d(k).name); end
end

fprintf('\n================================================================\n');
if exist('ms_overall_tic','var')
    fprintf('   DONE in %.1f minutes                                          \n', toc(ms_overall_tic)/60);
else
    fprintf('   DONE                                                         \n');
end
ms_errlog = fullfile(ms_root, 'outputs', 'logs', 'replicate_errors.log');
if exist(ms_errlog, 'file')
    fprintf('   *** ERRORS OCCURRED (see outputs/logs/replicate_errors.log) ***\n');
    type(ms_errlog);
else
    fprintf('   ALL STEPS COMPLETED WITHOUT ERRORS.\n');
end
fprintf('================================================================\n');
% remove sentinel state files
for ms_sf = {'replicate_core_state.mat','replicate_step_state.mat','replicate_jmcb2026_state.mat'}
    ms_sp = fullfile(ms_root, 'outputs', 'logs', ms_sf{1});
    if exist(ms_sp, 'file'); delete(ms_sp); end
end

function ms_log_error(msg)
% Append a caught error to outputs/logs/replicate_errors.log (survives the
% workspace clearing performed by subordinate scripts).
p = fullfile(fileparts(mfilename('fullpath')), 'outputs', 'logs');
if ~exist(p, 'dir'); mkdir(p); end
f = fopen(fullfile(p, 'replicate_errors.log'), 'a');
fprintf(f, '%s\n', msg);
fclose(f);
end
