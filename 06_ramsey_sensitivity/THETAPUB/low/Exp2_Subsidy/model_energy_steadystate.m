function [ys,params,check] = model_energy_steadystate(ys,exo,M_,options_)
% Computes the steady state of the model with a numerical solver (CMA-ES).
% Inputs: 
%   - ys        [vector] vector of initial values for the steady state of
%                   the endogenous variables
%   - exo       [vector] vector of values for the exogenous variables
%   - M_        [structure] Dynare model structure
%   - options   [structure] Dynare options structure
%
% Output: 
%   - ys        [vector] vector of steady state values for the the endogenous variables
%   - params    [vector] vector of parameter values
%   - check     [scalar] set to 0 if steady state computation worked and to
%                    1 of not (allows to impose restrictions on parameters)

% read out parameters to access them with their name
NumberOfParameters = M_.param_nbr;
for ii = 1:NumberOfParameters
  paramname = M_.param_names{ii};
  eval([ paramname ' = M_.params(' int2str(ii) ');']);
end

NumberOfEndogenousVariables = M_.orig_endo_nbr; %auxiliary variables are set automatically
for ii = 1:NumberOfEndogenousVariables
  varname = M_.endo_names{ii};
  eval([varname '=ys(' int2str(ii) ');']);
end
% initialize indicator
check = 0;


subg=SUBG;

rer = RERBAR;

g=GBAR;

ivep=IVEP;

sgp=ivep/((GBAR-1+DELTAS));

L=LBAR;

pai=PAI;

paih=pai;

PAIH=pai;

pbstar=PBSTAR;

BETAA=PAI/RBAR/g^(-SIGMAA);
r=RBAR;
spread=1/BETAA/g^(-SIGMAA)*PAISTAR/RSTAR;

n=((g^(1-ALPHAA)-1)/B)^(1/PHIIN);

Be=(g^(1-MUU)-1)/(1-n)^PHIIN;

pb=rer*pbstar; 

ph = ((1-CHII*(rer)^(1-THETAA))/(1-CHII))^(1/(1-THETAA));

mc = (EPSILONN2-1)/EPSILONN2*ph;

q=1;

rk=q/BETAA/g^(-SIGMAA)-1+DELTAK;

subgh=SUBGH;
qg=1-subgh;

rs=qg/BETAA*g^(SIGMAA) - qg*(1-DELTAS);


