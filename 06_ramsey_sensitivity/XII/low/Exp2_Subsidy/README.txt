================================================================
EXPERIMENT 2: SUBSIDY ONLY - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal green subsidy policy to achieve 45% brown energy
reduction at period 15, maximizing welfare.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_subsidy"

RESULTS (optimal_results.mat):
-------------------------------
SUBG_TERM    = 3.7355    (terminal subsidy level)
PHISUBG_OPT  = 0.0023402 (persistence parameter)
welfare      = -51.6051  (matches Table 1: λ = -0.5161)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

FILES:
------
- model_energy.mod               : Dynare model with XII=0.67
- model_energy_steadystate.m     : Steady state computation
- path_EG_E.mod                  : Transition setup
- optimize_ramsey_subsidy.m      : Main optimization script
- run_transition_subsidy.m       : Run Dynare, extract welfare & emissions
- ramsey_subsidy_objective.m     : Objective function (maximize welfare)
- ramsey_subsidy_constraint.m    : Constraint (eb15 = 0.55*eb0)
- cmaes_dsge.m                   : CMA-ES optimizer helper
- obj_func.m                     : Objective function helper for steady state
- optimal_results.mat            : Saved optimal parameters and welfare

Date: 2026-03-25
