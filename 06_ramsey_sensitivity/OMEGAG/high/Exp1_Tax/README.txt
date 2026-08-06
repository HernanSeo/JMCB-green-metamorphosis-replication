================================================================
EXPERIMENT 1: TAX ONLY - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal carbon tax policy to achieve 45% brown energy reduction
at period 15, maximizing welfare.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_tax_only"

RESULTS (optimal_results.mat):
-------------------------------
TAXB_TERM    = 0.59903   (terminal carbon tax level)
PHITAXB_OPT  = 0.71972   (persistence parameter)
welfare      = -41.9291  (matches Table 1: λ = -0.4193)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

FILES:
------
- model_energy.mod               : Dynare model with XII=0.67
- model_energy_steadystate.m     : Steady state computation
- path_EG_E.mod                  : Transition setup
- optimize_ramsey_tax_only.m     : Main optimization script
- run_transition_tax_only.m      : Run Dynare, extract welfare & emissions
- ramsey_tax_only_objective.m    : Objective function (maximize welfare)
- ramsey_tax_only_constraint.m   : Constraint (eb15 = 0.55*eb0)
- cmaes_dsge.m                   : CMA-ES optimizer helper
- obj_func.m                     : Objective function helper for steady state
- optimal_results.mat            : Saved optimal parameters and welfare

Date: 2026-03-25
