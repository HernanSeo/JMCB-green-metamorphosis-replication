% generate_transition_figures.m
% Produces Figures A1 (brown energy), A2 (consumption), A3 (carbon tax paths)
% for the six constrained Ramsey benchmarks. Re-runs each transition at its
% reported optimum and extracts endogenous paths from Dynare.
% Output: ../outputs/figures/FigureA9_brown_energy.pdf, FigureA10_consumption.pdf, FigureA11_carbon_tax.pdf

ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end
ms_out_dir = fullfile(ms_root, '..', 'outputs', 'figures');
if ~exist(ms_out_dir, 'dir'); mkdir(ms_out_dir); end

ms_scenarios = { ...
    'Exp1_Tax',            'Tax Only',         'run_transition_tax_only', {'TAXB_TERM','PHITAXB_OPT'}; ...
    'Exp2_Subsidy',        'Subsidy Only',     'run_transition_subsidy',  {'SUBG_TERM','PHISUBG_OPT'}; ...
    'Exp3_Investment',     'Investment Only',  'run_transition_ginv',     {'IVEP_TERM','PHIIVEP_OPT'}; ...
    'Exp4_Tax_Subsidy',    'Tax + Subsidy',    'run_transition_mix',      {'TAXB_TERM','PHITAXB_OPT','SUBG_TERM','PHISUBG_OPT'}; ...
    'Exp5_Tax_Investment', 'Tax + Investment', 'run_transition_mix',      {'TAXB_TERM','PHITAXB_OPT','IVEP_TERM','PHIIVEP_OPT'}; ...
    'Exp6_All_Three',      'All Three',        'run_transition_mix',      {'TAXB_TERM','PHITAXB_OPT','SUBG_TERM','PHISUBG_OPT','IVEP_TERM','PHIIVEP_OPT'}; ...
};

ms_N = size(ms_scenarios,1);
% Colors and line styles matching the paper's published appendix figures.
% Two scenario pairs have numerically identical paths (Tax Only = Tax + Subsidy,
% and Tax + Investment = All Three), so the overlay styles are chosen to keep both
% members of each pair visible: a dotted/marked line is drawn on top of a thicker
% solid line of the same trajectory.
ms_colors = [ ...
    0.00 0.00 1.00;   % Tax Only:         blue, solid
    0.00 0.00 0.00;   % Subsidy Only:     black, dashed
    1.00 0.00 0.00;   % Investment Only:  red, dash-dot
    1.00 0.00 1.00;   % Tax + Subsidy:    magenta, dotted (over blue)
    0.00 0.80 0.00;   % Tax + Investment: green, thick solid
    0.00 1.00 1.00];  % All Three:        cyan, dashed with circle markers (over green)
ms_linestyles = {'-','--','-.',':','-','--'};
ms_linewidths = [2.0 2.5 2.5 2.0 3.2 2.0];
ms_markers    = {'none','none','none','none','none','o'};
ms_paths = struct();

fprintf('\n===== Regenerating transition paths for 6 scenarios =====\n');
ms_overall_tic = tic;
for ms_iexp = 1:ms_N
    ms_scen  = ms_scenarios{ms_iexp, 1};
    ms_rfn   = ms_scenarios{ms_iexp, 3};
    ms_flds  = ms_scenarios{ms_iexp, 4};
    fprintf('%s ... ', ms_scen);
    cd(fullfile(ms_root, ms_scen));
    ms_opt = load('optimal_results.mat');
    ms_theta = cellfun(@(f) ms_opt.(f), ms_flds);
    ms_out = feval(ms_rfn, ms_theta);
    if ~ms_out.success
        warning('run failed for %s', ms_scen); continue;
    end
    M_ = evalin('base','M_'); oo_ = evalin('base','oo_');
    idx_eb = strmatch('eb',   M_.endo_names, 'exact');
    idx_c  = strmatch('c',    M_.endo_names, 'exact');
    idx_tx = strmatch('taxb', M_.endo_names, 'exact');
    sim = oo_.endo_simul;
    % Keep first 40 periods of the transition for display
    ms_H = min(40, size(sim,2)-1);
    ms_paths(ms_iexp).scen = ms_scenarios{ms_iexp, 2};
    ms_paths(ms_iexp).eb   = sim(idx_eb, 1:ms_H+1);
    ms_paths(ms_iexp).c    = sim(idx_c,  1:ms_H+1);
    ms_paths(ms_iexp).tx   = sim(idx_tx, 1:ms_H+1);
    fprintf('done\n');
end
cd(ms_root);

ms_t = 0:ms_H;

