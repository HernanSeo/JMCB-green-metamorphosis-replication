% Optimize Ramsey-style government investment path (ginv only)
clear; clc;

% Initial guess - paper finds ~12.5% of GDP works (IVEP_TERM ≈ 0.12)
% Note: In path_EG_E.mod, this sets the terminal steady-state value
x0 = [0.149758, 4.410187e-06];  % Baseline optimal

% Bounds - in terms of level (target is ~12.5% of GDP = 0.12)
lb = [0.00, 0.00];   % terminal gov investment >= 0; phi >= 0
ub = [0.20, 0.99];   % allow up to 20% of GDP; phi < 1

opts = optimoptions('fmincon', ...
    'Display','iter', ...
    'MaxFunctionEvaluations', 300, ...
    'MaxIterations', 100, ...
    'OptimalityTolerance', 1e-6, ...
    'StepTolerance', 1e-6);

problem.objective = @ramsey_ginv_objective;
problem.x0 = x0;
problem.lb = lb;
problem.ub = ub;
problem.nonlcon = @ramsey_ginv_constraint;
problem.solver = 'fmincon';
problem.options = opts;

[xopt, fval, exitflag, output] = fmincon(problem);

disp('--- Ramsey gov-investment-only optimum ---');
disp(['IVEP_TERM    = ', num2str(xopt(1))]);
disp(['PHIIVEP_OPT  = ', num2str(xopt(2))]);
disp(['Welfare      = ', num2str(-fval)]);
disp(['exitflag     = ', num2str(exitflag)]);

% Evaluate once more and print target achievement
out = run_transition_ginv(xopt);
disp(['eb15 / eb0   = ', num2str(out.eb15/out.eb0)]);

% Save results for master script
welfare = -fval;
eb_ratio = out.eb15/out.eb0;
IVEP_TERM = xopt(1);
PHIIVEP_OPT = xopt(2);
save('optimal_results.mat', 'welfare', 'eb_ratio', 'exitflag', 'IVEP_TERM', 'PHIIVEP_OPT');
disp('Results saved to optimal_results.mat');
