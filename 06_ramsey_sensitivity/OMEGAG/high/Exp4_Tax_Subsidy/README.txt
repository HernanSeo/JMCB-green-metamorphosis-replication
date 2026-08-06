================================================================
EXPERIMENT 4: TAX + SUBSIDY - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal mix of carbon tax and green subsidy to achieve 45%
brown energy reduction at period 15, maximizing welfare.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_mix"

RESULTS (optimal_results.mat):
-------------------------------
TAXB_TERM    = 0.599028  (terminal carbon tax)
PHITAXB_OPT  = 0.719716  (tax persistence)
SUBG_TERM    = 0.000000  (subsidy optimizes to ZERO!)
PHISUBG_OPT  = 0.512298  (irrelevant, since SUBG=0)
welfare      = -41.9291  (matches Table 1: λ = -0.4193)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

KEY FINDING: Subsidy optimizes to zero when carbon tax available!

Date: 2026-03-25
