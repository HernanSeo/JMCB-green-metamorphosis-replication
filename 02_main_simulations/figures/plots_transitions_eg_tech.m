clear all;
% Load all the matrices
load gin_complem.mat
load grinv.mat
load gin_omegag.mat
load gin_muu.mat

T = size(oo_.endo_simul, 2);
ini = 1;
fin = T - 42;
YBAR = 0.9507;
% Define common figure properties for consistent size
width = 10;  % Width in inches (adjust as necessary)
height = 12;  % Height in inches (adjust as necessary)
outputFolder = 'plots';  % Folder to save plots

% Create output folder if it doesn't exist
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% Store variable names for gin and comparison cases
gin_vars = {'eg_gin'  , 'eb_gin' , 'e_gin' , 'pb_gin' , 'pg_gin' , 'pai_gin' , 'yh_gin' , 'n_gin' , 'Ae_gin' , 'sg_gin' , 'k_gin' , 'c_gin' , 'rer_gin' , 'nx_gin' , 'spread_gin' , 'dy_gin' , 'sgp_gin'};
complem_vars = {'eg_complem', 'eb_complem', 'e_complem', 'pb_complem', 'pg_complem', 'pai_complem', 'yh_complem', 'n_complem', 'Ae_complem', 'sg_complem', 'k_complem', 'c_complem', 'rer_complem', 'nx_complem', 'spread_complem', 'dy_complem',  'sgp_complem'};
ginomegag_vars = {'eg_ginomegag', 'eb_ginomegag', 'e_ginomegag', 'pb_ginomegag', 'pg_ginomegag', 'pai_ginomegag', 'yh_ginomegag', 'n_ginomegag', 'Ae_ginomegag', 'sg_ginomegag', 'k_ginomegag', 'c_ginomegag', 'rer_ginomegag', 'nx_ginomegag', 'spread_ginomegag', 'dy_ginomegag',  'sgp_ginomegag'};
ginmuu_vars = {'eg_ginmuu', 'eb_ginmuu', 'e_ginmuu', 'pb_ginmuu', 'pg_ginmuu', 'pai_ginmuu', 'yh_ginmuu', 'n_ginmuu', 'Ae_ginmuu', 'sg_ginmuu', 'k_ginmuu', 'c_ginmuu', 'rer_ginmuu', 'nx_ginmuu', 'spread_ginmuu', 'dy_ginmuu',  'sgp_ginmuu'};
titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP',  'Public Green capital'};

% Loop through all 18 subplots (first 17 in percentage deviations, last one in levels)
figure;
for i = 1:17
    subplot(6,3,i);  % Create 5x4 grid of subplots
    
    % Convert variable names from strings to actual data for gin and comparison cases
    gin_data = eval([gin_vars{i}, '(ini:T-fin)']);
    complem_data = eval([complem_vars{i}, '(ini:T-fin)']);
    ginomegag_data = eval([ginomegag_vars{i}, '(ini:T-fin)']);
    ginmuu_data = eval([ginmuu_vars{i}, '(ini:T-fin)']);
    
    if i <= 16
        plot((gin_data./gin_data(1) - 1) * 100,             'm-',  'LineWidth', 2.2); hold on;
        plot((complem_data./complem_data(1) - 1) * 100,     'r--', 'LineWidth', 2.2);
        plot((ginomegag_data./ginomegag_data(1) - 1) * 100, 'g-.', 'LineWidth', 2.2);
        plot((ginmuu_data./ginmuu_data(1) - 1) * 100,       'b:',  'LineWidth', 2.4);
        ylabel('% dev. ss', 'FontSize', 10);
    else
        plot(gin_data./YBAR*10,       'm-',  'LineWidth', 2.2); hold on;
        plot(complem_data./YBAR*10,   'r--', 'LineWidth', 2.2);
        plot(ginomegag_data./YBAR*10, 'g-.', 'LineWidth', 2.2);
        plot(ginmuu_data./YBAR*10,    'b:',  'LineWidth', 2.4);
        ylabel('Levels as % of GDP', 'FontSize', 10);
    end

    grid on; axis tight;
    title(titles{i}, 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 10);
    set(gca, 'FontSize', 10, 'LineWidth', 1);
end

% Add the legend
hL = legend({'Public Green Inv. baseline', '\omega=-0.1', '\Omega=0.1', '\eta=0.5'}, 'FontSize', 12, 'Orientation', 'horizontal');
newPosition = [0.35 0.05 0.3 0.03];  % Adjust the position to place it below the subplots
newUnits = 'normalized';
set(hL, 'Position', newPosition, 'Units', newUnits);

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

% Save the figure to a PDF
outputFileName = fullfile(outputFolder, 'figureA5.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution
