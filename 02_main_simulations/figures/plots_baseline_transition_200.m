clear all;
load taxb.mat  % Load the taxb data

T = size(oo_.endo_simul, 2);
ini = 1;
fin=0;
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
titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP',  'Carbon tax'};

% Loop through the first 17 subplots (percentage deviations from steady state)
for i = 1:16
    subplot(6,3,i);  % Create 5x4 grid of subplots
    
    % Convert variable names from strings to actual data
    taxb_data = eval([taxb_vars{i}, '(ini:T-fin)']);
    
    plot((taxb_data./taxb_data(1) - 1) * 100, 'b-', 'LineWidth', 2.2);

    grid on; axis tight;
    title(titles{i}, 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Years', 'FontSize', 10);
    ylabel('% dev. ss', 'FontSize', 10);
    set(gca, 'FontSize', 10, 'LineWidth', 1);
end

subplot(6,3,17);
taxb_data = eval([taxb_vars{17}, '(ini:T-fin)']);
plot(taxb_data*100, 'b-', 'LineWidth', 2.2);

grid on; axis tight;
title(titles{17}, 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Years', 'FontSize', 10);
ylabel('Levels', 'FontSize', 10);
set(gca, 'FontSize', 10, 'LineWidth', 1);

% Add the legend
hL = legend({'Carbon tax'}, 'FontSize', 12, 'Orientation', 'horizontal');
newPosition = [0.35 0.05 0.3 0.03];  % Same position as before
newUnits = 'normalized';
set(hL, 'Position', newPosition, 'Units', newUnits);

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height]);
set(gcf, 'PaperUnits','Inches', 'PaperSize',[width height], ...
         'PaperPosition',[0 0 width height], 'PaperPositionMode','manual');

% Save the figure to a new PDF
outputFileName = fullfile(outputFolder, 'figureA1.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution
