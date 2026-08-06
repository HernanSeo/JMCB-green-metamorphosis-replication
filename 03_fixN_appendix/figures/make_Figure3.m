% make_Figure3.m
% Paper Figure 3: Transitional dynamics - baseline model (blue solid)
% vs. specification with a fixed number of researchers (red dashed).
% 16 panels, 4x4 layout, 40 years.

clear all;
load taxb.mat        % baseline (endogenous n)
load fixN.mat        % fixed-n variant

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;

width = 10; height = 12;
outputFolder = 'plots';
if ~exist(outputFolder, 'dir'); mkdir(outputFolder); end

figure;
base_vars = {'eg_taxb','eb_taxb','e_taxb','pb_taxb','pg_taxb','pai_taxb','yh_taxb','n_taxb','Ae_taxb','sg_taxb','k_taxb','c_taxb','rer_taxb','nx_taxb','spread_taxb','dy_taxb'};
fixn_vars = {'eg_FixN','eb_FixN','e_FixN','pb_FixN','pg_FixN','pai_FixN','yh_FixN','n_FixN','Ae_FixN','sg_FixN','k_FixN','c_FixN','rer_FixN','nx_FixN','spread_FixN','dy_FixN'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread','Debt-to-GDP'};

for i = 1:16
    subplot(4,4,i);
    base_data = eval([base_vars{i}, '(ini:T-fin)']);
    fixn_data = eval([fixn_vars{i}, '(ini:T-fin)']);
    plot((base_data./base_data(1)-1)*100, 'b-',  'LineWidth', 2.2); hold on;
    plot((fixn_data./fixn_data(1)-1)*100, 'r--', 'LineWidth', 2.2); hold off;
    grid on; axis tight;
    title(titles{i}, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    ylabel('% dev. ss', 'FontSize', 11);
    set(gca, 'FontSize', 11, 'LineWidth', 1);
end

hL = legend({'Baseline','Fixed n'}, 'FontSize', 12, 'Orientation', 'horizontal');
set(hL, 'Position', [0.35 0.01 0.3 0.03], 'Units', 'normalized');
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

outputFileName = fullfile(outputFolder, 'Figure3.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
