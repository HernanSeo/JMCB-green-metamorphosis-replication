clc;
close all;

var 
lambda c w g k ive sg iveg  r pai spread rk rs ph yh paih nx Ae e eg eb mc pg pb rer n A b
       chstar qg eb_impo tau d sgp taxb subg ivep muA muAe gov subgh pbstar;

varexo e_pbstar;

parameters 
SIGMAA THETAA DELTAK DELTAS BETAA KAPPAP PAIH ALPHAA EPSILONN ZETAA XII OMEGAG MUU LBAR RBAR RHOR PAI PHIPAI YBAR PHIY  SUBG
TAU PHITAU DBAR CHII PHIA PAISTAR THETAA2 YSTAR PBSTAR RERBAR GBAR EPSILONN2 KAPPAK RSTAR B Be PHIIN CHII2 H 
KAPPASG EBPROD TAXB  IVEP GOV THETAPUB VAROMEG NXY PHISUBG PHITAXB SPREAD PHIIVEP GOVY DY EBAR PHIGOV GY SUBGH PHISUBGH;


SIGMAA    = 1;      % standard, log utility, assumption
DELTAK    = 0.1;   % standard
DELTAS    = 0.1;   % standard
ALPHAA    = 0.26;   % standard
EPSILONN2 = 10;     % standard

THETAA    = 0.85;   % justiniano preston
THETAA2   = THETAA;
CHII      = 0.24;   % justiniano preston

PAISTAR = 1;        % normalization
RERBAR  = 1;        % normalization
H       = 1;        % normalization
CHII2   = 1;        % normalization
PBSTAR  = 1;        % normalization

NXY     = 0.0122;   % data Chile
GBAR    = 1.025;    % data Chile
RSTAR   = 1.03;     % data
PAI     = 1.04;     % data Chile... average inflation annual level post 1994
SPREAD  = 1;        % Only used for counterfactual w/o FF
RBAR    = 1.08;     % data Chile

EBPROD  = 0.5;      % It is the ratio of domestically produced/total consumption
XII       = 0.67;    % papageorgiou et al 2015

ZETAA = 0.3;

% From calibration
xx0=[0.25    0.04    0.0223    2.522];  % jointly calibrated; see 00_calibration/


EPSILONN  = xx0(1);
OMEGAG    = xx0(2);
B         = xx0(3);
EBAR      = xx0(4);

MUU     = 0.33; % helps to jointly determine eg/e and iveg/y
LBAR    = 1;
PHIIN     = 0.92; % hassler, krusell and olovsson (2021)

KAPPAP    = 19; 
KAPPAK    = -1.5; KAPPASG   = -1.5; % fiscal policies
TAXB     = 0.05; 
SUBG     = 0.0;
IVEP     = 0.001; 
GY       = 0.2;
TAU      = GY-0.05;

PHISUBG = 0.8;
PHITAXB = 0.8;
PHIIVEP = 0.05;

PHITAU   = 0.15;
PHIGOV   = 0.9;
THETAPUB = 1-0.56; % shares for public and private k in Papageorgiou
VAROMEG  = 0.66; 

% monetary policy (justiniano preston)
RHOR      = 0.75;   % Taylor-rule smoothing
PHIPAI    = 1.25;
PHIY      = 0.25;

SUBGH=0;
PHISUBGH=0.8;

experiment=0;
if experiment==5
    PHIPAI = 1.1;
elseif experiment==6
    PHIPAI = 3;

elseif experiment==7
    KAPPAP = 1.5;
elseif experiment==8
    PHIIN = 0.7; % sensitivity: lower returns to scale in research
elseif experiment==9
    XII = 0.4;
elseif experiment==10
    EPSILONN = 0.02;

elseif experiment==11 %No financial frictions
SPREAD = 1.00821;
elseif experiment==12 % Flexible prices
KAPPAP=KAPPAP/100;
% exporter
elseif experiment==13
    EBPROD=1.2;
% speed of the transition
elseif experiment==14
    PHITAXB = 0.5;
elseif experiment==15
    VAROMEG = -0.1;

elseif experiment==20
    OMEGAG = 0.1;
elseif experiment==21
    MUU = 0.5;
end

