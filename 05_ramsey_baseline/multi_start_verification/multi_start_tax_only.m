% Multi-start verification for Tax-Only Ramsey (v3)
% Dynare's steady-state evaluation writes variables like k, c, t, etc.
% into the base workspace, so we use only long/prefixed names here.
cd(fullfile(fileparts(mfilename('fullpath')), '..', 'Exp1_Tax'));

ms_fid = fopen('multi_start_log_v3.txt', 'w');

ms_starting_points = [
    0.30 0.30;
    0.80 0.90;
    1.00 0.10;
    0.60 0.80;
    0.40 0.50;
];
ms_nstart = size(ms_starting_points, 1);

ms_all_xopt     = NaN(ms_nstart, 2);
ms_all_welfare  = NaN(ms_nstart, 1);
ms_all_eb_ratio = NaN(ms_nstart, 1);
ms_all_exitflag = NaN(ms_nstart, 1);
ms_all_iters    = NaN(ms_nstart, 1);
ms_all_funcCount= NaN(ms_nstart, 1);
ms_all_elapsed  = NaN(ms_nstart, 1);

ms_opts = optimoptions('fmincon', ...
    'Display', 'off', ...
    'MaxFunctionEvaluations', 120, ...
    'MaxIterations', 40, ...
    'OptimalityTolerance', 1e-6, ...
    'StepTolerance', 1e-6, ...
    'ConstraintTolerance', 1e-6);

ms_overall_tic = tic;
for ms_istart = 1:ms_nstart
    ms_x0 = ms_starting_points(ms_istart, :);
    fprintf('\n=== Multi-start %d/%d: x0 = [%.3f, %.3f] ===\n', ms_istart, ms_nstart, ms_x0(1), ms_x0(2));
    fprintf(ms_fid, '\n=== Multi-start %d/%d: x0 = [%.3f, %.3f] ===\n', ms_istart, ms_nstart, ms_x0(1), ms_x0(2));

    ms_problem = struct();
    ms_problem.objective = @ramsey_tax_only_objective;
    ms_problem.x0        = ms_x0;
    ms_problem.lb        = [0.05, 0.00];
    ms_problem.ub        = [2.00, 0.99];
    ms_problem.nonlcon   = @ramsey_tax_only_constraint;
    ms_problem.solver    = 'fmincon';
    ms_problem.options   = ms_opts;

    ms_tic = tic;
    ms_failed = false;
    try
        [ms_xopt, ms_fval, ms_exitflag, ms_output] = fmincon(ms_problem);
    catch ms_ME
        ms_failed = true;
        ms_err_msg = ms_ME.message;
    end
    % Recover our loop index: Dynare overwrote scalar 'ms_istart'? Shouldn't,
    % but re-read from loop context explicitly to be safe.
    % (We saved the starting-point index in a never-touched name ms_istart.)

    if ~ms_failed
        ms_elapsed = toc(ms_tic);
        ms_out = run_transition_tax_only(ms_xopt);
        ms_all_xopt(ms_istart, :)  = ms_xopt(:)';
        ms_all_welfare(ms_istart)  = -ms_fval;
        ms_all_eb_ratio(ms_istart) = ms_out.eb15/ms_out.eb0;
        ms_all_exitflag(ms_istart) = ms_exitflag;
        ms_all_iters(ms_istart)    = ms_output.iterations;
        ms_all_funcCount(ms_istart)= ms_output.funcCount;
        ms_all_elapsed(ms_istart)  = ms_elapsed;
        fprintf(ms_fid, 'xopt      = [%.6f, %.6f]\n', ms_xopt(1), ms_xopt(2));
        fprintf(ms_fid, 'welfare   = %.6f\n', -ms_fval);
        fprintf(ms_fid, 'eb15/eb0  = %.6f\n', ms_out.eb15/ms_out.eb0);
        fprintf(ms_fid, 'exitflag  = %d, iters = %d, funcCount = %d\n', ms_exitflag, ms_output.iterations, ms_output.funcCount);
        fprintf(ms_fid, 'elapsed   = %.1f s\n', ms_elapsed);
    else
        ms_elapsed = toc(ms_tic);
        ms_all_elapsed(ms_istart) = ms_elapsed;
        fprintf(ms_fid, 'FAILED after %.1f s: %s\n', ms_elapsed, ms_err_msg);
        fprintf('FAILED: %s\n', ms_err_msg);
    end

    save('multi_start_results_v3.mat', ...
         'ms_starting_points', 'ms_all_xopt', 'ms_all_welfare', 'ms_all_eb_ratio', ...
         'ms_all_exitflag', 'ms_all_iters', 'ms_all_funcCount', 'ms_all_elapsed');
end

fprintf(ms_fid, '\n\n=== SUMMARY ===\n');
fprintf(ms_fid, '%-18s %-24s %-13s %-10s %-8s %-8s %-8s\n', ...
    'x0', 'xopt', 'welfare', 'eb15/eb0', 'exflag', 'iters', 'elapsed');
for ms_ii = 1:ms_nstart
    fprintf(ms_fid, '[%.3f, %.3f]    [%.6f, %.6f]    %11.6f   %8.6f   %5d   %5d   %6.1f\n', ...
        ms_starting_points(ms_ii,1), ms_starting_points(ms_ii,2), ...
        ms_all_xopt(ms_ii,1), ms_all_xopt(ms_ii,2), ...
        ms_all_welfare(ms_ii), ms_all_eb_ratio(ms_ii), ms_all_exitflag(ms_ii), ms_all_iters(ms_ii), ms_all_elapsed(ms_ii));
end
fprintf(ms_fid, '\nTotal elapsed: %.1f s\n', toc(ms_overall_tic));
fclose(ms_fid);
fprintf('DONE.\n');
