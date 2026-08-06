% Multi-start verification of the Ramsey optima: scenarios 2-6, 3 starts each.
% Each set of starting points spans the feasible rectangle from different
% directions, so convergence to the same optimum is not an artifact of the
% starting point.

ms_root = fullfile(fileparts(mfilename('fullpath')), '..');

% ------------------------------------------------------------------
% Experiment definitions  -- 3 starts per scenario
% Reported (paper) optimum listed for each.
% ------------------------------------------------------------------
ms_experiments = { ...
% Exp2: Subsidy-Only (2D)  -- reported: [3.736, 0.002], welfare -51.605
    'Exp2_Subsidy',  @ramsey_subsidy_objective,  @ramsey_subsidy_constraint,  @run_transition_subsidy, ...
        [0.00, 0.00],  [10.00, 0.99], ...
        [1.0 0.80; 6.0 0.10; 2.0 0.30]; ...
% Exp3: Investment-Only (2D)  -- reported: [0.150, 0.000], welfare -60.630
    'Exp3_Investment', @ramsey_ginv_objective, @ramsey_ginv_constraint, @run_transition_ginv, ...
        [0.00, 0.00],  [0.20, 0.99], ...
        [0.05 0.80; 0.18 0.10; 0.08 0.30]; ...
% Exp4: Tax+Subsidy (4D)  -- reported: [0.599, 0.720, 0.000, 0.483], welfare -41.929
    'Exp4_Tax_Subsidy', @ramsey_mix_objective, @ramsey_mix_constraint, @run_transition_mix, ...
        [0.05, 0.00, 0.00, 0.00],  [1.00, 0.99, 6.00, 0.99], ...
        [0.30 0.30 3.0 0.50; 0.80 0.90 1.0 0.10; 0.40 0.70 2.0 0.30]; ...
% Exp5: Tax+Investment (4D) -- reported: [0.585, 0.717, 0.002, 0.000], welfare -41.907
    'Exp5_Tax_Investment', @ramsey_mix_objective, @ramsey_mix_constraint, @run_transition_mix, ...
        [0.05, 0.00, 0.00, 0.00],  [1.00, 0.99, 0.20, 0.99], ...
        [0.30 0.30 0.05 0.30; 0.80 0.90 0.15 0.50; 0.40 0.70 0.002 0.05]; ...
% Exp6: All Three (6D) -- reported: [0.585, 0.716, 0.000, 0.000, 0.002, 0.005], welfare -41.907
    'Exp6_All_Three', @ramsey_mix_objective, @ramsey_mix_constraint, @run_transition_mix, ...
        [0.05, 0.00, 0.00, 0.00, 0.00, 0.00],  [1.00, 0.99, 6.00, 0.99, 0.20, 0.99], ...
        [0.30 0.30 2.0 0.50 0.05 0.30; ...
         0.80 0.90 1.0 0.10 0.15 0.50; ...
         0.40 0.70 0.0 0.30 0.002 0.05]; ...
};

% ------------------------------------------------------------------
% fmincon options (same tolerances as original drivers)
% ------------------------------------------------------------------
ms_opts_2d = optimoptions('fmincon', 'Display', 'off', ...
    'MaxFunctionEvaluations', 200, 'MaxIterations', 60, ...
    'OptimalityTolerance', 1e-6, 'StepTolerance', 1e-6, ...
    'ConstraintTolerance', 1e-6);
ms_opts_4d = optimoptions('fmincon', 'Display', 'off', ...
    'MaxFunctionEvaluations', 400, 'MaxIterations', 120, ...
    'OptimalityTolerance', 1e-6, 'StepTolerance', 1e-8, ...
    'ConstraintTolerance', 1e-6, 'Algorithm', 'interior-point');
ms_opts_6d = optimoptions('fmincon', 'Display', 'off', ...
    'MaxFunctionEvaluations', 600, 'MaxIterations', 180, ...
    'OptimalityTolerance', 1e-6, 'StepTolerance', 1e-8, ...
    'ConstraintTolerance', 1e-6, 'Algorithm', 'interior-point');

ms_overall_tic = tic;
ms_master_log = fopen(fullfile(ms_root, 'multi_start_master_log_v2.txt'), 'w');
fprintf(ms_master_log, 'Multi-start verification v2 (3 starts). Started %s.\n\n', datestr(now));