model;
    #kadj=KAPPAK/2*(k/k(-1)*g-GBAR)^2;
    #kadjp=KAPPAK*(k/k(-1)*g-GBAR);
    #kadj_prime=KAPPAK/2*(k(+1)/k*g(+1)-GBAR)^2;
    #kadjp_prime=KAPPAK*(k(+1)/k*g(+1)-GBAR);

    #sadjg=KAPPASG/2*(sg/sg(-1)*g-GBAR)^2;
    #sadjgp=KAPPASG*(sg/sg(-1)*g-GBAR);
    #sadjg_prime=KAPPASG/2*(sg(+1)/sg*g(+1)-GBAR)^2;
    #sadjgp_prime=KAPPASG*(sg(+1)/sg*g(+1)-GBAR);

    % Household
    % f(1): foc wrt c
    lambda=(c)^(-SIGMAA);

    % f(2): LOM k
    g*k=(1-DELTAK)*k(-1)+ive+kadj*k(-1);

    % f(3): foc wrt debt
    lambda=BETAA*g^(-SIGMAA)*lambda(+1)*r/pai(+1);

    % f(4): foc wrt debt foreign
    lambda=BETAA*g^(-SIGMAA)*lambda(+1)*RSTAR/PAISTAR * rer(+1)/rer * spread(+1);

    % f(5): foc wrt k
    lambda*(1-kadjp)=BETAA*g^(-SIGMAA)*lambda(+1)*(rk(+1)+((1-DELTAK)-kadjp_prime*k(+1)/k*g(+1)+kadj_prime));

    % f(6): LOM sg
    g*sg=(1-DELTAS)*sg(-1)+sg(-1)*sadjg+iveg;

    % f(7): foc wrt sg
    lambda*qg*(1-sadjgp)=BETAA*g^(-SIGMAA)*lambda(+1)*(rs(+1)+qg(+1)*(1-DELTAS-sadjgp_prime*sg(+1)/sg*g(+1)+sadjg_prime));

    % f(8): foc iveg
    qg=1-subgh;
 % f(9): household's budget constraint
    ph*yh = ph*gov + c + ive + iveg + ivep + KAPPAP/2*(paih-PAIH)^2*ph*yh + nx + pb*eb_impo;

    %Intermediate producer
    % f (10): production of home goods
    yh=((A*(k(-1))^ALPHAA*H^(1-ALPHAA))^((EPSILONN-1)/EPSILONN)+(Ae*e)^((EPSILONN-1)/EPSILONN))^(EPSILONN/(EPSILONN-1));

    % f(11): energy aggregator
    e=EBAR*((1-ZETAA)* eg^(XII)+ ZETAA* eb^(XII))^(1/XII);

    % f(12): foc wrt k
    rk = mc*yh^(1/EPSILONN)*(A*k(-1)^ALPHAA*(H)^(1-ALPHAA))^(-1/EPSILONN)*ALPHAA*A*k(-1)^(ALPHAA-1)*(H)^(1-ALPHAA);

    % f(13): foc wrt H
    w = mc*yh^(1/EPSILONN)*(A*k(-1)^ALPHAA*(H)^(1-ALPHAA))^(-1/EPSILONN)*(1-ALPHAA)*A*k(-1)^ALPHAA*(H)^(-ALPHAA);

    % f(14): foc wrt eg
    pg = mc*yh^(1/EPSILONN)*(Ae*e)^(-1/EPSILONN)*Ae*(1-ZETAA)*(e/eg)^(1-XII);

    % f(15): foc wrt eb
    (pb+taxb) = mc*yh^(1/EPSILONN)*(Ae*e)^(-1/EPSILONN)*Ae*ZETAA*(e/eb)^(1-XII);

    % f(16) Phillips curve
    paih*(paih-PAIH)=BETAA*(lambda(+1) * g^(-SIGMAA)/lambda * paih(+1)^2 * (paih(+1) - PAIH)*yh(+1)/yh*g)+EPSILONN2/KAPPAP *(mc/ph-(EPSILONN2-1)/EPSILONN2);

    % f(17) Production
    eg=OMEGAG*(((1-THETAPUB)*sg(-1)^VAROMEG + THETAPUB* sgp(-1)^VAROMEG)^(1/VAROMEG))^(MUU)*LBAR^(1-MUU);

    % f(18) stock
    OMEGAG*MUU*(((1-THETAPUB)*sg(-1)^VAROMEG + THETAPUB* sgp(-1)^VAROMEG)^(1/VAROMEG))^(MUU-1)* ((1-THETAPUB)*sg(-1)^VAROMEG + THETAPUB* sgp(-1)^VAROMEG)^(1/VAROMEG-1)*(1-THETAPUB)*sg(-1)^(VAROMEG-1) *LBAR^(1-MUU)=rs/(pg*(1+subg));

    % f(19) Production
    pb=rer*pbstar;

    % f(20): Taylor rule
    r/RBAR=(r(-1)/RBAR)^RHOR*((pai/PAI)^(PHIPAI)*(yh/YBAR)^PHIY )^(1-RHOR);

    % f(21): inflation
    1 = ((1-CHII)*(ph)^(1-THETAA)+CHII*(rer)^(1-THETAA))^(1/(1-THETAA));

    % f(22): net exports
    nx= rer*g*b-rer*b(-1)/(PAISTAR) * RSTAR * spread;

    % f(23): spread
    spread=exp(-PHIA*rer(-1)*b(-1)/(PAISTAR*YBAR))*SPREAD;

    % f(24) Definition domestic inflation
    paih=ph/ph(-1)*pai;

    % f(25): Domestic product
    yh=(1-CHII)*ph^(-THETAA)*(c+ive+iveg+ivep) +gov + chstar;

    % f(26): External demand for our goods
    chstar=CHII2*(ph/rer)^(-THETAA2)*YSTAR;

    % f(27): Growth
    Ae/Ae(-1) * g(-1)^(1-MUU) = 1+Be*(1-n)^PHIIN;

    % f(28): Growth
    A/A(-1) * g(-1)^(1-ALPHAA) = 1+B*n^PHIIN;

    % f(29): foc n 
    muA*g(-1)^ALPHAA*B*n^(PHIIN-1)*A(-1)=muAe*Be*(1-n)^(PHIIN-1)*g(-1)^MUU*Ae(-1);

    % f(30): growth rate of the economy
    g = A * k(-1)^(ALPHAA);

    % f(31): MCC brown energy
    eb_impo=eb-EBPROD*eb;

    % f(32): government budget constraint
   tau+taxb*eb+g*d=ph*gov+subg*pg*eg+subgh*iveg+d(-1)/pai*r(-1)+ivep;
    

    % f(33): public investment, constant
    ivep=(1-PHIIVEP)*IVEP+PHIIVEP*ivep(-1);

    % f(34): LOM public capital
    sgp*g=(1-DELTAS)*sgp(-1)+ivep+KAPPASG/2*(sgp/sgp(-1)*g-(GBAR))^2*sgp(-1);

    % f(35): TAU
   tau=TAU+PHITAU*d(-1);
   
 % f(36)
    taxb=(1-PHITAXB)*TAXB+PHITAXB*taxb(-1);

    % f(37)
    subg=(1-PHISUBG)*SUBG+PHISUBG*subg(-1);

    % f(38) FOC A
    muA = BETAA* lambda(+1)/lambda*g^(-SIGMAA)*(1+B*n(+1)^PHIIN)*muA(+1)*g^ALPHAA+mc*yh^(1/EPSILONN)*(A*k(-1)^ALPHAA*H^(1-ALPHAA))^(-1/EPSILONN)*k(-1)^ALPHAA*H^(1-ALPHAA);

    % f(39) FOC Ae
    muAe = BETAA* lambda(+1)/lambda*g^(-SIGMAA)*(1+Be*(1-n(+1))^PHIIN)*muAe(+1)*g^MUU+mc*yh^(1/EPSILONN)*Ae^(-1/EPSILONN)*e^((EPSILONN-1)/EPSILONN);

    % f(40) Gov
    
     gov = (1-PHIGOV)*GOV + PHIGOV * gov(-1);
   % f(41)
    subgh=(1-PHISUBGH)*SUBGH+PHISUBGH*subgh(-1);

    pbstar=(1-0.85)*PBSTAR + 0.85*pbstar(-1) + e_pbstar;
end;


steady;
start = oo_.steady_state;

% 2. Definir el shock transitorio
shocks;
  var e_pbstar; % Variable exógena
  periods 1; % El shock ocurre en el período 5
  values 0.01; % El valor del shock es 0.05 en t=5
end;

perfect_foresight_setup(periods=200);

perfect_foresight_solver(maxit=100,tolx=1e-11,tolf=1e-11);

