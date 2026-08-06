================================================================
EXPERIMENT 6: ALL THREE - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal mix of carbon tax, green subsidy, and public green
investment to achieve 45% brown energy reduction at period 15.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_mix"

RESULTS (optimal_results.mat):
-------------------------------
TAXB_TERM    = 0.584796  (terminal carbon tax)
PHITAXB_OPT  = 0.717312  (tax persistence)
SUBG_TERM    = 0.000001  (subsidy optimizes to ZERO!)
PHISUBG_OPT  = 0.491082  (irrelevant, since SUBG≈0)
IVEP_TERM    = 0.002166  (terminal public investment)
PHIIVEP_OPT  = 0.001280  (investment persistence)
welfare      = -41.9066  (matches Table 1: λ = -0.4191)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

KEY FINDING: Same welfare as Tax+Investment (Exp5)!
Subsidy again optimizes to zero, confirming tax dominance.

Date: 2026-03-25
