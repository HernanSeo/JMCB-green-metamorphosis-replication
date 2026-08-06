clear all;
% Load all the matrices
load taxb_kp.mat
load taxb_fin.mat
load taxb_xi.mat
load taxb_eps.mat
load taxb_phitaxb.mat
load taxb.mat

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

% Store variable names for the taxb, taxb_tmp, and taxb_laxmp cases
taxb_vars = {'eg_taxb', 'eb_taxb', 'e_taxb', 'pb_taxb', 'pg_taxb', 'pai_taxb', 'yh_taxb', 'n_taxb', 'Ae_taxb', 'sg_taxb', 'k_taxb', 'c_taxb', 'rer_taxb', 'nx_taxb', 'spread_taxb', 'dy_taxb', 'taxb_taxb'};
taxbkp_vars = {'eg_taxbkp', 'eb_taxbkp', 'e_taxbkp', 'pb_taxbkp', 'pg_taxbkp', 'pai_taxbkp', 'yh_taxbkp', 'n_taxbkp', 'Ae_taxbkp', 'sg_taxbkp', 'k_taxbkp', 'c_taxbkp', 'rer_taxbkp', 'nx_taxbkp', 'spread_taxbkp', 'dy_taxbkp', 'taxb_taxbkp'};
taxbfin_vars = {'eg_taxbfin', 'eb_taxbfin', 'e_taxbfin', 'pb_taxbfin', 'pg_taxbfin', 'pai_taxbfin', 'yh_taxbfin', 'n_taxbfin', 'Ae_taxbfin', 'sg_taxbfin', 'k_taxbfin', 'c_taxbfin', 'rer_taxbfin', 'nx_taxbfin', 'spread_taxbfin', 'dy_taxbfin','taxb_taxbfin'};
taxbxi_vars = {'eg_taxbxi', 'eb_taxbxi', 'e_taxbxi', 'pb_taxbxi', 'pg_taxbxi', 'pai_taxbxi', 'yh_taxbxi', 'n_taxbxi', 'Ae_taxbxi', 'sg_taxbxi', 'k_taxbxi', 'c_taxbxi', 'rer_taxbxi', 'nx_taxbxi', 'spread_taxbxi', 'dy_taxbxi',  'taxb_taxbxi'};
taxbeps_vars = {'eg_taxbeps', 'eb_taxbeps', 'e_taxbeps', 'pb_taxbeps', 'pg_taxbeps', 'pai_taxbeps', 'yh_taxbeps', 'n_taxbeps', 'Ae_taxbeps', 'sg_taxbeps', 'k_taxbeps', 'c_taxbeps', 'rer_taxbeps', 'nx_taxbeps', 'spread_taxbeps', 'dy_taxbeps', 'taxb_taxbeps'};
phitaxb_vars = {'eg_phitaxb', 'eb_phitaxb', 'e_phitaxb', 'pb_phitaxb', 'pg_phitaxb', 'pai_phitaxb', 'yh_phitaxb', 'n_phitaxb', 'Ae_phitaxb', 'sg_phitaxb', 'k_phitaxb', 'c_phitaxb', 'rer_phitaxb', 'nx_phitaxb', 'spread_phitaxb', 'dy_phitaxb',  'taxb_phitaxb'};

titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP', 'Carbon tax'};


% Loop through all 20 subplots
for i = 1:17
    subplot(6,3,i);  % Create 5x4 grid of subplots
    
    % Convert variable names from strings to actual data for all cases
    taxb_data = eval([taxb_vars{i}, '(ini:T-fin)']);
    taxbfin_data = eval([taxbfin_vars{i}, '(ini:T-fin)']);
    taxbxi_data = eval([taxbxi_vars{i}, '(ini:T-fin)']);
    phitaxb_data = eval([phitaxb_vars{i}, '(ini:T-fin)']);
    taxbeps_data = eval([taxbeps_vars{i}, '(ini:T-fin)']);

    if i <= 16  % First 16 panels in percentage deviations from the steady state
        plot((taxb_data./taxb_data(1) - 1) * 100,   'b-',  'LineWidth', 2.2); hold on;  % Baseline
        plot((taxbfin_data./taxbfin_data(1) - 1) * 100, 'r-.', 'LineWidth', 2.2);       % lower phi
        plot((taxbxi_data./taxbxi_data(1) - 1) * 100,   'c--', 'LineWidth', 2.4);       % lower xi
        plot((phitaxb_data./phitaxb_data(1) - 1) * 100, 'k:',  'LineWidth', 2.6);       % faster transition
        ylabel('% dev. ss', 'FontSize', 10);
    else  % Last panel in levels
        plot(taxb_data*100,    'b-',  'LineWidth', 2.2); hold on;
        plot(taxbfin_data*100, 'r-.', 'LineWidth', 2.2);
        plot(taxbxi_data*100,  'c--', 'LineWidth', 2.4);
        plot(phitaxb_data*100, 'k:',  'LineWidth', 2.6);
        ylabel('Levels', 'FontSize', 10);
    end

    grid on; axis tight;
    title(titles{i}, 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 10);
    set(gca, 'FontSize', 10, 'LineWidth', 1);
end

% Add the legend
hL = legend({'Baseline', 'Lower \phi', 'Lower \xi', 'Faster transition'}, 'FontSize', 12, 'Orientation', 'horizontal');
newPosition = [0.35 0.05 0.3 0.03];  % Adjust the position to place it below the subplots
newUnits = 'normalized';
set(hL, 'Position', newPosition, 'Units', newUnits);

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

% Save the figure to a new PDF
outputFileName = fullfile(outputFolder, 'figure_sens_appendix.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution
