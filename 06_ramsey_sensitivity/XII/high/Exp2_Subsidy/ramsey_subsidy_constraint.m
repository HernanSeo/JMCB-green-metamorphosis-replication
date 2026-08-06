function [c, ceq] = ramsey_subsidy_constraint_FIXED(theta)
% EQUALITY constraint: eb15 = 0.55 * eb0 (exactly 45% reduction)

    out = run_transition_subsidy(theta);

    if ~out.success
        c = [];
        ceq = 1;
        return;
    end

    c = [];
    ceq = out.eb15 - 0.55*out.eb0;
end
