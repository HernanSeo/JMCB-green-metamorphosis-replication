function [c, ceq] = ramsey_tax_only_constraint_FIXED(theta)
% EQUALITY constraint: eb15 = 0.55 * eb0 (exactly 45% reduction)
% This ensures all experiments are comparable

    out = run_transition_tax_only(theta);

    if ~out.success
        % If fails, treat as infeasible
        c = [];
        ceq = 1;  % Violation of equality constraint
        return;
    end

    c = [];  % No inequality constraints
    ceq = out.eb15 - 0.55*out.eb0;   % must be exactly = 0
end
