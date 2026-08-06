function f = ramsey_tax_only_objective(theta)
% Objective: maximize welfare -> minimize (-welfare)

    out = run_transition_tax_only(theta);

    if ~out.success
        f = 1e12;  % big penalty if the model fails to solve
        return;
    end

    f = -out.welfare;
end
