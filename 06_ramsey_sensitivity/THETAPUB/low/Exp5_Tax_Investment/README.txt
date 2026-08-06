================================================================
EXPERIMENT 5: TAX + INVESTMENT - Baseline Calibration (XII = 0.67)
================================================================

DESCRIPTION:
------------
Finds optimal mix of carbon tax and public green investment to achieve
45% brown energy reduction at period 15, maximizing welfare.

TO RUN:
-------
matlab -batch "addpath('/opt/dynare/dynare-5.2/lib/dynare/matlab/'); optimize_ramsey_mix"

RESULTS (optimal_results.mat):
-------------------------------
TAXB_TERM    = 0.584797  (terminal carbon tax)
PHITAXB_OPT  = 0.717324  (tax persistence)
IVEP_TERM    = 0.002166  (terminal public investment)
PHIIVEP_OPT  = 0.000205  (investment persistence)
welfare      = -41.9066  (matches Table 1: λ = -0.4191)
eb_ratio     = 0.55      (45% reduction achieved)
exitflag     = 1         (successful convergence)

KEY FINDING: Modest public investment complements carbon tax!
This achieves slightly better welfare than tax alone (-41.91 vs -41.93)

Date: 2026-03-25
