% Optimize Ramsey-style carbon tax path (tax only)
clear; clc;

% Initial guess - use baseline optimal for robust convergence:
% Baseline: TAXB_TERM = 0.599029, PHITAXB_OPT = 0.719718
x0 = [0.599029, 0.719718];

% Bounds
lb = [0.05, 0.00];   % terminal tax >= initial; phi >= 0
ub = [2.00, 0.99];   % allow higher terminal tax; phi < 1

opts = optimoptions('fmincon', ...
    'Display','iter', ...
    'MaxFunctionEvaluations', 200, ...
    'MaxIterations', 50, ...
    'OptimalityTolerance', 1e-6, ...
    'StepTolerance', 1e-6);

problem.objective = @ramsey_tax_only_objective;
problem.x0 = x0;
problem.lb = lb;
problem.ub = ub;
problem.nonlcon = @ramsey_tax_only_constraint;
problem.solver = 'fmincon';
problem.options = opts;

[xopt, fval, exitflag, output] = fmincon(problem);

disp('--- Ramsey tax-only optimum ---');
disp(['TAXB_TERM    = ', num2str(xopt(1))]);
disp(['PHITAXB_OPT  = ', num2str(xopt(2))]);
disp(['Welfare      = ', num2str(-fval)]);
disp(['exitflag     = ', num2str(exitflag)]);

% Evaluate once more and print target achievement
out = run_transition_tax_only(xopt);
if out.success && isfield(out, 'eb15') && isfield(out, 'eb0')
    disp(['eb15 / eb0   = ', num2str(out.eb15/out.eb0)]);
else
    disp('WARNING: Final evaluation failed or incomplete');
    if isfield(out, 'error')
        disp(['Error: ', out.error]);
    end
end

% Save results for master script
welfare = -fval;
eb_ratio = out.eb15/out.eb0;
TAXB_TERM = xopt(1);
PHITAXB_OPT = xopt(2);
save('optimal_results.mat', 'welfare', 'eb_ratio', 'exitflag', 'TAXB_TERM', 'PHITAXB_OPT');
disp('Results saved to optimal_results.mat');
