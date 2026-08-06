% make figures
clear all
close all

load results_density_3kappas
T=40;
pd=1;

Endo_simulations_perc = Endo_simulations*NaN;
for jj=1:size(Endo_simulations,3)
    Endo_simulations_perc(:,:,jj)=(Endo_simulations(:,:,jj)./Endo_simulations(:,1,jj)-1)*100;
end

if pd==1
    Endo_simulations=Endo_simulations_perc;
end
%construct the 90% interval
lb=0.025;
ub=0.975;
c=squeeze(Endo_simulations(2,:,:));
c_sorted= sort(c,2);
c_low=c_sorted(:,floor(lb*n_samples^3));
c_high=c_sorted(:,floor(ub*n_samples^3));

k=squeeze(Endo_simulations(5,:,:));
k_sorted= sort(k ,2);
k_low =k_sorted(:,floor(lb*n_samples^3));
k_high=k_sorted(:,floor(ub*n_samples^3));

ive=squeeze(Endo_simulations(6,:,:));
ive_sorted= sort(ive,2);
ive_low =ive_sorted(:,floor(lb*n_samples^3));
ive_high=ive_sorted(:,floor(ub*n_samples^3));

sg=squeeze(Endo_simulations(7,:,:));
sg_sorted= sort(sg,2);
sg_low =sg_sorted(:,floor(lb*n_samples^3));
sg_high=sg_sorted(:,floor(ub*n_samples^3));

iveg=squeeze(Endo_simulations(8,:,:));
iveg_sorted= sort(iveg,2);
iveg_low =iveg_sorted(:,floor(lb*n_samples^3));
iveg_high=iveg_sorted(:,floor(ub*n_samples^3));

pai=squeeze(Endo_simulations(10,:,:));
pai_sorted= sort(pai,2);
pai_low =pai_sorted(:,floor(lb*n_samples^3));
pai_high=pai_sorted(:,floor(ub*n_samples^3));


spread=squeeze(Endo_simulations(11,:,:));
spread_sorted= sort(spread,2);
spread_low =spread_sorted(:,floor(lb*n_samples^3));
spread_high=spread_sorted(:,floor(ub*n_samples^3));


yh=squeeze(Endo_simulations(15,:,:));
yh_sorted= sort(yh,2);
yh_low =yh_sorted(:,floor(lb*n_samples^3));
yh_high=yh_sorted(:,floor(ub*n_samples^3));


nx=squeeze(Endo_simulations(17,:,:));
nx_sorted= sort(nx,2);
nx_low =nx_sorted(:,floor(lb*n_samples^3));
nx_high=nx_sorted(:,floor(ub*n_samples^3));

Ae=squeeze(Endo_simulations(18,:,:));
Ae_sorted= sort(Ae,2);
Ae_low =Ae_sorted(:,floor(lb*n_samples^3));
Ae_high=Ae_sorted(:,floor(ub*n_samples^3));

e=squeeze(Endo_simulations(19,:,:));
e_sorted= sort(e,2);
e_low =e_sorted(:,floor(lb*n_samples^3));
e_high=e_sorted(:,floor(ub*n_samples^3));

eg=squeeze(Endo_simulations(20,:,:));
eg_sorted= sort(eg,2);
eg_low =eg_sorted(:,floor(lb*n_samples^3));
eg_high=eg_sorted(:,floor(ub*n_samples^3));

eb=squeeze(Endo_simulations(21,:,:));
eb_sorted= sort(eb,2);
eb_low =eb_sorted(:,floor(lb*n_samples^3));
eb_high=eb_sorted(:,floor(ub*n_samples^3));

pg=squeeze(Endo_simulations(23,:,:));
pg_sorted= sort(pg,2);
pg_low =pg_sorted(:,floor(lb*n_samples^3));
pg_high=pg_sorted(:,floor(ub*n_samples^3));

pb=squeeze(Endo_simulations(24,:,:));
pb_sorted= sort(pb,2);
pb_low =pb_sorted(:,floor(lb*n_samples^3));
pb_high=pb_sorted(:,floor(ub*n_samples^3));


