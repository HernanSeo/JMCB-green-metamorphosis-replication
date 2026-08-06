% run transitions
clear all
clc
close all

label={'transitory'};
for experiment=1
    
    dynare model_energy;
    
    experiment =1;
    
    eval(strcat('c_',label{experiment},'=c;'))
    eval(strcat('ivep_',label{experiment},'=ivep;'))
    eval(strcat('eg_',label{experiment},'=eg;'))
    eval(strcat('eb_',label{experiment},'=eb;'))
    rat_e = eg./eb;
    eval(strcat('rat_e_',label{experiment},'=rat_e;'))
    eval(strcat('pb_',label{experiment},'=pb;'))
    eval(strcat('pbstar_',label{experiment},'=pbstar;'))
    eval(strcat('pg_',label{experiment},'=pg;'))
    eval(strcat('pai_',label{experiment},'=pai;'))
    eval(strcat('paih_',label{experiment},'=paih;'))
    eval(strcat('yh_',label{experiment},'=yh;'))
    eval(strcat('n_',label{experiment},'=n;'))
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
    tax_eb_fisc = taxb.*pb.*eb./(ph.*yh);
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

    
    if experiment==1 % transition by increase in pbstar
        save transitory.mat
     end
end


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



% Store only transitory-related variable names for the transitory series
transitory_vars = {'eg_transitory', 'eb_transitory', 'e_transitory', 'pb_transitory', 'pg_transitory', 'pai_transitory', 'yh_transitory', 'n_transitory', 'Ae_transitory', 'sg_transitory', 'k_transitory', 'c_transitory', 'rer_transitory', 'nx_transitory', 'spread_transitory', 'dy_transitory',  'pbstar_transitory', 'taxb_transitory', 'A_transitory'};
titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Output', 'Researchers', 'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread', 'Debt-to-GDP',  'P^{B,*}','Carbon tax', 'A'};

% Loop through the first 17 subplots (percentage deviations from steady state)
for i = 1:17
    subplot(6,3,i);  % Create 5x4 grid of subplots
    
    % Convert variable names from strings to actual data for all cases
    transitory_data = eval([transitory_vars{i}, '(ini:T-fin)']);

    if i <= 17  % First 17 variables in percentage deviations from the steady state
        plot((transitory_data./transitory_data(1) - 1) * 100, 'b-', 'LineWidth', 2); 
       
        ylabel('% dev. ss');
    else  % Last 3 variables in levels
        plot(transitory_data*100, 'b-', 'LineWidth', 2); hold on;
        ylabel('Levels');
    end
    
    % Format plot
    grid on; axis tight;
    title(titles{i});
    xlabel('Years');
end

% Add the legend
hL = legend({'Transitory shock to P^{B,*}'}, 'FontSize', 10, 'Orientation', 'horizontal');
newPosition = [0.35 0.05 0.3 0.03];  % Same position as before
newUnits = 'normalized';
set(hL, 'Position', newPosition, 'Units', newUnits);

% Adjust the figure size to fit everything
set(gcf, 'Units', 'Inches', 'Position', [0, 0, width, height], 'PaperPositionMode', 'auto');

% Save the figure to a new PDF
outputFileName = fullfile(outputFolder, 'figure_transitory.pdf');
print(gcf, outputFileName, '-dpdf', '-r300');  % Save as PDF with 300 dpi resolution


% Now run the empirical exercise and produce a plot with both
save('transitory_model.mat', 'pbstar_transitory', 'pai_transitory', 'yh_transitory', 'eg_transitory', 'eb_transitory')

% SVAR_files shipped with this replication package (see README)
addpath(fullfile(fileparts(mfilename('fullpath')), 'SVAR_files'))

SVAR_Chile;
close all