for ms_iexp = 1:size(ms_experiments, 1)
    ms_folder      = ms_experiments{ms_iexp, 1};
    ms_obj_fn      = ms_experiments{ms_iexp, 2};
    ms_cons_fn     = ms_experiments{ms_iexp, 3};
    ms_run_fn      = ms_experiments{ms_iexp, 4};
    ms_lb          = ms_experiments{ms_iexp, 5};
    ms_ub          = ms_experiments{ms_iexp, 6};
    ms_starts      = ms_experiments{ms_iexp, 7};
    ms_ndim        = size(ms_starts, 2);
    ms_nstart      = size(ms_starts, 1);

    cd(fullfile(ms_root, ms_folder));
    fprintf('\n######## %s (%dD, %d starts) ########\n', ms_folder, ms_ndim, ms_nstart);
    fprintf(ms_master_log, '\n######## %s (%dD, %d starts) ########\n', ms_folder, ms_ndim, ms_nstart);

    ms_exp_fid = fopen('multi_start_log_v2.txt', 'w');

    ms_all_xopt      = NaN(ms_nstart, ms_ndim);
    ms_all_welfare   = NaN(ms_nstart, 1);
    ms_all_eb_ratio  = NaN(ms_nstart, 1);
    ms_all_exitflag  = NaN(ms_nstart, 1);
    ms_all_iters     = NaN(ms_nstart, 1);
    ms_all_funcCount = NaN(ms_nstart, 1);
    ms_all_elapsed   = NaN(ms_nstart, 1);

    for ms_istart = 1:ms_nstart
        ms_x0 = ms_starts(ms_istart, :);
        fprintf('\n-- Start %d/%d: x0 = [%s] --\n', ms_istart, ms_nstart, num2str(ms_x0, '%.4f '));
        fprintf(ms_exp_fid, '\n-- Start %d/%d: x0 = [%s] --\n', ms_istart, ms_nstart, num2str(ms_x0, '%.4f '));

        ms_problem = struct();
        ms_problem.objective = ms_obj_fn;
        ms_problem.x0        = ms_x0;
        ms_problem.lb        = ms_lb;
        ms_problem.ub        = ms_ub;
        ms_problem.nonlcon   = ms_cons_fn;
        ms_problem.solver    = 'fmincon';
        if ms_ndim == 2
            ms_problem.options = ms_opts_2d;
        elseif ms_ndim == 4
            ms_problem.options = ms_opts_4d;
        else
            ms_problem.options = ms_opts_6d;
        end

        ms_tic = tic;
        ms_failed = false;
        try
            [ms_xopt, ms_fval, ms_exitflag, ms_output] = fmincon(ms_problem);
        catch ms_ME
            ms_failed = true;
            ms_err_msg = ms_ME.message;
        end

        if ~ms_failed
            ms_elapsed = toc(ms_tic);
            ms_out = ms_run_fn(ms_xopt);
            ms_all_xopt(ms_istart, :)   = ms_xopt(:)';
            ms_all_welfare(ms_istart)   = -ms_fval;
            ms_all_eb_ratio(ms_istart)  = ms_out.eb15/ms_out.eb0;
            ms_all_exitflag(ms_istart)  = ms_exitflag;
            ms_all_iters(ms_istart)     = ms_output.iterations;
            ms_all_funcCount(ms_istart) = ms_output.funcCount;
            ms_all_elapsed(ms_istart)   = ms_elapsed;
            fprintf(ms_exp_fid, 'xopt     = [%s]\n', num2str(ms_xopt, '%.6f '));
            fprintf(ms_exp_fid, 'welfare  = %.6f\n', -ms_fval);
            fprintf(ms_exp_fid, 'eb15/eb0 = %.6f\n', ms_out.eb15/ms_out.eb0);
            fprintf(ms_exp_fid, 'exitflag = %d, iters = %d, funcCount = %d\n', ms_exitflag, ms_output.iterations, ms_output.funcCount);
            fprintf(ms_exp_fid, 'elapsed  = %.1f s\n', ms_elapsed);
            fprintf('xopt = [%s], welfare = %.6f, elapsed = %.1f s\n', num2str(ms_xopt, '%.6f '), -ms_fval, ms_elapsed);
        else
            ms_elapsed = toc(ms_tic);
            ms_all_elapsed(ms_istart) = ms_elapsed;
            fprintf(ms_exp_fid, 'FAILED after %.1f s: %s\n', ms_elapsed, ms_err_msg);
            fprintf('FAILED: %s\n', ms_err_msg);
        end

        save('multi_start_results_v2.mat', 'ms_starts', 'ms_all_xopt', 'ms_all_welfare', ...
             'ms_all_eb_ratio', 'ms_all_exitflag', 'ms_all_iters', 'ms_all_funcCount', 'ms_all_elapsed');
    end

    fprintf(ms_exp_fid, '\n=== %s summary ===\n', ms_folder);
    for ms_jj = 1:ms_nstart
        fprintf(ms_exp_fid, 'x0=[%s] -> xopt=[%s]  welfare=%.6f  eb15/eb0=%.6f  exflag=%d  iters=%d  %.1fs\n', ...
            num2str(ms_starts(ms_jj,:), '%.4f '), num2str(ms_all_xopt(ms_jj,:), '%.6f '), ...
            ms_all_welfare(ms_jj), ms_all_eb_ratio(ms_jj), ms_all_exitflag(ms_jj), ms_all_iters(ms_jj), ms_all_elapsed(ms_jj));
    end
    fclose(ms_exp_fid);

    fprintf(ms_master_log, '\n=== %s summary ===\n', ms_folder);
    for ms_jj = 1:ms_nstart
        fprintf(ms_master_log, 'x0=[%s] -> xopt=[%s]  welfare=%.6f  eb15/eb0=%.6f  exflag=%d  iters=%d  %.1fs\n', ...
            num2str(ms_starts(ms_jj,:), '%.4f '), num2str(ms_all_xopt(ms_jj,:), '%.6f '), ...
            ms_all_welfare(ms_jj), ms_all_eb_ratio(ms_jj), ms_all_exitflag(ms_jj), ms_all_iters(ms_jj), ms_all_elapsed(ms_jj));
    end
end

fprintf(ms_master_log, '\n\nTotal elapsed: %.1f s\n', toc(ms_overall_tic));
fclose(ms_master_log);
fprintf('\nALL DONE in %.1f s.\n', toc(ms_overall_tic));
