% 02_main_simulations/experiments/main.m
% Re-solves every Dynare perfect-foresight transition referenced by the paper's figures.
% Each scenario saves a single .mat file that the figure generators in ../figures/ load.
%
% The experiment index is kept identical to the one encoded in path_EG_E.mod and
% model_energy.mod — each branch in those files checks `experiment==N` to set the
% relevant terminal policy levels. Do not renumber.

clear all; clc; close all;

% -------------------------------------------------------------------------
% Scenario table: experiment number, scenario label, output .mat file, figures it feeds.
% Only scenarios listed here are re-solved. Indices not listed (1, 11-13, 19) are
% historical slots that the current paper does not use.
% -------------------------------------------------------------------------
scenarios = { ...
    2,  'taxb',         'taxb.mat',         'Figures 2, 3, 4 (baseline), A.1-A.3, A.5-A.7'; ...
    3,  'subg',         'subg.mat',         'Figures 7, A.4'; ...
    4,  'gin',          'grinv.mat',        'Figures 7, A.4, A.8'; ...
    5,  'taxb_laxmp',   'taxb_laxmp.mat',   'Figures 4, A.3 (phi_pi = 1.1)'; ...
    6,  'taxb_tmp',     'taxb_tmp.mat',     'Figures 4, A.3 (phi_pi = 3)'; ...
    7,  'taxbkp',       'taxb_kp.mat',      'Figure A.1 (KAPPAP sensitivity)'; ...
    8,  'taxbfin',      'taxb_fin.mat',     'Figure A.1 (phi sensitivity)'; ...
    9,  'taxbxi',       'taxb_xi.mat',      'Figure A.1 (xi sensitivity)'; ...
   10,  'taxbeps',      'taxb_eps.mat',     'Figure A.1 (epsilon sensitivity)'; ...
   14,  'phitaxb',      'taxb_phitaxb.mat', 'Figure A.1 (faster transition)'; ...
   15,  'complem',      'gin_complem.mat',  'Figure A.8 (complementary inputs)'; ...
   16,  'mixs',         'taxb_subg.mat',    'Figure A.4 (tax+subsidy mix)'; ...
   17,  'mixi',         'taxb_gin.mat',     'Figure A.4 (tax+investment mix)'; ...
   18,  'subg3',        'subg3.mat',        'Figure A.7 (400% subsidy)'; ...
   20,  'ginomegag',    'gin_omegag.mat',   'Figure A.8 (Omega variant)'; ...
   21,  'ginmuu',       'gin_muu.mat',      'Figure A.8 (eta variant)'; ...
   22,  'iota120',      'taxb_iota120.mat', 'Figure A.6 (high price rigidity)'; ...
   23,  'ginhigh',      'grinv_high.mat',   'Figure A.7 (public investment 16% GDP)'; ...
   24,  'taxbmod',      'taxb_mod.mat',     'Figures 7, A.4 (moderate carbon tax 5->22.5)'; ...
};

% label array used downstream for variable-name suffixes (size 24 to preserve legacy indexing)
label = cell(1,24);
for k = 1:size(scenarios,1); label{scenarios{k,1}} = scenarios{k,2}; end

% -------------------------------------------------------------------------
% Loop over scheduled scenarios
% -------------------------------------------------------------------------
fprintf('\n=== main.m: re-solving %d perfect-foresight transitions ===\n', size(scenarios,1));
t_all = tic;
for s = 1:size(scenarios,1)
    experiment = scenarios{s,1};
    fprintf('\n--- [%d/%d] experiment %d: %s  ->  %s ---\n', ...
            s, size(scenarios,1), experiment, scenarios{s,2}, scenarios{s,3});

    dynare model_energy;

    % Collect endogenous paths under <var>_<label> suffix
    eval(strcat('c_',        label{experiment},'=c;'));
    eval(strcat('ivep_',     label{experiment},'=ivep;'));
    eval(strcat('eg_',       label{experiment},'=eg;'));
    eval(strcat('eb_',       label{experiment},'=eb;'));
    rat_e  = eg./eb;                  eval(strcat('rat_e_',  label{experiment},'=rat_e;'));
    eval(strcat('pb_',       label{experiment},'=pb;'));
    eval(strcat('pg_',       label{experiment},'=pg;'));
    eval(strcat('pai_',      label{experiment},'=pai;'));
    eval(strcat('paih_',     label{experiment},'=paih;'));
    eval(strcat('yh_',       label{experiment},'=yh;'));
    eval(strcat('n_',        label{experiment},'=n;'));
    eval(strcat('A_',        label{experiment},'=A;'));
    eval(strcat('Ae_',       label{experiment},'=Ae;'));
    eval(strcat('sg_',       label{experiment},'=sg;'));
    eval(strcat('taxb_',     label{experiment},'=taxb;'));
    eval(strcat('R_',        label{experiment},'=r;'));
    eval(strcat('rer_',      label{experiment},'=rer;'));
    eval(strcat('sgp_',      label{experiment},'=sgp;'));
    eval(strcat('nx_',       label{experiment},'=nx;'));
    eval(strcat('ive_',      label{experiment},'=ive;'));
    eval(strcat('k_',        label{experiment},'=k;'));
    eval(strcat('iveg_',     label{experiment},'=iveg;'));
    eval(strcat('subg_',     label{experiment},'=subg;'));
    eval(strcat('subgh_',    label{experiment},'=subgh;'));
    eval(strcat('tau_',      label{experiment},'=tau;'));
    eval(strcat('d_',        label{experiment},'=d;'));
    eval(strcat('spread_',   label{experiment},'=spread;'));
    eval(strcat('b_',        label{experiment},'=b;'));
    rat_eb = eb./e;                   eval(strcat('rat_eb_', label{experiment},'=rat_eb;'));
    pb_pg  = pb./pg;                  eval(strcat('pb_pg_',  label{experiment},'=pb_pg;'));
    eval(strcat('eb_impo_',  label{experiment},'=eb_impo;'));
    eval(strcat('e_',        label{experiment},'=e;'));
    dy     = d./(ph.*yh);             eval(strcat('dy_',     label{experiment},'=dy;'));
    eval(strcat('gov_',      label{experiment},'=gov;'));
    tax_eb_fisc  = TAXB.*pb.*eb./(ph.*yh);     eval(strcat('tax_eb_fisc_',  label{experiment},'=tax_eb_fisc;'));
    d_issu       = g.*d;                       eval(strcat('d_issu_',       label{experiment},'=d_issu;'));
    subg_eg_fisc = subg.*pg.*eg./(ph.*yh);     eval(strcat('subg_eg_fisc_', label{experiment},'=subg_eg_fisc;'));
    ivep_fisc    = ivep./(ph.*yh);             eval(strcat('ivep_fisc_',    label{experiment},'=ivep_fisc;'));
    debt_rep     = d(1:end-1)./pai(2:end).*r(1:end-1);   eval(strcat('debt_rep_', label{experiment},'=debt_rep;'));
    reducteb     = 100*(eb(1,1)-eb(200,1))/eb(1,1);      eval(strcat('reducteb_', label{experiment},'=reducteb;'));

    % Save scenario-specific .mat
    save(scenarios{s, 3});

    clearvars -except experiment label scenarios s t_all
end

fprintf('\n=== Done: %d scenarios re-solved in %.1f min ===\n', size(scenarios,1), toc(t_all)/60);
