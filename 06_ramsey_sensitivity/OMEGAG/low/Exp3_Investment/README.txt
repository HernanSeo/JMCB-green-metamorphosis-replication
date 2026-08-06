================================================================
EXPERIMENT 3: INVESTMENT ONLY - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal public green investment policy to achieve 45% brown
energy reduction at period 15, maximizing welfare.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_ginv"

RESULTS (optimal_results.mat):
-------------------------------
IVEP_TERM    = 0.14976   (terminal public investment)
PHIIVEP_OPT  = 4.41e-06  (persistence parameter)
welfare      = -60.6303  (matches Table 1: λ = -0.6063)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

FILES:
------
- model_energy.mod               : Dynare model with XII=0.67
- model_energy_steadystate.m     : Steady state computation
- path_EG_E.mod                  : Transition setup
- optimize_ramsey_ginv.m         : Main optimization script
- run_transition_ginv.m          : Run Dynare, extract welfare & emissions
- ramsey_ginv_objective.m        : Objective function (maximize welfare)
- ramsey_ginv_constraint.m       : Constraint (eb15 = 0.55*eb0)
- cmaes_dsge.m                   : CMA-ES optimizer helper
- obj_func.m                     : Objective function helper for steady state
- optimal_results.mat            : Saved optimal parameters and welfare

Date: 2026-03-25
