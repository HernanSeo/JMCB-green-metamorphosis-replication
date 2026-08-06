% Optimize Ramsey-style subsidy path (subsidy only)
clear; clc;

% Initial guess - paper finds ~400% subsidy works (SUBG_TERM = 4.0)
% Note: In path_EG_E.mod, this sets the terminal steady-state value
x0 = [3.735541, 0.002257];  % Baseline optimal

% Bounds - allow subsidy range
lb = [0.00, 0.00];   % terminal subsidy >= 0; phi >= 0
ub = [10.00, 0.99];  % terminal subsidy up to 1000%; phi < 1

opts = optimoptions('fmincon', ...
    'Display','iter', ...
    'MaxFunctionEvaluations', 300, ...
    'MaxIterations', 100, ...
    'OptimalityTolerance', 1e-6, ...
    'StepTolerance', 1e-6);

problem.objective = @ramsey_subsidy_objective;
problem.x0 = x0;
problem.lb = lb;
problem.ub = ub;
problem.nonlcon = @ramsey_subsidy_constraint;
problem.solver = 'fmincon';
problem.options = opts;

[xopt, fval, exitflag, output] = fmincon(problem);

disp('--- Ramsey subsidy-only optimum ---');
disp(['SUBG_TERM    = ', num2str(xopt(1))]);
disp(['PHISUBG_OPT  = ', num2str(xopt(2))]);
disp(['Welfare      = ', num2str(-fval)]);
disp(['exitflag     = ', num2str(exitflag)]);

% Evaluate once more and print target achievement
out = run_transition_subsidy(xopt);
disp(['eb15 / eb0   = ', num2str(out.eb15/out.eb0)]);

% Save results for master script
welfare = -fval;
eb_ratio = out.eb15/out.eb0;
SUBG_TERM = xopt(1);
PHISUBG_OPT = xopt(2);
save('optimal_results.mat', 'welfare', 'eb_ratio', 'exitflag', 'SUBG_TERM', 'PHISUBG_OPT');
disp('Results saved to optimal_results.mat');
