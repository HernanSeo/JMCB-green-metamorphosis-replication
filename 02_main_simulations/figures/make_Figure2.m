% make_Figure2.m
% Paper Figure 2: Transitional dynamics: Increases in brown energy taxes.
% 16 panels, 4x4 layout, 40-year horizon, single blue baseline line.
% Matches the version in paper_April2026.pdf.

clear all;
load taxb.mat

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;     % show first 40 years

width = 10; height = 12;
outputFolder = 'plots';
if ~exist(outputFolder, 'dir'); mkdir(outputFolder); end

figure;
taxb_vars = {'eg_taxb','eb_taxb','e_taxb','pb_taxb','pg_taxb','pai_taxb','yh_taxb','n_taxb','Ae_taxb','sg_taxb','k_taxb','c_taxb','rer_taxb','nx_taxb','spread_taxb','dy_taxb'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread','Debt-to-GDP'};

for i = 1:16
    subplot(4,4,i);
    taxb_data = eval([taxb_vars{i}, '(ini:T-fin)']);
    plot((taxb_data./taxb_data(1) - 1) * 100, 'b-', 'LineWidth', 2.2);
    grid on; axis tight;
    title(titles{i}, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    ylabel('% dev. ss', 'FontSize', 11);
    set(gca, 'FontSize', 11, 'LineWidth', 1);
end

set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');
outputFileName = fullfile(outputFolder, 'Figure2.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
