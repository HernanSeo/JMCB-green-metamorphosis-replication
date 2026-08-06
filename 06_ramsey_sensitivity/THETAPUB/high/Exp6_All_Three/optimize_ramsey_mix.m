% Optimize Ramsey-style policy mix: Carbon Tax + Green Subsidy + Gov Investment
% Find optimal combination of all three instruments to achieve 45% brown energy reduction
clear; clc;

fprintf('\n========================================\n');
fprintf('Policy Mix Optimization\n');
fprintf('ALL THREE INSTRUMENTS\n');
fprintf('Carbon Tax + Green Subsidy + Gov Investment\n');
fprintf('========================================\n\n');

% Initial guess - start from two-instrument mix results (expecting even lower levels)
% Tax+Subsidy might give: [0.3, 0.7, 1.5, 0.5]
% Tax+Investment might give: [0.3, 0.7, 0.05, 0.05]
% For all three, expect even lower values
x0 = [0.584797, 0.7173219, 0.0, 0.4903554, 0.002166, 2.561498e-04];  % Baseline optimal

% Bounds
lb = [0.05, 0.00, 0.00, 0.00, 0.00, 0.00];  % All instruments >= 0
ub = [1.00, 0.99, 6.00, 0.99, 0.20, 0.99];  % Reasonable upper bounds

% Optimization settings
opts = optimoptions('fmincon', ...
    'Display','iter', ...
    'MaxFunctionEvaluations', 600, ...
    'MaxIterations', 200, ...
    'OptimalityTolerance', 1e-6, ...
    'StepTolerance', 1e-8, ...
    'ConstraintTolerance', 1e-6, ...
    'Algorithm', 'interior-point');

problem.objective = @ramsey_mix_objective;
problem.x0 = x0;
problem.lb = lb;
problem.ub = ub;
problem.nonlcon = @ramsey_mix_constraint;
problem.solver = 'fmincon';
problem.options = opts;

fprintf('Starting optimization...\n');
fprintf('Decision variables: [TAXB_TERM, PHITAXB, SUBG_TERM, PHISUBG, IVEP_TERM, PHIIVEP]\n');
fprintf('Initial guess: [%.3f, %.3f, %.3f, %.3f, %.3f, %.3f]\n\n', x0);

[xopt, fval, exitflag, output] = fmincon(problem);

fprintf('\n========================================\n');
fprintf('--- Optimal Policy Mix: ALL THREE INSTRUMENTS ---\n');
fprintf('========================================\n');
fprintf('TAXB_TERM    = %.6f\n', xopt(1));
fprintf('PHITAXB_OPT  = %.6f\n', xopt(2));
fprintf('SUBG_TERM    = %.6f\n', xopt(3));
fprintf('PHISUBG_OPT  = %.6f\n', xopt(4));
fprintf('IVEP_TERM    = %.6f\n', xopt(5));
fprintf('PHIIVEP_OPT  = %.6f\n', xopt(6));
fprintf('Welfare      = %.6f\n', -fval);
fprintf('exitflag     = %d\n', exitflag);
fprintf('iterations   = %d\n', output.iterations);

% Evaluate final solution
out = run_transition_mix(xopt);
fprintf('\n--- Constraint Satisfaction ---\n');
fprintf('eb0          = %.6f\n', out.eb0);
fprintf('eb15         = %.6f\n', out.eb15);
fprintf('eb15 / eb0   = %.6f\n', out.eb15/out.eb0);
fprintf('Reduction    = %.2f%%\n', (1 - out.eb15/out.eb0)*100);
fprintf('Target       = 0.5500 (45%% reduction)\n');
fprintf('Difference   = %.6f\n', out.eb15/out.eb0 - 0.55);

if abs(out.eb15/out.eb0 - 0.55) < 0.01
    fprintf('\n✓ Constraint is BINDING (close to 45%% target)\n');
else
    fprintf('\n⚠ Constraint not fully binding\n');
end

fprintf('========================================\n');

% Save results
save('optimal_mix_all_three.mat', 'xopt', 'fval', 'exitflag', 'out', 'output');
fprintf('\nResults saved to: optimal_mix_all_three.mat\n');

% Save results for master script
welfare = -fval;
eb_ratio = out.eb15/out.eb0;
TAXB_TERM = xopt(1);
PHITAXB_OPT = xopt(2);
SUBG_TERM = xopt(3);
PHISUBG_OPT = xopt(4);
IVEP_TERM = xopt(5);
PHIIVEP_OPT = xopt(6);
save('optimal_results.mat', 'welfare', 'eb_ratio', 'exitflag', 'TAXB_TERM', 'PHITAXB_OPT', 'SUBG_TERM', 'PHISUBG_OPT', 'IVEP_TERM', 'PHIIVEP_OPT');
fprintf('Results saved to: optimal_results.mat\n');
