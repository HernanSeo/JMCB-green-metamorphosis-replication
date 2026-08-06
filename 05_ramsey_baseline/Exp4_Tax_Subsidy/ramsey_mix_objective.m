function f = ramsey_mix_objective(theta)
% Objective: minimize -welfare = maximize welfare

    out = run_transition_mix(theta);

    if ~out.success
        % Penalize failed simulations heavily
        f = 1e8;
        return;
    end

    f = -out.welfare;  % minimize negative welfare = maximize welfare
end
