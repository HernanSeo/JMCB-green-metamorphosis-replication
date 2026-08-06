function out = run_transition_ginv(theta)
% Runs the deterministic transition for a candidate government investment policy.
% theta(1) = terminal gov investment level IVEP_TERM
% theta(2) = persistence/speed parameter PHIIVEP_OPT

    out = struct();
    out.success = false;

    % Decision variables
    IVEP_TERM   = theta(1);
    PHIIVEP_OPT = theta(2);

    % Make them visible to Dynare .mod/.mod-includes
    assignin('base','experiment',4);          % gov investment experiment
    assignin('base','IVEP_TERM',IVEP_TERM);   % terminal gov investment
    assignin('base','PHIIVEP_OPT',PHIIVEP_OPT);

    try
        % Run Dynare. Use noclearall so we keep variables in workspace between runs.
        dynare model_energy noclearall nolog;

        % Pull results from base workspace
        oo_ = evalin('base','oo_');
        M_  = evalin('base','M_');

        % Indexing helper
        idx_eb = strmatch('eb', M_.endo_names, 'exact');
        idx_c  = strmatch('c',  M_.endo_names, 'exact');

        sim = oo_.endo_simul;  % (nvar) x (T+1)

        % Time indexing:
        % Column 1 = t=0 (initial steady state)
        % Column 16 = t=15 (15 years later) IF model is annual.
        t0_col  = 1;
        t15_col = 16;

        eb0  = sim(idx_eb, t0_col);
        eb15 = sim(idx_eb, t15_col);

        % Welfare: discounted sum of log(c) (SIGMAA=1 baseline)
        % Use Dynare parameter BETAA from M_.params
        idx_beta = strmatch('BETAA', M_.param_names, 'exact');
        beta = M_.params(idx_beta);

        c_path = sim(idx_c, :);
        if any(c_path <= 0) || any(~isfinite(c_path))
            out.success = false;
            return;
        end

        T = length(c_path) - 1;  % because includes t=0
        disc = beta.^(0:T);
        welfare = sum(disc .* log(c_path));

        out.success = true;
        out.welfare = welfare;
        out.eb0 = eb0;
        out.eb15 = eb15;

    catch ME
        % Dynare or solver failed (non-convergence, bad steady state, etc.)
        out.success = false;
        out.error = ME.message;
    end
end
