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
    A       = start(26);
    b       = start(27);
    chstar  = start(28);
    qg      = start(29);
    eb_impo = start(30);
    tau     = start(31);
    d       = start(32);
    sgp     = start(33);
    taxb    = start(34);
    subg    = start(35);
    ivep    = start(36);
    gov     = start(37);
    subgh   = start(38);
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
else % for all the other experiments
    TAXB    = start(34)*12;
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
    A       = stop(26);
    b       = stop(27);
    chstar  = stop(28);
    qg      = stop(29);
    eb_impo = stop(30);
    tau     = stop(31);
    d       = stop(32);
    sgp     = stop(33);
    taxb    = stop(34);
    subg    = stop(35);
    ivep    = stop(36);
    gov     = stop(37);
    subgh   = start(38);
end;

steady;

