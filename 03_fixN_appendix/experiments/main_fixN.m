clear all
clc

% case with fixed n
experiment =2; % transition from taxb
n_samples=1;

dynare model_energy_fixN.mod

label={'NaN','FixN'};

eval(strcat('c_',label{experiment},'=c;'))
eval(strcat('ivep_',label{experiment},'=ivep;'))
eval(strcat('eg_',label{experiment},'=eg;'))
eval(strcat('eb_',label{experiment},'=eb;'))
rat_e = eg./eb;
eval(strcat('rat_e_',label{experiment},'=rat_e;'))
eval(strcat('pb_',label{experiment},'=pb;'))
eval(strcat('pg_',label{experiment},'=pg;'))
eval(strcat('pai_',label{experiment},'=pai;'))
eval(strcat('paih_',label{experiment},'=paih;'))
eval(strcat('yh_',label{experiment},'=yh;'))
eval(strcat('n_',label{experiment},'=0.813375442252449*ones(502,1);'))
eval(strcat('A_',label{experiment},'=A;'))
eval(strcat('Ae_',label{experiment},'=Ae;'))
eval(strcat('sg_',label{experiment},'=sg;'))
eval(strcat('taxb_',label{experiment},'=taxb;'))
eval(strcat('R_',label{experiment},'=r;'))
eval(strcat('rer_',label{experiment},'=rer;'))
eval(strcat('sgp_',label{experiment},'=sgp;'))
eval(strcat('nx_',label{experiment},'=nx;'))
eval(strcat('ive_',label{experiment},'=ive;'))
eval(strcat('k_',label{experiment},'=k;'))
eval(strcat('iveg_',label{experiment},'=iveg;'))
eval(strcat('sgp_',label{experiment},'=sgp;'))
eval(strcat('subg_',label{experiment},'=subg;'))
eval(strcat('subgh_',label{experiment},'=subgh;'))
eval(strcat('tau_',label{experiment},'=tau;'))
eval(strcat('d_',label{experiment},'=d;'))
eval(strcat('spread_',label{experiment},'=spread;'))
eval(strcat('b_',label{experiment},'=b;'))
rat_eb = eb./e;
eval(strcat('rat_eb_',label{experiment},'=rat_eb;'))
pb_pg = pb./pg;
eval(strcat('pb_pg_',label{experiment},'=pb_pg;'))
eval(strcat('eb_impo_',label{experiment},'=eb_impo;'))
eval(strcat('e_',label{experiment},'=e;'))
dy=d./(ph.*yh);
eval(strcat('dy_',label{experiment},'=dy;'))
eval(strcat('gov_',label{experiment},'=gov;'))
% construct object of the gov bc
tax_eb_fisc = TAXB.*pb.*eb./(ph.*yh);
eval(strcat('tax_eb_fisc_',label{experiment},'=tax_eb_fisc;'))
d_issu=g.*d;
eval(strcat('d_issu_',label{experiment},'=d_issu;'))
subg_eg_fisc=subg.*pg.*eg./(ph.*yh);
eval(strcat('subg_eg_fisc_',label{experiment},'=subg_eg_fisc;'))
ivep_fisc = ivep./(ph.*yh);
eval(strcat('ivep_fisc_',label{experiment},'=ivep_fisc;'))
debt_rep=[d(1:end-1)./pai(2:end).*r(1:end-1)];
eval(strcat('debt_rep_',label{experiment},'=debt_rep;'))
reducteb = 100*(eb(1,1)-eb(200,1))/eb(1,1);
eval(strcat('reducteb_',label{experiment},'=reducteb;'))

save fixN.mat

% compare with baseline

load fixN.mat
% baseline transition shipped with this package
data_dir = fullfile(fileparts(mfilename('fullpath')), '..', '..', '02_main_simulations', 'experiments');
load(fullfile(data_dir, 'taxb.mat'));

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;
figure;
% Define common figure properties for consistent size
width = 10;  % Width in inches (adjust as necessary)
height = 12;  % Height in inches (adjust as necessary)
outputFolder = 'plots';  % Folder to save plots

% Create output folder if it doesn't exist
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% Store only taxb-related variable names for the taxb series
taxb_vars = {'eg_taxb', 'eb_taxb', 'e_taxb', 'pb_taxb', 'pg_taxb', 'pai_taxb', 'yh_taxb', 'n_taxb', 'Ae_taxb', 'sg_taxb', 'k_taxb', 'c_taxb', 'rer_taxb', 'nx_taxb', 'spread_taxb', 'dy_taxb',  'taxb_taxb'};
fixN_vars = {'eg_FixN', 'eb_FixN', 'e_FixN', 'pb_FixN', 'pg_FixN', 'pai_FixN', 'yh_FixN', 'n_FixN', 'Ae_FixN', 'sg_FixN', 'k_FixN', 'c_FixN', 'rer_FixN', 'nx_FixN', 'spread_FixN', 'dy_FixN',  'taxb_FixN'};
titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP',  'Carbon tax'};

