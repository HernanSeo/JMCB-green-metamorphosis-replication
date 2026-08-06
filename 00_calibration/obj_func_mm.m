function e_val = obj_func_mm(x, extra)
% Moment-matching objective for the joint calibration (see main_calibration.m).
% Sets the candidate parameters, solves the steady state, and returns the sum of
% absolute deviations between model moments and the data moments in extra.moments.

ys       = extra.ys;
exo      = extra.exo;
M_       = extra.M_;
options_ = extra.options_;

% locate parameters by name (robust to declaration order in the .mod file)
names = {'EPSILONN','OMEGAG','B','EBAR'};
for k = 1:4
    idx = find(strcmp(cellstr(M_.param_names), names{k}));
    assert(~isempty(idx), 'parameter %s not found in M_.param_names', names{k});
    M_.params(idx) = x(k);
end

[ys, ~, ~] = model_energy_steadystate(ys, exo, M_, options_);

% locate endogenous variables by name (robust to declaration order in the .mod file)
v = @(name) ys(find(strcmp(cellstr(M_.endo_names), name), 1));

% model moments
eb_e    = v('eb')/v('e');                                        % e^B / e
iT_y    = (v('iveg')+v('ive')+v('ivep'))/(v('ph')*v('yh'));      % total investment / GDP
iG_y    = (v('iveg')+v('ivep'))/(v('ph')*v('yh'));               % green investment / GDP
eb_eg_e = v('eg')/v('e') + v('eb')/v('e');                       % (e^G + e^B) / e

e_val = sum(abs(extra.moments(:) - [eb_e iT_y iG_y eb_eg_e]'));
end
