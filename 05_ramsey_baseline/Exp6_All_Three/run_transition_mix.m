function out = run_transition_mix(theta)
% Runs the deterministic transition for a candidate policy mix (all three instruments).
% theta(1) = terminal carbon tax TAXB_TERM
% theta(2) = persistence/speed parameter PHITAXB_OPT
% theta(3) = terminal subsidy level SUBG_TERM
% theta(4) = persistence/speed parameter PHISUBG_OPT
% theta(5) = terminal investment level IVEP_TERM
% theta(6) = persistence/speed parameter PHIIVEP_OPT

    out = struct();
    out.success = false;

    % Decision variables
    TAXB_TERM   = theta(1);
    PHITAXB_OPT = theta(2);
    SUBG_TERM   = theta(3);
    PHISUBG_OPT = theta(4);
    IVEP_TERM   = theta(5);
    PHIIVEP_OPT = theta(6);

    % Make them visible to Dynare .mod/.mod-includes
    % Use experiment 2 but override all instruments
    assignin('base','experiment',2);
    assignin('base','TAXB_TERM',TAXB_TERM);
    assignin('base','PHITAXB_OPT',PHITAXB_OPT);
    assignin('base','SUBG_TERM',SUBG_TERM);
    assignin('base','PHISUBG_OPT',PHISUBG_OPT);
    assignin('base','IVEP_TERM',IVEP_TERM);
    assignin('base','PHIIVEP_OPT',PHIIVEP_OPT);

    try
        % Run Dynare
        dynare model_energy noclearall nolog;

        % Pull results from base workspace
        oo_ = evalin('base','oo_');
        M_  = evalin('base','M_');

        % Indexing helper
        idx_eb = strmatch('eb', M_.endo_names, 'exact');
        idx_c  = strmatch('c',  M_.endo_names, 'exact');

        sim = oo_.endo_simul;

        t0_col  = 1;
        t15_col = 16;

        eb0  = sim(idx_eb, t0_col);
        eb15 = sim(idx_eb, t15_col);

        % Welfare
        idx_beta = strmatch('BETAA', M_.param_names, 'exact');
        beta = M_.params(idx_beta);

        c_path = sim(idx_c, :);
        if any(c_path <= 0) || any(~isfinite(c_path))
            out.success = false;
            return;
        end

        T = length(c_path) - 1;
        disc = beta.^(0:T);
        welfare = sum(disc .* log(c_path));

        out.success = true;
        out.welfare = welfare;
        out.eb0 = eb0;
        out.eb15 = eb15;

    catch ME
        out.success = false;
        out.error = ME.message;
    end
end
