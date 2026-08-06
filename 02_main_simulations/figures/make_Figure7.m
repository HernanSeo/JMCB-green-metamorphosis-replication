% make_Figure7.m
% Paper Figure 7: Transition using different fiscal instruments.
% 16 panels, 4x4 layout, 40-year horizon, three scenarios at moderate policy levels.
% Colors match the paper caption:
%   Carbon tax 5 -> 22.5     (taxb_mod.mat)  - blue solid       (continuous)
%   Subsidies  0 -> 100%     (subg.mat)      - black dashed     (discontinuous)
%   Public inv 0 -> 3% GDP   (grinv.mat)     - red dash-dot     (dashed)
% Style matches Figures 2-6 exactly: bold titles, LineWidth 2.2, 10x12 inches,
% same 16-variable set as Figure 2.

clear all;

% Make experiments/ findable regardless of the current working directory.
this_dir = fileparts(mfilename('fullpath'));         % .../figures
exp_dir  = fullfile(this_dir, '..', 'experiments');  % .../experiments
addpath(exp_dir);

load taxb_mod.mat   % Carbon tax 5 -> 22.5
load subg.mat       % Subsidies 0 -> 100%
load grinv.mat      % Public green investment 0 -> 3% of GDP

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;        % show first 40 years

width = 10; height = 12;
outputFolder = fullfile(this_dir, 'plots');
if ~exist(outputFolder, 'dir'); mkdir(outputFolder); end

figure;
tax_vars = {'eg_taxbmod','eb_taxbmod','e_taxbmod','pb_taxbmod','pg_taxbmod','pai_taxbmod','yh_taxbmod','n_taxbmod','Ae_taxbmod','sg_taxbmod','k_taxbmod','c_taxbmod','rer_taxbmod','nx_taxbmod','spread_taxbmod','dy_taxbmod'};
sub_vars = {'eg_subg','eb_subg','e_subg','pb_subg','pg_subg','pai_subg','yh_subg','n_subg','Ae_subg','sg_subg','k_subg','c_subg','rer_subg','nx_subg','spread_subg','dy_subg'};
inv_vars = {'eg_gin','eb_gin','e_gin','pb_gin','pg_gin','pai_gin','yh_gin','n_gin','Ae_gin','sg_gin','k_gin','c_gin','rer_gin','nx_gin','spread_gin','dy_gin'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread','Debt-to-GDP'};

for i = 1:16
    subplot(4,4,i);
    tax_data = eval([tax_vars{i}, '(ini:T-fin)']);
    sub_data = eval([sub_vars{i}, '(ini:T-fin)']);
    inv_data = eval([inv_vars{i}, '(ini:T-fin)']);
    plot((tax_data./tax_data(1)-1)*100, 'b-',  'LineWidth', 2.2); hold on;
    plot((sub_data./tax_data(1)-1)*100, 'k--', 'LineWidth', 2.2);
    plot((inv_data./tax_data(1)-1)*100, 'r-.', 'LineWidth', 2.2); hold off;
    grid on; axis tight;
    title(titles{i}, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    ylabel('% dev. ss', 'FontSize', 11);
    set(gca, 'FontSize', 11, 'LineWidth', 1);
end

% Lift subplots slightly to free room for the legend below them.
set(findall(gcf, 'Type', 'axes'), 'Units', 'normalized');
axs = findall(gcf, 'Type', 'axes');
for iax = 1:numel(axs)
    p = get(axs(iax), 'Position');
    p(2) = p(2) + 0.025;
    set(axs(iax), 'Position', p);
end

hL = legend({'Carbon tax','Green subsidies','Public investment'}, ...
            'FontSize', 12, 'Orientation', 'horizontal');
set(hL, 'Position', [0.20 0.005 0.6 0.03], 'Units', 'normalized');
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

outputFileName = fullfile(outputFolder, 'Figure7.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