rer=squeeze(Endo_simulations(25,:,:));
rer_sorted= sort(rer,2);
rer_low =rer_sorted(:,floor(lb*n_samples^3));
rer_high=rer_sorted(:,floor(ub*n_samples^3));

n=squeeze(Endo_simulations(26,:,:));
n_sorted= sort(n,2);
n_low =n_sorted(:,floor(lb*n_samples^3));
n_high=n_sorted(:,floor(ub*n_samples^3));

% % lambda c w g k ive sg iveg  r pai spread rk rs ph yh paih nx Ae e eg eb mc pg pb rer n A b
% % chstar qg eb_impo tau d sgp taxb subg ivep muA muAe gov subgh


% shaded bands
T=40;
x = (1:T)';          % column vector
xrow = x.';          % row vector

vars_low  = {eg_low,eb_low,e_low, pb_low,pg_low,pai_low, yh_low, n_low, ...
             Ae_low, sg_low, k_low,c_low, rer_low, nx_low, spread_low};

vars_high = {eg_high,eb_high,e_high, pb_high,pg_high,pai_high, yh_high, n_high, ...
             Ae_high, sg_high, k_high,c_high, rer_high, nx_high, spread_high};

titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Y_H', 'Researchers', ...
    'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread'};

figure;

for i = 1:15

    low  = vars_low{i}(1:T).';   % force row vector
    high = vars_high{i}(1:T).';  % force row vector

    % polygon for the shaded area
    x2 = [xrow fliplr(xrow)];
    y2 = [low fliplr(high)];

    subplot(4,4,i);

    fill(x2, y2, 'b', 'FaceAlpha', 0.2, 'EdgeColor', 'none'); % shaded area
    hold on;

    plot(xrow, low,  'b', 'LineWidth', 1);
    plot(xrow, high, 'b', 'LineWidth', 1);

    title(titles{i});
    grid on; axis tight;
    hold off;
end

clear all

load results_density_xii_phiin_phitaxb

pd=1;

Endo_simulations_perc = Endo_simulations*NaN;
for jj=1:size(Endo_simulations,3)
    Endo_simulations_perc(:,:,jj)=(Endo_simulations(:,:,jj)./Endo_simulations(:,1,jj)-1)*100;
end

if pd==1
    Endo_simulations=Endo_simulations_perc;
end


%construct the 90% interval
lb=0.025;
ub=0.975;
c=squeeze(Endo_simulations(2,:,:));
c_sorted= sort(c,2);
c_low=c_sorted(:,floor(lb*n_samples^3));
c_high=c_sorted(:,floor(ub*n_samples^3));

k=squeeze(Endo_simulations(5,:,:));
k_sorted= sort(k ,2);
k_low =k_sorted(:,floor(lb*n_samples^3));
k_high=k_sorted(:,floor(ub*n_samples^3));

ive=squeeze(Endo_simulations(6,:,:));
ive_sorted= sort(ive,2);
ive_low =ive_sorted(:,floor(lb*n_samples^3));
ive_high=ive_sorted(:,floor(ub*n_samples^3));

sg=squeeze(Endo_simulations(7,:,:));
sg_sorted= sort(sg,2);
sg_low =sg_sorted(:,floor(lb*n_samples^3));
sg_high=sg_sorted(:,floor(ub*n_samples^3));

iveg=squeeze(Endo_simulations(8,:,:));
iveg_sorted= sort(iveg,2);
iveg_low =iveg_sorted(:,floor(lb*n_samples^3));
iveg_high=iveg_sorted(:,floor(ub*n_samples^3));

pai=squeeze(Endo_simulations(10,:,:));
pai_sorted= sort(pai,2);
pai_low =pai_sorted(:,floor(lb*n_samples^3));
pai_high=pai_sorted(:,floor(ub*n_samples^3));


