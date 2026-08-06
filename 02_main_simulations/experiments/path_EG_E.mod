start = oo_.steady_state;


initval;
    lambda  = start(1);
    c       = start(2);
    w       = start(3);
    g       = start(4);
    k       = start(5);
    ive     = start(6);
    sg      = start(7);
    iveg    = start(8);
    r       = start(9);
    pai     = start(10);
    spread  = start(11);
    rk      = start(12);
    rs      = start(13);
    ph      = start(14);
    yh      = start(15);
    paih    = start(16);
    nx      = start(17);
    Ae      = start(18);
    e       = start(19);
    eg      = start(20);
    eb      = start(21);
    mc      = start(22);
    pg      = start(23);
    pb      = start(24);
    rer     = start(25);
    n       = start(26);
    A       = start(27);
    b       = start(28);
    chstar  = start(29);
    qg      = start(30);
    eb_impo = start(31);
    tau     = start(32);
    d       = start(33);
    sgp     = start(34);
    taxb    = start(35);
    subg    = start(36);
    ivep    = start(37);
    muA     = start(38);
    muAe    = start(39);
    gov     = start(40);
    subgh   = start(41);
end;

if experiment==3
    % subsidy induced transition
SUBG    = start(36)+1; 
elseif experiment==4
    % Public investment in green capital
IVEP=start(37)+0.035;

elseif experiment==18
    % subsidy induced transition
     SUBG    = start(36)+4; 
elseif experiment==19
    % subsidy induced transition
     SUBGH    = start(41)+0.5;
elseif experiment==15
    % public invesment induced transition, complements

IVEP=start(37)+0.035;
elseif experiment==16
    % tax induced transition
      TAXB    = start(35)*9;
      SUBG    = start(36)+0.6; 
elseif experiment==17
    % tax induced transition
TAXB    = start(35)*9;
IVEP    = start(37)+0.024;
elseif experiment==20
    IVEP=start(37)+0.035;
elseif experiment==21
    IVEP=start(37)+0.035;
elseif experiment==22
    % high-price-rigidity variant with baseline tax transition (figure_iota120.pdf)
    TAXB    = start(35)*12;
elseif experiment==23
    % Figure A.7 extreme public-green-investment calibration.
    % +0.15 produces a 45% brown-energy reduction to match the baseline carbon-tax scenario.
    IVEP = start(37)+0.15;

elseif experiment==24
    % moderate carbon tax (5 -> 22.5) used for the 3-way policy comparison in Figure 7
    TAXB    = start(35)*4.5;

else % for all the other experiments
    TAXB    = start(35)*12;
end

stop  = oo_.steady_state;

endval;
    lambda  = stop(1);
    c       = stop(2);
    w       = stop(3);
    g       = stop(4);
    k       = stop(5);
    ive     = stop(6);
    sg      = stop(7);
    iveg    = stop(8);
    r       = stop(9);
    pai     = stop(10);
    spread  = stop(11);
    rk      = stop(12);
    rs      = stop(13);
    ph      = stop(14);
    yh      = stop(15);
    paih    = stop(16);
    nx      = stop(17);
    Ae      = stop(18);
    e       = stop(19);
    eg      = stop(20);
    eb      = stop(21);
    mc      = stop(22);
    pg      = stop(23);
    pb      = stop(24);
    rer     = stop(25);
    n       = stop(26);
    A       = stop(27);
    b       = stop(28);
    chstar  = stop(29);
    qg      = stop(30);
    eb_impo = stop(31);
    tau     = stop(32);
    d       = stop(33);
    sgp     = stop(34);
    taxb    = stop(35);
    subg    = stop(36);
    ivep    = stop(37);
    muA     = stop(38);
    muAe    = stop(39);
    gov     = stop(40);
    subgh   = stop(41);
end;

steady;