% Loop through the first 17 subplots (percentage deviations from steady state)
for i = 1:16
    subplot(6,3,i);  % Create 5x4 grid of subplots
    
    % Convert variable names from strings to actual data for all cases
    taxb_data = eval([taxb_vars{i}, '(ini:T-fin)']);
    fixN_data = eval([fixN_vars{i}, '(ini:T-fin)']);

    if i <= 16  % First 17 variables in percentage deviations from the steady state
        plot((taxb_data./taxb_data(1) - 1) * 100, 'b-', 'LineWidth', 2); hold on;  % Baseline (taxb)
        plot((fixN_data./fixN_data(1) - 1) * 100, 'r-.', 'LineWidth', 2);  % lower phi
       
        ylabel('% dev. ss');
    else  % Last 3 variables in levels
        plot(taxb_data*100, 'b-', 'LineWidth', 2); hold on;
        plot(fixN_data*100, 'r-.', 'LineWidth', 2); 
        ylabel('Levels');
    end
    
    % Format plot
    grid on; axis tight;
    title(titles{i});
    xlabel('Years');
end

% Plot the 17th variable in levels
subplot(6,3,17);  
taxb_data = eval([taxb_vars{17}, '(ini:T-fin)']);  % 18th variable
fixN_data = eval([fixN_vars{17}, '(ini:T-fin)']);  % 18th variable
plot(taxb_data*100, 'b-', 'LineWidth', 2); hold on;
plot(fixN_data*100, 'r-.', 'LineWidth', 2);   % Plot the data in levels

% Format plot for the 18th variable
grid on; axis tight;
title(titles{17});
xlabel('Years');
ylabel('Levels');

% Add the legend
hL = legend({'Carbon tax','Fixed Researchers'}, 'FontSize', 10, 'Orientation', 'horizontal');
newPosition = [0.35 0.05 0.3 0.03];  % Same position as before
newUnits = 'normalized';
set(hL, 'Position', newPosition, 'Units', newUnits);

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height], 'PaperPositionMode', 'auto');

% Save the figure to a new PDF
outputFileName = fullfile(outputFolder, 'figure_fixN.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SMALL FIGURE
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% only the small figure here
% Store variable names for the taxb, taxb_tmp, and taxb_laxmp cases
figure;
aspect_ratio = 16/9;   % Match Beamer slide aspect ratio
slide_width = 9;     % Width of the slide in inches (adjust as needed)
usable_height = slide_width / aspect_ratio * 0.85;  % 85% of height is usable

width = slide_width;  % Width in inches
height = usable_height; % Height in inches

% Initialize figure with adjusted size
figure('Units', 'inches', 'Position', [1, 1, width, height]);

outputFolder = 'plots';  % Folder to save plots

% Store only taxb-related variable names for the taxb series
taxb_vars = {'eg_taxb', 'eb_taxb', 'e_taxb', 'pb_taxb', 'pg_taxb', 'pai_taxb', 'yh_taxb', 'n_taxb', 'Ae_taxb', 'sg_taxb', 'k_taxb', 'c_taxb', 'rer_taxb', 'nx_taxb', 'spread_taxb', 'dy_taxb',  'taxb_taxb'};
fixN_vars = {'eg_FixN', 'eb_FixN', 'e_FixN', 'pb_FixN', 'pg_FixN', 'pai_FixN', 'yh_FixN', 'n_FixN', 'Ae_FixN', 'sg_FixN', 'k_FixN', 'c_FixN', 'rer_FixN', 'nx_FixN', 'spread_FixN', 'dy_FixN',  'taxb_FixN'};
titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP',  'Carbon tax'};

idxfig=[1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16];
% Loop through all 20 subplots
for i = 1:16
    subplot(4,4,i);  % Create 4x4 grid of subplots
    subplot(4,4,i);  % Create 5x4 grid of subplots
    
   taxb_data = eval([taxb_vars{i}, '(ini:T-fin)']);
    fixN_data = eval([fixN_vars{i}, '(ini:T-fin)']);

    if i <= 16  % First 17 variables in percentage deviations from the steady state
        plot((taxb_data./taxb_data(1) - 1) * 100, 'b-', 'LineWidth', 2); hold on;  % Baseline (taxb)
        plot((fixN_data./fixN_data(1) - 1) * 100, 'r-.', 'LineWidth', 2);  % lower phi
       
        ylabel('% dev. ss');
    else  % Last 3 variables in levels
        plot(taxb_data*100, 'b-', 'LineWidth', 2); hold on;
        plot(fixN_data*100, 'r-.', 'LineWidth', 2); 
        ylabel('Levels');
    end
    
    % Format plot
    grid on; axis tight;
     title(titles{idxfig(i)}, 'FontSize', 18);
    xlabel('Years');
end

% Add the legend
hL = legend({'Baseline', 'Fix researchers'}, ...
    'Orientation', 'horizontal', 'Box', 'off', 'FontSize', 24);

newPosition = [0.38 0.01 0.3 0.03];
set(hL, 'Position', newPosition, 'Units', 'normalized');

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height], 'PaperPositionMode', 'auto');

% Save the figure to a new PDF
outputFileName = fullfile(outputFolder, 'figure2_small.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution
