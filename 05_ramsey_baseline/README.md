# 01_ramsey_baseline — Constrained Ramsey benchmarks (baseline calibration)

**Paper reference:** Section 5 "The welfare costs of the green transition", Table 1 `tab:ramsey_benchmarks`, and Appendix `app:ramsey` Figures A1–A3.

This folder solves the six constrained welfare-maximization problems at the paper's baseline calibration. Each scenario maximizes household welfare subject to the 45% reduction in brown energy use by year 15.

---

## Contents

| Subfolder / file | What it is |
|---|---|
| `Exp1_Tax/`              | Tax Only: optimizer over $(\tau^B_T, \rho_\tau)$ |
| `Exp2_Subsidy/`          | Subsidy Only: optimizer over $(s^G_T, \rho_s)$ |
| `Exp3_Investment/`       | Investment Only: optimizer over $(i^{ep}_T, \rho_i)$ |
| `Exp4_Tax_Subsidy/`      | Tax + Subsidy: 4D optimization |
| `Exp5_Tax_Investment/`   | Tax + Investment: 4D optimization |
| `Exp6_All_Three/`        | All Three instruments: 6D optimization |
| `multi_start_verification/` | Multi-start scripts and logs verifying the optimum is robust to starting point |
| `run_all_ramsey_baseline.m` | Master driver: runs all six optimizations and aggregates results |
| `generate_Table1.m`         | Writes Table 1 of the paper to `../outputs/tables/table1_ramsey_benchmarks.{tex,csv}` |
| `generate_transition_figures.m` | Writes Figures A1, A2, A3 to `../outputs/figures/` |
| `README.md`              | This file |

Each `ExpN_*/` folder is self-contained and includes:
- `model_energy.mod`, `path_EG_E.mod`, `model_energy_steadystate.m` — Dynare model files.
- `cmaes_dsge.m`, `obj_func.m` — CMA-ES optimizer called from the steady-state solver.
- `optimize_ramsey_*.m` — fmincon driver for this scenario.
- `ramsey_*_objective.m`, `ramsey_*_constraint.m` — fmincon callbacks.
- `run_transition_*.m` — runs one candidate policy path through Dynare and returns welfare + eB/eB0.
- `optimal_results.mat` — optimum reached by the most recent run.
- `README.txt` — scenario-level notes.

---

## How to replicate

### Option A: regenerate figures/tables from saved `.mat` files (fast, ~2 min)
Assumes each `ExpN_*/optimal_results.mat` is present (it ships with the package).
```matlab
cd 01_ramsey_baseline
generate_Table1              % writes ../outputs/tables/table1_ramsey_benchmarks.tex
generate_transition_figures  % writes ../outputs/figures/Figure_A{1,2,3}_*.pdf (re-runs transitions)
```

### Option B: re-solve all six optimizations from scratch (slow, ~30 min)
```matlab
cd 01_ramsey_baseline
run_all_ramsey_baseline      % re-runs all six optimizers, overwrites optimal_results.mat files
generate_Table1
generate_transition_figures
```

### Option C: re-run one scenario
```matlab
cd 01_ramsey_baseline/Exp1_Tax
optimize_ramsey_tax_only
```

---

## Expected results (baseline calibration)

From `optimal_results.mat` files:

| Scenario | $\tau^B_T$ | $\rho_\tau$ | $s^G_T$ | $\rho_s$ | $i^{ep}_T$ | $\rho_i$ | $e^B_{15}/e^B_0$ | Welfare |
|---|---|---|---|---|---|---|---|---|
| Tax Only          | 0.599 | 0.720 | —     | —     | —     | —     | 0.550 | −41.929 |
| Subsidy Only      | —     | —     | 3.736 | 0.002 | —     | —     | 0.550 | −51.605 |
| Investment Only   | —     | —     | —     | —     | 0.150 | 0.000 | 0.550 | −60.630 |
| Tax + Subsidy     | 0.599 | 0.720 | 0.000 | 0.000 | —     | —     | 0.550 | −41.929 |
| Tax + Investment  | 0.585 | 0.717 | —     | —     | 0.002 | 0.000 | 0.550 | −41.907 |
| All Three         | 0.585 | 0.716 | 0.000 | 0.000 | 0.002 | 0.005 | 0.550 | −41.907 |

When the terminal subsidy optimizes to zero, the corresponding persistence $\rho_s$ is indeterminate and reported as zero by convention (see footnote (a) of Table 1).

---

## Multi-start verification

The `multi_start_verification/` subfolder documents that every reported optimum is robust to the choice of starting point. Three starting points per scenario that span the feasible region all converge to the same optimum (agreement to 3 decimals or better in every scenario; see `multi_start_master_log.txt`). Tax-Only is verified with five starting points (`multi_start_log_tax_only.txt`).

---

## Requirements

- MATLAB R2024b (verified)
- Dynare 5.0 (verified — must be on the MATLAB path before running any script in this folder)
- Optimization Toolbox (for `fmincon`)

Per-scenario run time on a modern laptop: 1–15 minutes depending on dimensionality of the optimization. 6D (All Three) is slowest; 2D scenarios finish in under two minutes.