% Reload the model-side data we just produced (line 167)
load(fullfile(fileparts(mfilename('fullpath')), 'transitory_model.mat'))
h=2;
i=1;
    figure(2)
    for k = 1:nv
        subplot(h,5,k)
        plot(t,IR(:,k,i),'Color',[0 1 1]);
        hold on
        plot(t,IR(:,k,i)*0,'Color','k');
        hold on
        plot(t,med(:,k,i),'Color',[0 0 0]);
        hold on
        plot(t,lb(:,k,i),t,ub(:,k,i),'Color','r');
        hold on
        plot(t,lb2(:,k,i),t,ub2(:,k,i),'Color','b');
        hold off
        title(titlesIR(k),'fontsize',18)
        xlabel('years after the shock')
        ylabel('% dev. from trend') 
    end

    for k = 1:nv
        subplot(h,5,k)
        hold on

        % 90% band (red shaded area)
        fill([t; flipud(t)], [lb(:,k,i); flipud(ub(:,k,i))], ...
             [1 0.8 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.5);

        % 68% band (blue shaded area)
        fill([t; flipud(t)], [lb2(:,k,i); flipud(ub2(:,k,i))], ...
             [0.8 0.8 1], 'EdgeColor', 'none', 'FaceAlpha', 0.6);

        % Main IRF and reference lines
        plot(t,IR(:,k,i),'Color',[0 1 1],'LineWidth',1.5);
        plot(t,zeros(size(t)),'k','LineWidth',1);
        plot(t,med(:,k,i),'k','LineWidth',2);

        hold off

        title(titlesIR(k),'fontsize',18)
        xlabel('years after the shock')
        ylabel('% dev. from trend')
    end
tt=40;
        subplot(h,5,6)
        plot(t,(pbstar_transitory(1:tt)./pbstar_transitory(1)-1)*100,'Color','b','LineWidth',1.5);
        subplot(h,5,7)
        plot(t,(yh_transitory(1:tt)./yh_transitory(1)-1)*100,'Color','b','LineWidth',1.5);
        subplot(h,5,8)
        plot(t,(eb_transitory(1:tt)./eb_transitory(1)-1)*100,'Color','b','LineWidth',1.5);
        subplot(h,5,9)
        plot(t,(eg_transitory(1:tt)./eg_transitory(1)-1)*100,'Color','b','LineWidth',1.5);
        subplot(h,5,10)
        plot(t,(pai_transitory(1:tt)./pai_transitory(1)-1)*100^2,'Color','b','LineWidth',1.5);
        xlabel('years after the shock')

theo=[(pbstar_transitory(2:tt+1)./pbstar_transitory(1)-1)*100 (yh_transitory(2:tt+1)./yh_transitory(1)-1)*100 (eb_transitory(2:tt+1)./eb_transitory(1)-1)*100 (eg_transitory(2:tt+1)./eg_transitory(1)-1)*100  (pai_transitory(2:tt+1)./pai_transitory(1)-1)*100];
h=1;
figure(3)
    for k = 1:nv
        subplot(h,5,k)
        plot(t,IR(:,k,i),'Color',[0 1 1]);
        hold on
        plot(t,IR(:,k,i)*0,'Color','k');
        hold on
        plot(t,lb(:,k,i),t,ub(:,k,i),'Color','r');
        hold on
        plot(t,lb2(:,k,i),t,ub2(:,k,i),'Color','g');
        hold on
        plot(t, theo(:,k), 'k-d', 'LineWidth', 1.5, 'MarkerSize', 2);
        
        hold off
        title(titlesIR(k),'fontsize',18)
        xlabel('years after the shock')
    end

    for k = 1:nv
        subplot(h,5,k)
        hold on

        % 90% band (red shaded area)
        fill([t; flipud(t)], [lb(:,k,i); flipud(ub(:,k,i))], ...
             [1 0.8 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.5);

        % 68% band (blue shaded area)
        fill([t; flipud(t)], [lb2(:,k,i); flipud(ub2(:,k,i))], ...
             [0.8 0.8 1], 'EdgeColor', 'none', 'FaceAlpha', 0.6);

        % Main IRF and reference lines
        plot(t,IR(:,k,i),'Color',[0 1 1],'LineWidth',1.5);
        plot(t,zeros(size(t)),'k','LineWidth',1);

        hold off

        title(titlesIR(k),'fontsize',18)
        xlabel('years after the shock')
        ylabel('% dev. from trend')
    end

% Save Figure 1 (empirical IRFs with model dynamics overlaid) to 01_empirical_validation/Figure1_IRF_data_model.png
set(figure(3), 'Units','Inches', 'Position',[0 0 14 4]);
set(figure(3), 'PaperUnits','Inches', 'PaperSize',[14 4], 'PaperPosition',[0 0 14 4], 'PaperPositionMode','manual');
ms_out_png = fullfile(fileparts(mfilename('fullpath')), '..', 'Figure1_IRF_data_model.png');
print(figure(3), ms_out_png, '-dpng', '-r300');
fprintf('Wrote %s\n', ms_out_png);