spread=squeeze(Endo_simulations(11,:,:));
spread_sorted= sort(spread,2);
spread_low =spread_sorted(:,floor(lb*n_samples^3));
spread_high=spread_sorted(:,floor(ub*n_samples^3));


yh=squeeze(Endo_simulations(15,:,:));
yh_sorted= sort(yh,2);
yh_low =yh_sorted(:,floor(lb*n_samples^3));
yh_high=yh_sorted(:,floor(ub*n_samples^3));


nx=squeeze(Endo_simulations(17,:,:));
nx_sorted= sort(nx,2);
nx_low =nx_sorted(:,floor(lb*n_samples^3));
nx_high=nx_sorted(:,floor(ub*n_samples^3));

Ae=squeeze(Endo_simulations(18,:,:));
Ae_sorted= sort(Ae,2);
Ae_low =Ae_sorted(:,floor(lb*n_samples^3));
Ae_high=Ae_sorted(:,floor(ub*n_samples^3));

e=squeeze(Endo_simulations(19,:,:));
e_sorted= sort(e,2);
e_low =e_sorted(:,floor(lb*n_samples^3));
e_high=e_sorted(:,floor(ub*n_samples^3));

eg=squeeze(Endo_simulations(20,:,:));
eg_sorted= sort(eg,2);
eg_low =eg_sorted(:,floor(lb*n_samples^3));
eg_high=eg_sorted(:,floor(ub*n_samples^3));

eb=squeeze(Endo_simulations(21,:,:));
eb_sorted= sort(eb,2);
eb_low =eb_sorted(:,floor(lb*n_samples^3));
eb_high=eb_sorted(:,floor(ub*n_samples^3));

pg=squeeze(Endo_simulations(23,:,:));
pg_sorted= sort(pg,2);
pg_low =pg_sorted(:,floor(lb*n_samples^3));
pg_high=pg_sorted(:,floor(ub*n_samples^3));

pb=squeeze(Endo_simulations(24,:,:));
pb_sorted= sort(pb,2);
pb_low =pb_sorted(:,floor(lb*n_samples^3));
pb_high=pb_sorted(:,floor(ub*n_samples^3));


rer=squeeze(Endo_simulations(25,:,:));
rer_sorted= sort(rer,2);
rer_low =rer_sorted(:,floor(lb*n_samples^3));
rer_high=rer_sorted(:,floor(ub*n_samples^3));

n=squeeze(Endo_simulations(26,:,:));
n_sorted= sort(n,2);
n_low =n_sorted(:,floor(lb*n_samples^3));
n_high=n_sorted(:,floor(ub*n_samples^3));

% shaded bands
T=40;
x = (1:T)';          % column vector
xrow = x.';          % row vector

vars_low  = {eg_low,eb_low,e_low, pb_low,pg_low,pai_low, yh_low, n_low, ...
             Ae_low, sg_low, k_low,c_low, rer_low, nx_low, spread_low};

vars_high = {eg_high,eb_high,e_high, pb_high,pg_high,pai_high, yh_high, n_high, ...
             Ae_high, sg_high, k_high,c_high, rer_high, nx_high, spread_high};

titles = {'e^G', 'e^B', 'Total energy', 'Price of e^B', 'Price of e^G', 'Inflation', 'Y_H', 'Researchers', ...
    'Ae', 'Green Capital', 'Capital', 'Consumption', 'RER', 'Net Exports', 'Country Spread'};

figure;

for i = 1:15

    low  = vars_low{i}(1:T).';   % force row vector
    high = vars_high{i}(1:T).';  % force row vector

    % polygon for the shaded area
    x2 = [xrow fliplr(xrow)];
    y2 = [low fliplr(high)];

    subplot(4,4,i);

    fill(x2, y2, 'b', 'FaceAlpha', 0.2, 'EdgeColor', 'none'); % shaded area
    hold on;

    plot(xrow, low,  'b', 'LineWidth', 1);
    plot(xrow, high, 'b', 'LineWidth', 1);

    title(titles{i});
    grid on; axis tight;
    hold off;
end


