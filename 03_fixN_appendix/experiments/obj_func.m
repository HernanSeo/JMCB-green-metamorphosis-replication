function e_val = obj_func(x, extra)

eg=x;

rs       = extra(1);
mc       = extra(2);
XII      = extra(3);
ZETAA    = extra(4);
pb       = extra(5);
EPSILONN = extra(6);
n        = extra(7);
MUU      = extra(8);
OMEGAG   = extra(9);
g        = extra(10);
h        = extra(11);
ALPHAA   = extra(12);
L        = extra(13);
B        = extra(14);
Be       = extra(15);
PHIIN    = extra(16);
subg     = extra(17);
TAXB     = extra(18);
sgp      = extra(19);
THETAPUB = extra(20);
VAROMEG  = extra(21);
EBAR     = extra(22);




tot_s=(eg/(OMEGAG*L^(1-MUU)))^(1/MUU);
sg=((tot_s^VAROMEG- THETAPUB* sgp^VAROMEG)/((1-THETAPUB)))^(1/VAROMEG);
pg=1/(1+subg)*rs/(OMEGAG*MUU*(((1-THETAPUB)*sg^VAROMEG + THETAPUB* sgp^VAROMEG)^(1/VAROMEG))^(MUU-1)* ((1-THETAPUB)*sg^VAROMEG + THETAPUB* sgp^VAROMEG)^(1/VAROMEG-1)*(1-THETAPUB)*sg^(VAROMEG-1) *L^(1-MUU));

eb = (ZETAA/(1-ZETAA) * pg/(pb*(1+TAXB)))^(1/(1-XII))*eg;
e = EBAR*((1-ZETAA)*eg^XII+ZETAA*eb^XII)^(1/XII);
Ae=((h^(1-ALPHAA))^((EPSILONN-1)/EPSILONN)* g^((EPSILONN-1)/EPSILONN)* g^(ALPHAA-1)*B*PHIIN*n^(PHIIN-1)/(e^((EPSILONN-1)/EPSILONN)*g^(MUU-1)*Be*PHIIN*(1-n)^(PHIIN-1)))^(1/((EPSILONN-1)/EPSILONN));
yh = ((g*h^(1-ALPHAA))^((EPSILONN-1)/EPSILONN)+(Ae*e)^((EPSILONN-1)/EPSILONN))^(EPSILONN/(EPSILONN-1));


e_val=abs(-pg+mc*yh^(1/EPSILONN)*(Ae*e)^(-1/EPSILONN)*Ae*(1-ZETAA)*(e/eg)^(1-XII));



