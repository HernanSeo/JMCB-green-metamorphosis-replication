% make_Figure4.m
% Paper Figure 4: Transitional dynamics - The role of monetary policy.
% 16 panels, 4x4 layout, 40 years. Three lines:
%   baseline (blue solid), phi_pi = 1.1 (red dashed), phi_pi = 3 (black dash-dot).
% Data: taxb.mat (baseline), taxb_laxmp.mat (phi_pi=1.1), taxb_tmp.mat (phi_pi=3).

clear all;
load taxb.mat
load taxb_laxmp.mat
load taxb_tmp.mat

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;        % show 40 years

width = 10; height = 12;
outputFolder = 'plots';
if ~exist(outputFolder, 'dir'); mkdir(outputFolder); end

figure;
base_vars = {'eg_taxb','eb_taxb','e_taxb','pb_taxb','pg_taxb','pai_taxb','yh_taxb','n_taxb','Ae_taxb','sg_taxb','k_taxb','c_taxb','rer_taxb','nx_taxb','spread_taxb','dy_taxb'};
lax_vars  = {'eg_taxb_laxmp','eb_taxb_laxmp','e_taxb_laxmp','pb_taxb_laxmp','pg_taxb_laxmp','pai_taxb_laxmp','yh_taxb_laxmp','n_taxb_laxmp','Ae_taxb_laxmp','sg_taxb_laxmp','k_taxb_laxmp','c_taxb_laxmp','rer_taxb_laxmp','nx_taxb_laxmp','spread_taxb_laxmp','dy_taxb_laxmp'};
tmp_vars  = {'eg_taxb_tmp','eb_taxb_tmp','e_taxb_tmp','pb_taxb_tmp','pg_taxb_tmp','pai_taxb_tmp','yh_taxb_tmp','n_taxb_tmp','Ae_taxb_tmp','sg_taxb_tmp','k_taxb_tmp','c_taxb_tmp','rer_taxb_tmp','nx_taxb_tmp','spread_taxb_tmp','dy_taxb_tmp'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread','Debt-to-GDP'};

for i = 1:16
    subplot(4,4,i);
    base_data = eval([base_vars{i}, '(ini:T-fin)']);
    lax_data  = eval([lax_vars{i},  '(ini:T-fin)']);
    tmp_data  = eval([tmp_vars{i},  '(ini:T-fin)']);
    plot((base_data./base_data(1)-1)*100, 'b-',  'LineWidth', 2.2); hold on;
    plot((lax_data ./base_data(1)-1)*100, 'r--', 'LineWidth', 2.2);
    plot((tmp_data ./base_data(1)-1)*100, 'k-.', 'LineWidth', 2.2); hold off;
    grid on; axis tight;
    title(titles{i}, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    ylabel('% dev. ss', 'FontSize', 11);
    set(gca, 'FontSize', 11, 'LineWidth', 1);
end

hL = legend({'Baseline','\phi_{\pi}=1.1','\phi_{\pi}=3'}, ...
            'FontSize', 12, 'Orientation', 'horizontal');
set(hL, 'Position', [0.35 0.01 0.3 0.03], 'Units', 'normalized');
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

outputFileName = fullfile(outputFolder, 'Figure4.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
