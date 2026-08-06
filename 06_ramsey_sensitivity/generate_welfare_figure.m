% generate_welfare_figure.m
% Produces Figure fig:ramsey_sensitivity: welfare of the 6 policy scenarios
% under low / baseline / high calibration for each of 4 structural parameters.
% Four-panel Cleveland-style dot plot, one panel per parameter.
% Output: ../outputs/figures/Figure9_Welfare_Ramsey_sensitivity.{pdf,png}
%
% Styling matches the version reported in the paper.

ms_root = fileparts(mfilename('fullpath'));
if isempty(ms_root); ms_root = pwd; end
ms_out_dir = fullfile(ms_root, '..', 'outputs', 'figures');
if ~exist(ms_out_dir, 'dir'); mkdir(ms_out_dir); end

% -------- parameters --------
params_info = struct();
params_info(1).name = 'EPSILONN';
params_info(1).label = '\epsilon: Capital-Energy Substitution';
params_info(2).name = 'OMEGAG';
params_info(2).label = '\Omega: Green Energy Productivity';
params_info(3).name = 'XII';
params_info(3).label = '\xi: Green-Brown Energy Substitution';
params_info(4).name = 'THETAPUB';
params_info(4).label = '\gamma: Public Capital Share in Green Energy';
N_params = 4;

exp_fields = {'Exp1_Tax','Exp2_Subsidy','Exp3_Investment','Exp4_Tax_Subsidy','Exp5_Tax_Investment','Exp6_All_Three'};
policy_names_full = {'Tax Only','Subsidy Only','Investment Only','Tax + Subsidy','Tax + Investment','All Three'};

% Policy order: worst to best (matches published figure)
policy_order_worst_to_best = [3, 2, 1, 4, 6, 5];  % Inv, Subs, Tax, T+S, All, T+I
policy_names_ordered = policy_names_full(policy_order_worst_to_best);

% Calibration colors (matches published figure)
color_low  = [250, 128, 114]/255;      % Light salmon
color_base = [ 70, 130, 180]/255;      % Steel blue
color_high = [144, 238, 144]/255;      % Light green

% Font settings
fontsize_title  = 13;
fontsize_axis   = 12;
fontsize_legend = 11;
fontsize_label  = 12;

% -------- load data --------
ms_base = load(fullfile(ms_root, '..', '05_ramsey_baseline', 'all_results.mat')); ms_base = ms_base.results;
all_data = struct();
for p = 1:N_params
    pname = params_info(p).name;
    low  = load(fullfile(ms_root, pname, 'low',  'all_results.mat'));
    high = load(fullfile(ms_root, pname, 'high', 'all_results.mat'));
    all_data.(pname).low  = low.results;
    all_data.(pname).base = ms_base;
    all_data.(pname).high = high.results;
end

% -------- collect welfare: [parameter, calibration, policy] --------
welfare_data = zeros(N_params, 3, 6);
for p = 1:N_params
    pname = params_info(p).name;
    for pol = 1:6
        welfare_data(p, 1, pol) = all_data.(pname).low.(exp_fields{pol}).welfare;
        welfare_data(p, 2, pol) = all_data.(pname).base.(exp_fields{pol}).welfare;
        welfare_data(p, 3, pol) = all_data.(pname).high.(exp_fields{pol}).welfare;
    end
end

% Shared y-axis limits across panels
global_min = min(welfare_data(:));
global_max = max(welfare_data(:));
y_margin = (global_max - global_min) * 0.1;
ylim_global = [global_min - y_margin, global_max + y_margin];

% -------- draw --------
fig = figure('Position', [100, 100, 1200, 900]);
set(fig, 'PaperUnits', 'inches');
set(fig, 'PaperSize', [10, 8]);
set(fig, 'PaperPosition', [0, 0, 10, 8]);

panel_letters = {'(a)','(b)','(c)','(d)'};
for p = 1:N_params
    subplot(2, 2, p);
    welf_low  = squeeze(welfare_data(p, 1, policy_order_worst_to_best));
    welf_base = squeeze(welfare_data(p, 2, policy_order_worst_to_best));
    welf_high = squeeze(welfare_data(p, 3, policy_order_worst_to_best));
    x_pos = 1:6;

    for i = 1:6
        % Vertical gray connector from min to max
        plot([x_pos(i), x_pos(i)], ...
             [min([welf_low(i), welf_high(i)]), max([welf_low(i), welf_high(i)])], ...
             '-', 'Color', [0.7 0.7 0.7], 'LineWidth', 1);
        hold on;
        % Dots: baseline is larger
        plot(x_pos(i), welf_low(i),  'o', 'MarkerSize', 7, ...
            'MarkerFaceColor', color_low,  'MarkerEdgeColor', 'k', 'LineWidth', 0.5);
        plot(x_pos(i), welf_base(i), 'o', 'MarkerSize', 9, ...
            'MarkerFaceColor', color_base, 'MarkerEdgeColor', 'k', 'LineWidth', 1);
        plot(x_pos(i), welf_high(i), 'o', 'MarkerSize', 7, ...
            'MarkerFaceColor', color_high, 'MarkerEdgeColor', 'k', 'LineWidth', 0.5);
    end

    set(gca, 'XTick', x_pos, 'XTickLabel', policy_names_ordered, 'FontSize', fontsize_axis - 1);
    xtickangle(35);
    ylim(ylim_global);
    ylabel('Welfare (\lambda)', 'FontSize', fontsize_label);
    title(sprintf('%s %s', panel_letters{p}, params_info(p).label), ...
          'FontSize', fontsize_title, 'FontWeight', 'normal', 'Interpreter', 'tex');
    grid on;
    set(gca, 'GridLineStyle', ':', 'GridColor', [0.7 0.7 0.7], 'GridAlpha', 0.5);
    box off;

    if p == 1
        legend({'', 'Low', 'Baseline', 'High'}, ...
               'Location', 'southeast', 'FontSize', fontsize_legend - 1, 'Box', 'off');
    end
end

% Super-title is provided by the paper's LaTeX caption, so do not draw one here.

% -------- save --------
print(fig, fullfile(ms_out_dir, 'Figure9_Welfare_Ramsey_sensitivity.pdf'), '-dpdf', '-r600');
print(fig, fullfile(ms_out_dir, 'Figure9_Welfare_Ramsey_sensitivity.png'), '-dpng', '-r300');
fprintf('Wrote:\n  %s\n  %s\n', ...
    fullfile(ms_out_dir, 'Figure9_Welfare_Ramsey_sensitivity.pdf'), ...
    fullfile(ms_out_dir, 'Figure9_Welfare_Ramsey_sensitivity.png'));
