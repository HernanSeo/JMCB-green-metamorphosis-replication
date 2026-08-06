clear all
clc
% this exercise keep kappas to the baseline and changes XII, PHIIN PHITAXB
rng(0)       % seeded for reproducibility of this run (paper used unseeded draws)
tic

n_samples = 10;   % number of draws per parameter
a=0.55;
b=0.7;
XII_vec=a + (b - a) * rand(1, n_samples);

a=0.85;
b=1.0;
PHIIN_vec = a + (b - a) * rand(1, n_samples);

a=0.75;
b=0.85;
PHITAXB_vec = a + (b - a) * rand(1, n_samples);

idx=0;
for kk_idx=1:n_samples % XII
    for ksg_idx=1:n_samples % PHII
        for kp_idx=1:n_samples % PHITAXB
            experiment=[kk_idx ksg_idx kp_idx];
            idx=idx+1;
    
            dynare model_energy_density_change_ss.mod

            if oo_.deterministic_simulation.status==1
                eval(strcat('Endo_simulations(:,:,idx)=oo_.endo_simul;'))
            end

            clearvars -except kk_idx ksg_idx kp_idx idx PHIIN_vec XII_vec PHITAXB_vec n_samples Endo_simulations
        end
    end
end

toc

save results_density_xii_phiin_phitaxb

%construct the 95% interval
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

rer=squeeze(Endo_simulations(25,:,:));
rer_sorted= sort(rer,2);
rer_low =rer_sorted(:,floor(lb*n_samples^3));
rer_high=rer_sorted(:,floor(ub*n_samples^3));

% 
% 
T=40;
subplot(4,3,1); plot(c_low(1:T), 'b'); hold on;plot(c_high(1:T), 'b'); hold off;grid on; axis tight; title('c')
subplot(4,3,2); plot(k_low(1:T), 'b'); hold on;plot(k_high(1:T), 'b'); hold off;grid on; axis tight; title('k')
subplot(4,3,3); plot(ive_low(1:T), 'b'); hold on;plot(ive_high(1:T), 'b'); hold off;grid on; axis tight; title('ive')
subplot(4,3,4); plot(sg_low(1:T), 'b'); hold on;plot(sg_high(1:T), 'b'); hold off;grid on; axis tight; title('sg')
subplot(4,3,5); plot(iveg_low(1:T), 'b'); hold on;plot(iveg_high(1:T), 'b'); hold off;grid on; axis tight; title('iveg')
subplot(4,3,6); plot(pai_low(1:T), 'b'); hold on;plot(pai_high(1:T), 'b'); hold off;grid on; axis tight; title('pai')
subplot(4,3,7); plot(spread_low(1:T), 'b'); hold on;plot(spread_high(1:T), 'b'); hold off;grid on; axis tight; title('spread')
subplot(4,3,8); plot(nx_low(1:T), 'b'); hold on;plot(nx_high(1:T), 'b'); hold off;grid on; axis tight; title('nx')
subplot(4,3,9); plot(Ae_low(1:T), 'b'); hold on;plot(Ae_high(1:T), 'b'); hold off;grid on; axis tight; title('Ae')
subplot(4,3,10);plot(e_low(1:T), 'b'); hold on;plot(e_high(1:T), 'b'); hold off;grid on; axis tight; title('e')
subplot(4,3,11);plot(eg_low(1:T), 'b'); hold on;plot(eg_high(1:T), 'b'); hold off;grid on; axis tight; title('eg')
subplot(4,3,12);plot(rer_low(1:T), 'b'); hold on;plot(rer_high(1:T), 'b'); hold off;grid on; axis tight; title('rer')


% shaded bands
x = (1:T)';          % column vector
xrow = x.';          % row vector

vars_low  = {c_low, k_low, ive_low, sg_low, iveg_low, pai_low, ...
             spread_low, nx_low, Ae_low, e_low, eg_low, rer_low};

vars_high = {c_high, k_high, ive_high, sg_high, iveg_high, pai_high, ...
             spread_high, nx_high, Ae_high, e_high, eg_high, rer_high};

titles = {'c','k','ive','sg','iveg','pai','spread','nx','Ae','e','eg','rer'};

figure;

for i = 1:12

    low  = vars_low{i}(1:T).';   % force row vector
    high = vars_high{i}(1:T).';  % force row vector

    % polygon for the shaded area
    x2 = [xrow fliplr(xrow)];
    y2 = [low fliplr(high)];

    subplot(4,3,i);

    fill(x2, y2, 'b', 'FaceAlpha', 0.2, 'EdgeColor', 'none'); % shaded area
    hold on;

    plot(xrow, low,  'b', 'LineWidth', 1);
    plot(xrow, high, 'b', 'LineWidth', 1);

    title(titles{i});
    grid on; axis tight;
    hold off;
end

