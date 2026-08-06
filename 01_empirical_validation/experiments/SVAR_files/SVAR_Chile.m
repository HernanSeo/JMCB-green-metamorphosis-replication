%%%%% FINAL CODE
warning off; clear all; close all;

%% SVARs
data = xlsread('Chile.xlsx'); % CHILshort.xlsx for shorter data
titlesIR = {'Oil price',  'GDP',  'Brown energy','Green energy','Inflation'};
DD = data(14:end,1:5);% DD= data(:,1:5);%  no detrening 
aa=DD;
  oil = aa(:,1); % exogenous price of oil
  GDP = aa(:,2); % log real GDP per capita
  brown = aa(:,3); % brown energy consumption
  green = aa(:,4); % green energy consumption
 inf = aa(:,5); % inflation

%%log quadtartic trend
trend = (1:length(GDP))';
trend2 = trend.^2;
X = ones(length(trend),1);
Y = [X, trend, trend2];
Y = [X, trend];
% OLS residuals in base MATLAB (identical to regress()'s third output,
% without requiring the Statistics Toolbox)
gdp = GDP   - Y*(Y\GDP);
eb  = brown - Y*(Y\brown);
eg  = green - Y*(Y\green);
pii = inf   - Y*(Y\inf);


nv = size(DD,2); %counts the second dimension of DD matrix (number of columns) that here equals the number of variables
tm = size(DD,1); %counts the first dimension (number of rows) that here equals the number of periods
v_share = zeros(1,nv); %matrix of 0 with one row and nv columns, to store variance shares
var_svar_ex = zeros(nv,1); %matrix of 0 with nv rows and 1 column, to store variances
var_svar = zeros(nv,1); %matrix of 0 with nv rows and 1 column, to store variances
sigx = zeros(nv,nv,1); %tridimensional matrix of 0, to store covariances
ssigx = zeros(nv,nv,1);
R2 = zeros(nv,1); %vector with nv rows and 1 column, to store R-squared values
U = cell(0); %empty cell, to store residuals
R = ones(nv); 
R(1,2:end) = 0; % imposing zero restrictions, zeros from the row 1 column 2 till the end for exogeneity
R(2,3:end) = 0;

y0 = zeros(1,nv); 
T = 40; %number of periods that are going to be forecasted in the IRs
d = DD;
y0 = d;

%% Variance decomposition
[hx(:,:,1),PI(:,:,1),R2(:,1),A(:,:,1),B(:,:,1),stdu(:,1),U{1}] = svar_estim(DD,R,0);
[~,vdx0]=variance_decomposition(eye(nv),hx(:,:,1),PI(:,:,1));
clear hx PI R2 A B stdu U{1} 


%% IRFs

[hx,PI,R2,A,B,stdu,u] = svar_estim(DD,R,0);
for i = 1:nv
    x0 = PI(:,i)/PI(i,i);
    x = ir(eye(nv),hx(:,:,1),x0,T);
    IR(:,:,i) = x(:,1:nv); 
end

B = 1000;
err = u*inv(eye(nv)-A)'; % This is the error we resample
rng(0,'twister'); % seed the bootstrap so the confidence bands are exactly reproducible

xhat = zeros(tm,nv);
xhat(1,:) = DD(1,:);
for t = 2:tm
    xhat(t,:)= DD(t-1,:)*hx'; 
end

for b = 1:B   
    xhatb = zeros(tm,nv);
    xhatb(1,:) = DD(1,:);   
    for t = 2:tm
        xhatb(t,:)= xhatb(t-1,:)*hx' + err(randi(size(err,1)),:); % base-MATLAB row resampling (was datasample)
    end 
    
    [nhx(:,:,1),nPI(:,:,1),nR2(:,1),nA(:,:,1),nB(:,:,1),nstdu(:,1),nU{1}] = svar_estim(xhatb,R,0);
    
    for i = 1:nv
        nx0 = nPI(:,i)/nPI(i,i);
        nx = ir(eye(nv),nhx,nx0,T);
        nIR(:,:,i,b) = nx(:,1:nv); 
    end
end

ub = prctile_local(nIR,95, 4); % 95% ub
ub2 = prctile_local(nIR,84, 4); % 68% ub
lb = prctile_local(nIR, 5, 4); % 95% lb
lb2 = prctile_local(nIR, 16, 4); % 68% lb
med = prctile_local(nIR, 50, 4);

T = size(IR,1);
t=(0:T-1)';
h = fix(nv/3);
for i = 1:1
    figure(i)
    for k = 1:nv
        subplot(h,5,k)
        plot(t,IR(:,k,i),'Color',[0 1 1]);
        hold on
        plot(t,IR(:,k,i)*0,'Color','k');
        hold on
        hold on
        plot(t,lb(:,k,i),t,ub(:,k,i),'Color','r');
        hold on
        plot(t,lb2(:,k,i),t,ub2(:,k,i),'Color','b');
        hold off
        title(titlesIR(k),'fontsize',18)
        xlabel('quarters after the shock')
        ylabel('% dev. from trend') 
    end
end

for i = 1:1
    figure(i)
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
        xlabel('quarters after the shock')
        ylabel('% dev. from trend')
    end
end