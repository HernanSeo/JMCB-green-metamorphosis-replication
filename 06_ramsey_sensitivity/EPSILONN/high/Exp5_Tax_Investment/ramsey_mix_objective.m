function f = ramsey_mix_objective(theta)
% Objective: minimize -welfare = maximize welfare

    out = run_transition_mix(theta);

    if ~out.success
        f = 1e8;
        return;
    end

    f = -out.welfare;
end