x0 =  0.05;  
xl =  0;
xu =  500;
var0 = abs(x0');
warning 'off'
Insigma             = .01*var0;             % The std deviation in the initial search distributions
sigma               = 2;                    % The step size
opts.SigmaMax       = 5;                    % The maximal value for sigma
opts.LBounds        = xl';                  % Lower bound for PE
opts.UBounds        = xu';                  % Upper bound for PE
opts.MaxIter        = 20000;                % The maximum number of iterations
opts.PopSize        = 10;                   % The population size
opts.VerboseModulo  = 0;                    % display frequency (0: silent)
opts.TolFun         = 1e-20;                % Function tolerance
opts.TolX           = 1e-20;                % Tolerance in the parameters
opts.Plotting       = 'off';                % Display plotting or not
opts.Saving         = 'off';                % Saving results 
opts.SaveFileName   = '';                   % Results are saved to this file
opts.Display        = 0;


extra(1)=rs;
extra(2)=mc;
extra(3)=XII;
extra(4)=ZETAA;
extra(5)=pb;
extra(6)=EPSILONN;
extra(7)=n;
extra(8)=MUU;
extra(9)=OMEGAG;
extra(10)=g;
extra(11)=H;
extra(12)=ALPHAA;
extra(13)=L;
extra(14)=B;
extra(15)=Be;
extra(16)=PHIIN;
extra(17)=subg;
extra(18)=TAXB;
extra(19)=sgp;
extra(20)=THETAPUB;
extra(21)=VAROMEG;
extra(22)=EBAR;


[x, fval] = cmaes_dsge(@obj_func,x0',sigma, Insigma,opts,[extra]);
if fval>1e-6
    warning('Steady state solver: fval = %.6e (tolerance relaxed for batch processing)', fval);
    check = 1;  % Mark as failed
    return;
elseif fval>1e-8
    warning('Steady state solver: fval = %.6e (acceptable for THETAPUB sensitivity)', fval);
    % Continue - this is acceptable for parameter sensitivity analysis
    disp(' SS wrong')
    error('Steady-state solver did not converge (fval = %g).', fval)
end

eg = x(1);

tot_s=(eg/(OMEGAG*L^(1-MUU)))^(1/MUU);

sg=((tot_s^VAROMEG- THETAPUB* sgp^VAROMEG)/((1-THETAPUB)))^(1/VAROMEG);

pg=1/(1+subg)*rs/(OMEGAG*MUU*(((1-THETAPUB)*sg^VAROMEG + THETAPUB* sgp^VAROMEG)^(1/VAROMEG))^(MUU-1)* ((1-THETAPUB)*sg^VAROMEG + THETAPUB* sgp^VAROMEG)^(1/VAROMEG-1)*(1-THETAPUB)*sg^(VAROMEG-1) *LBAR^(1-MUU));

eb = (ZETAA/(1-ZETAA) * pg/((pb+TAXB)))^(1/(1-XII))*eg;

e = EBAR*((1-ZETAA)*eg^XII+ZETAA*eb^XII)^(1/XII);

ratio=eb/e;

Ae=(g^(ALPHAA-MUU)*B/Be*(n/(1-n))^(PHIIN-1)*(g*H^(1-ALPHAA))^((EPSILONN-1)/EPSILONN)*(1-BETAA*g^(MUU-SIGMAA)*(1+Be*(1-n)^PHIIN))/(1-BETAA*g^(ALPHAA-SIGMAA)*(1+B*n^PHIIN)))^(EPSILONN/(EPSILONN-1))*1/e;

yh = ((g*H^(1-ALPHAA))^((EPSILONN-1)/EPSILONN)+(Ae*e)^((EPSILONN-1)/EPSILONN))^(EPSILONN/(EPSILONN-1));


y=ph*yh;

gov=GY*y;
GOV=gov;

taxb=TAXB;

iveg=sg*(GBAR-1+DELTAS);

d=(TAU-gov-(ivep+subg*pg*eg+subgh*iveg-taxb*eb))/(-g+r/pai-PHITAU);
DY=d/y;
tau=TAU+PHITAU*d;
k = mc/rk*yh^(1/EPSILONN)*(g *(H)^(1-ALPHAA))^(-1/EPSILONN)*ALPHAA*g *(H)^(1-ALPHAA);

A=g*k^(-ALPHAA);

w=rk*k/H*(1-ALPHAA)/ALPHAA;

ive=g*k-(1-DELTAK)*k;

YBAR=yh;
nxy =NXY; 

nx = nxy*yh*ph;

eb_impo=eb-EBPROD*eb;

c = ph*yh -(gov + ive + iveg + ivep + KAPPAP/2*(paih-PAIH)^2*ph*yh + nx + pb * eb_impo);

lambda=c^(-SIGMAA);

b=nx/(rer*g-rer/(PAISTAR) * RSTAR * spread);
muA=mc*(yh/(A*k^ALPHAA*H^(1-ALPHAA)))^(1/EPSILONN)*k^ALPHAA*H^(1-ALPHAA)*(1-BETAA*g^(ALPHAA-SIGMAA)*(1+B*n^PHIIN))^(-1);

muAe=mc*(yh/(Ae*e))^(1/EPSILONN)*e*(1-BETAA*g^(MUU-SIGMAA)*(1+Be*(1-n)^PHIIN))^(-1);

PHIA=(-log(spread/SPREAD))*PAISTAR*YBAR/(rer*b);

chstar=yh-(1-CHII)*ph^(-THETAA)*(c+ive+iveg+ivep)-gov;

YSTAR=chstar/(CHII2*(ph/rer)^(-THETAA2));


DBAR=d;
eg_e=eg/e;

eb_e=eb/e;

omegag=OMEGAG;

iT_y = ((ive+iveg+ivep)/(yh*ph));

iG_y = ((iveg+ivep)/(yh*ph));

c_y  = (c/(yh*ph));

nxy = nx/(yh*ph);

eg_e = (eg/e);

eb_e =(eb/e);

gy= g;

g_y = (GOV/y);

dy = d/(ph*yh);

eb_impo_eb =(eb_impo/eb);

iveg_y=iveg/y;

eb_eg_e   = eb/e+eg/e;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
params=NaN(NumberOfParameters,1);
for iter = 1:length(M_.params) %update parameters set in the file
  eval([ 'params(' num2str(iter) ') = ' M_.param_names{iter} ';' ])
end

NumberOfEndogenousVariables = M_.orig_endo_nbr; %auxiliary variables are set automatically
for ii = 1:NumberOfEndogenousVariables
  varname = M_.endo_names{ii};
  eval(['ys(' int2str(ii) ') = ' varname ';']);
end
