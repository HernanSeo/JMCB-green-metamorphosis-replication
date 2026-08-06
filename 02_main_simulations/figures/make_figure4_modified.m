% Figure A.7: Transition with subsidies and public green investment.
% Direct port of the original plots_transitions_subg3.m (1_Baseline).
% Data:  taxb.mat (baseline 5->60), grinv_high.mat (IVEP+0.15), subg3.mat (SUBG+4).

clear all;
load taxb.mat
load grinv_high.mat
load subg3.mat

T=size(oo_.endo_simul,2);
ini=1;
fin=T-42;


figure
subplot(5,4,1);
                plot((eg_taxb(ini:T-fin)./eg_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((eg_ginhigh(ini:T-fin)./eg_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((eg_subg3(ini:T-fin)./eg_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('e^G')
subplot(5,4,2);
                plot((eb_taxb(ini:T-fin)./eb_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((eb_ginhigh(ini:T-fin)./eb_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((eb_subg3(ini:T-fin)./eb_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('e^B')
subplot(5,4,3);
                plot((e_taxb(ini:T-fin)./e_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((e_ginhigh(ini:T-fin)./e_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((e_subg3(ini:T-fin)./e_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('Total energy')
subplot(5,4,4);
                plot((pb_taxb(ini:T-fin)./pb_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((pb_ginhigh(ini:T-fin)./pb_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((pb_subg3(ini:T-fin)./pb_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('Price of e^B')
subplot(5,4,5);
                plot((pg_taxb(ini:T-fin)./pb_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((pg_ginhigh(ini:T-fin)./pb_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((pg_subg3(ini:T-fin)./pb_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Price of e^G')
subplot(5,4,6);
                plot((pai_taxb(ini:T-fin)./pai_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((pai_ginhigh(ini:T-fin)./pai_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((pai_subg3(ini:T-fin)./pai_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Inflation')
subplot(5,4,7);
                plot((yh_taxb(ini:T-fin)./yh_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((yh_ginhigh(ini:T-fin)./yh_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((yh_subg3(ini:T-fin)./yh_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Output')
subplot(5,4,8);
                plot((n_taxb(ini:T-fin)./n_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((n_ginhigh(ini:T-fin)./n_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((n_subg3(ini:T-fin)./n_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Researchers')
subplot(5,4,9); plot((Ae_taxb(ini:T-fin)./Ae_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((Ae_ginhigh(ini:T-fin)./Ae_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((Ae_subg3(ini:T-fin)./Ae_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('Ae')
subplot(5,4,10);
                plot((sg_taxb(ini:T-fin)./sg_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((sg_ginhigh(ini:T-fin)./sg_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((sg_subg3(ini:T-fin)./sg_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('Green Capital')
subplot(5,4,11);
                plot((ive_taxb(ini:T-fin)./ive_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((ive_ginhigh(ini:T-fin)./ive_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((ive_subg3(ini:T-fin)./ive_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('K Investment')
subplot(5,4,12);
                plot((c_taxb(ini:T-fin)./c_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((c_ginhigh(ini:T-fin)./c_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((c_subg3(ini:T-fin)./c_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('Consumption')
subplot(5,4,13);
                plot((rer_taxb(ini:T-fin)./rer_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((rer_ginhigh(ini:T-fin)./rer_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((rer_subg3(ini:T-fin)./rer_taxb(ini)-1)*100,'k--','LineWidth',2); hold off;grid 'on'; axis 'tight'; title('RER')
subplot(5,4,14);
                plot((nx_taxb(ini:T-fin)./nx_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((nx_ginhigh(ini:T-fin)./nx_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((nx_subg3(ini:T-fin)./nx_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Net exports')
subplot(5,4,15);
                plot((spread_taxb(ini:T-fin)./spread_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((spread_ginhigh(ini:T-fin)./spread_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((spread_subg3(ini:T-fin)./spread_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; axis 'tight'; title('Country spread')

subplot(5,4,16);
                plot((dy_taxb(ini:T-fin)./dy_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((dy_ginhigh(ini:T-fin)./dy_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((dy_subg3(ini:T-fin)./dy_taxb(ini)-1)*100,'k--','LineWidth',2);xlabel('years'); hold off;grid 'on'; axis 'tight'; title('Debt-to-GDP')
subplot(5,4,17);
                plot((tau_taxb(ini:T-fin)./tau_taxb(ini)-1)*100,'b-','LineWidth',2); hold on;
                plot((tau_ginhigh(ini:T-fin)./tau_taxb(ini)-1)*100,'r-.','LineWidth',2); hold on;
                plot((tau_subg3(ini:T-fin)./tau_taxb(ini)-1)*100,'k--','LineWidth',2); hold off; grid 'on'; xlabel('years'); ylabel('% dev. ss'); axis 'tight'; title('Lump sum tax')
subplot(5,4,18);
                plot(taxb_taxb(ini:T-fin),'b-','LineWidth',2); hold on;
                plot(taxb_ginhigh(ini:T-fin),'r-.','LineWidth',2); hold on;
                plot(taxb_subg3(ini:T-fin),'k--','LineWidth',2); hold off;grid 'on';xlabel('years'); ylabel('Levels'); axis 'tight'; title('Carbon tax')
subplot(5,4,19);
                plot(ivep_taxb(ini:T-fin)./yh_taxb(ini:T-fin)*100,'b-','LineWidth',2); hold on;
                plot(ivep_ginhigh(ini:T-fin)./yh_ginhigh(ini:T-fin)*100,'r-.','LineWidth',2); hold on;
                plot(ivep_subg3(ini:T-fin)./yh_subg3(ini:T-fin)*100,'k--','LineWidth',2); hold off;grid 'on';xlabel('years'); ylabel('% of GDP'); axis 'tight'; title('Public Green Investment')
subplot(5,4,20);
                plot(subg_taxb(ini:T-fin)*100,'b-','LineWidth',2); hold on;
                plot(subg_ginhigh(ini:T-fin)*100,'r-.','LineWidth',2); hold on;
                plot(subg_subg3(ini:T-fin)*100,'k--','LineWidth',2); hold off;grid 'on';xlabel('years'); ylabel('%'); axis 'tight'; title('Green Subsidy')

hL = legend({'Carbon tax', 'Public investment', 'Green subsidy'}, ...
            'FontSize', 10, 'Orientation', 'horizontal');
set(hL, 'Position', [0.35 0.02 0.3 0.03], 'Units', 'normalized');

% Save the figure
width = 10; height = 12;
set(gcf, 'Units','Inches', 'Position',[0 0 width height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');
outputFolder = 'plots';
if ~exist(outputFolder,'dir'); mkdir(outputFolder); end
outputFileName = fullfile(outputFolder,'figure4_modified.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');