% ----- Figure A.9: brown energy (% of initial, all six scenarios) -----
fig1 = figure('Units','centimeters','Position',[1 1 20 12]);
set(fig1, 'PaperUnits','centimeters', 'PaperSize',[20 12], 'PaperPosition',[0 0 20 12]);
hold on
for ms_iexp = 1:ms_N
    if isempty(fieldnames(ms_paths(ms_iexp))) || ~isfield(ms_paths(ms_iexp), 'eb'); continue; end
    eb_pct = 100 * ms_paths(ms_iexp).eb / ms_paths(ms_iexp).eb(1);
    plot(ms_t, eb_pct, ms_linestyles{ms_iexp}, 'LineWidth', ms_linewidths(ms_iexp), ...
        'Color', ms_colors(ms_iexp,:), 'Marker', ms_markers{ms_iexp}, ...
        'MarkerIndices', 1:5:numel(ms_t), 'DisplayName', ms_paths(ms_iexp).scen);
end
grid on
title('Brown Energy Transition', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Years', 'FontSize', 13);
ylabel('Brown Energy (% of initial)', 'FontSize', 13);
legend('Location','northeast','Box','off','FontSize', 12);
set(gca, 'FontSize', 12, 'LineWidth', 1);
xlim([0 ms_H]); ylim([0 110]);
saveas(fig1, fullfile(ms_out_dir, 'FigureA9_brown_energy.pdf'));
fprintf('Wrote %s\n', fullfile(ms_out_dir, 'FigureA9_brown_energy.pdf'));

% ----- Figure A.10: consumption (% deviation from initial SS) -----
fig2 = figure('Units','centimeters','Position',[1 1 20 12]);
set(fig2, 'PaperUnits','centimeters', 'PaperSize',[20 12], 'PaperPosition',[0 0 20 12]);
hold on
for ms_iexp = 1:ms_N
    if isempty(fieldnames(ms_paths(ms_iexp))) || ~isfield(ms_paths(ms_iexp), 'c'); continue; end
    cdev = 100 * (ms_paths(ms_iexp).c / ms_paths(ms_iexp).c(1) - 1);
    plot(ms_t, cdev, ms_linestyles{ms_iexp}, 'LineWidth', ms_linewidths(ms_iexp), ...
        'Color', ms_colors(ms_iexp,:), 'Marker', ms_markers{ms_iexp}, ...
        'MarkerIndices', 1:5:numel(ms_t), 'DisplayName', ms_paths(ms_iexp).scen);
end
grid on
title('Consumption Dynamics', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Years', 'FontSize', 13);
ylabel('% deviation from initial steady state', 'FontSize', 13);
legend('Location','southwest','Box','off','FontSize', 12);
set(gca, 'FontSize', 12, 'LineWidth', 1);
xlim([0 ms_H]);
saveas(fig2, fullfile(ms_out_dir, 'FigureA10_consumption.pdf'));
fprintf('Wrote %s\n', fullfile(ms_out_dir, 'FigureA10_consumption.pdf'));

% ----- Figure A.11: optimal carbon tax paths (scenarios that feature a carbon tax) -----
fig3 = figure('Units','centimeters','Position',[1 1 20 12]);
set(fig3, 'PaperUnits','centimeters', 'PaperSize',[20 12], 'PaperPosition',[0 0 20 12]);
hold on
ms_tax_idx = [1 4 5 6];   % Tax Only, Tax+Subsidy, Tax+Investment, All Three
for k = 1:numel(ms_tax_idx)
    ms_iexp = ms_tax_idx(k);
    if isempty(fieldnames(ms_paths(ms_iexp))) || ~isfield(ms_paths(ms_iexp), 'tx'); continue; end
    plot(ms_t, ms_paths(ms_iexp).tx, ms_linestyles{ms_iexp}, 'LineWidth', ms_linewidths(ms_iexp), ...
        'Color', ms_colors(ms_iexp,:), 'Marker', ms_markers{ms_iexp}, ...
        'MarkerIndices', 1:5:numel(ms_t), 'DisplayName', ms_paths(ms_iexp).scen);
end
grid on
title('Optimal Carbon Tax Paths', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Years', 'FontSize', 13);
ylabel('Carbon Tax Level', 'FontSize', 13);
legend('Location','southeast','Box','off','FontSize', 12);
set(gca, 'FontSize', 12, 'LineWidth', 1);
xlim([0 ms_H]); ylim([0 0.65]);
saveas(fig3, fullfile(ms_out_dir, 'FigureA11_carbon_tax.pdf'));
fprintf('Wrote %s\n', fullfile(ms_out_dir, 'FigureA11_carbon_tax.pdf'));

save(fullfile(ms_root, 'transition_paths.mat'), 'ms_paths');
fprintf('\n===== Figures generated in %.1f s =====\n', toc(ms_overall_tic));
