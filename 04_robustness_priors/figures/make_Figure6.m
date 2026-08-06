% make_Figure6.m
% Paper Figure 6: Transitional dynamics - Sensitivity analysis II.
% 95% intervals from 1000 prior-predictive draws over (XII, PHIIN, PHITAXB).
% 15 panels, 4x4 layout, 40 years.

clear all; close all;
% Resolve .mat location relative to this script (experiments/ sibling of figures/)
ms_here = fileparts(mfilename('fullpath'));
ms_mat  = fullfile(ms_here, '..', 'experiments', 'results_density_xii_phiin_phitaxb.mat');
load(ms_mat);                                  % Endo_simulations: [41 x 202 x 1000]

% Indices of endogenous variables in Endo_simulations
% (order defined in model_energy_density.mod: lambda c w g k ive sg iveg r pai spread rk rs ph yh paih nx Ae e eg eb mc pg pb rer n ...)
idx = struct('c',2,'k',5,'sg',7,'pai',10,'spread',11,'yh',15,'nx',17,'Ae',18,'e',19,'eg',20,'eb',21,'pg',23,'pb',24,'rer',25,'n',26);

% Convert to percentage deviations from the initial steady state
Endo_sim_perc = zeros(size(Endo_simulations));
for jj = 1:size(Endo_simulations, 3)
    base = Endo_simulations(:, 1, jj);
    Endo_sim_perc(:, :, jj) = (Endo_simulations(:, :, jj) ./ base - 1) * 100;
end

T = 40;
lb_q = 0.025; ub_q = 0.975;
nd = size(Endo_sim_perc, 3);

% Compute the 95% bands for each selected variable
vars = {'eg','eb','e','pb','pg','pai','yh','n','Ae','sg','k','c','rer','nx','spread'};
titles = {'e^{G}','e^{B}','Total energy','Price of e^{B}','Price of e^{G}','Inflation','Output','Researchers','A_e','Green Capital','Capital','Consumption','RER','Net Exports','Country Spread'};

t_axis = (1:T)';
figure;
fig_w = 14; fig_h = 11;
set(gcf, 'Units','Inches', 'Position',[0 0 fig_w fig_h]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[fig_w fig_h], ...
         'PaperPosition',[0 0 fig_w fig_h], 'PaperPositionMode','manual');

for i = 1:numel(vars)
    v = vars{i};
    data = squeeze(Endo_sim_perc(idx.(v), 1:T, :));
    data_sorted = sort(data, 2);
    lb_v = data_sorted(:, floor(lb_q * nd));
    ub_v = data_sorted(:, ceil(ub_q * nd));

    subplot(4,4,i);
    fill([t_axis; flipud(t_axis)], [lb_v; flipud(ub_v)], [0.6 0.8 1.0], ...
         'EdgeColor','none','FaceAlpha',0.6); hold on;
    plot(t_axis, lb_v, 'b-', 'LineWidth', 2.0);
    plot(t_axis, ub_v, 'b-', 'LineWidth', 2.0); hold off;
    grid on; axis tight;
    title(titles{i}, 'FontSize', 13, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 11);
    ylabel('% dev. ss', 'FontSize', 11);
    set(gca, 'FontSize', 11, 'LineWidth', 1);
end

outputFolder = 'plots';
if ~exist(outputFolder,'dir'); mkdir(outputFolder); end
outputFileName = fullfile(outputFolder, 'Figure6.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
