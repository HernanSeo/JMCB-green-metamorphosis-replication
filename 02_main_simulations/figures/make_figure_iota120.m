% make_figure_iota120.m
% Appendix figure_iota120.pdf: baseline tax transition (KAPPAP=19) vs high price
% rigidity (KAPPAP=120). 17-panel overlay + carbon-tax path panel.
% Matches the content of Plots_JME_corrected/figure_iota120.pdf.

clear all; close all;
load taxb.mat                  % Baseline (KAPPAP = 19)
% Preserve taxb paths under a unique suffix to avoid clobbering when we load iota120
c_base = c_taxb; eg_base = eg_taxb; eb_base = eb_taxb; e_base = e_taxb;
pb_base = pb_taxb; pg_base = pg_taxb; pai_base = pai_taxb; yh_base = yh_taxb;
n_base = n_taxb; Ae_base = Ae_taxb; sg_base = sg_taxb; ive_base = ive_taxb;
k_base = k_taxb; taxb_base = taxb_taxb; rer_base = rer_taxb; nx_base = nx_taxb;
spread_base = spread_taxb; dy_base = dy_taxb; gov_base = gov_taxb;

load taxb_iota120.mat          % High-rigidity variant (KAPPAP = 120)

T = size(oo_.endo_simul, 2);
ini = 1; fin = T - 42;

width = 10; height = 12;
outputFolder = 'plots';
if ~exist(outputFolder, 'dir'); mkdir(outputFolder); end

figure;
% Index 11 is "Capital" in the titles below — use k (capital stock), NOT ive (investment).
base_vars_names = {'eg_base','eb_base','e_base','pb_base','pg_base','pai_base','yh_base','n_base','Ae_base','sg_base','k_base','c_base','rer_base','nx_base','spread_base','dy_base','taxb_base'};
iota_vars_names = {'eg_iota120','eb_iota120','e_iota120','pb_iota120','pg_iota120','pai_iota120','yh_iota120','n_iota120','Ae_iota120','sg_iota120','k_iota120','c_iota120','rer_iota120','nx_iota120','spread_iota120','dy_iota120','taxb_iota120'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread','Debt-to-GDP','Carbon tax'};

nplots = 17;
for i = 1:nplots
    subplot(6,3,i);
    base_data = eval([base_vars_names{i}, '(ini:T-fin)']);
    iota_data = eval([iota_vars_names{i}, '(ini:T-fin)']);
    if i <= 16  % percentage deviations
        plot((base_data./base_data(1)-1)*100, 'b-',  'LineWidth', 2.2); hold on;
        plot((iota_data./iota_data(1)-1)*100, 'r--', 'LineWidth', 2.2); hold off;
        ylabel('% dev. ss', 'FontSize', 11);
    else        % levels (carbon tax)
        plot(base_data, 'b-',  'LineWidth', 2.2); hold on;
        plot(iota_data, 'r--', 'LineWidth', 2.2); hold off;
        ylabel('Levels', 'FontSize', 11);
    end
    grid on; axis tight;
    title(titles{i}, 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    set(gca, 'FontSize', 10, 'LineWidth', 1);
end

hL = legend({'Baseline','Higher \iota_{HP}'}, 'FontSize', 12, 'Orientation', 'horizontal');
set(hL, 'Position', [0.35 0.05 0.3 0.03], 'Units', 'normalized');
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

outputFileName = fullfile(outputFolder, 'figure_iota120.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
