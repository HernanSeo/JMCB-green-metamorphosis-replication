# Replication package for "The green metamorphosis of a small open economy"

Florencia S. Airaudo, Evi Pappa, and Hernán D. Seoane.
*Journal of Money, Credit and Banking*, forthcoming. Manuscript MS2025-427.

This package reproduces all results in the paper: Figures 1–8 and Table 4 of the main
text, and Figures A1–A8 and Tables A1–A5 of the Online Appendix. Tables 1–3
(calibration and data moments) are typeset directly in the manuscript; the code that
produces the jointly calibrated parameter values in Table 3 is included in
`00_calibration/`.

## 1. Software requirements

| Component | Version used |
|---|---|
| MATLAB | R2024b (R2021a or later expected to work) |
| Dynare | 5.0, on the MATLAB path |
| MATLAB Optimization Toolbox | required for `fmincon` (Ramsey benchmarks) |

No other toolboxes are required. All code was run on Windows 11 (x64); macOS and
Linux require no changes beyond standard path conventions.

## 2. Data availability

The empirical analysis (Figure 1) uses Chilean quarterly macroeconomic and energy
series. All data files are provided in
`01_empirical_validation/experiments/SVAR_files/`, in the original spreadsheet
format (`.xlsx`) and, per journal policy, in ASCII format (`ascii_csv/`, one CSV per
spreadsheet sheet; values identical to machine precision). The SVAR reads
`Chile.xlsx`. No proprietary data are used.

## 3. Package structure

```
AiraudoPappaSeoane_JMCB_replication/
├── REPLICATE.m               master script: figures and tables from provided results (~10 min)
├── FULL_RERUN.m              master script: full re-solve of all experiments (~9 h), then REPLICATE
├── requirements.md
│
├── 00_calibration/           joint calibration of (EPSILONN, OMEGAG, B, EBAR) — Table 3
├── 01_empirical_validation/  SVAR on Chilean data + model IRF overlay — Figure 1
├── 02_main_simulations/      Dynare perfect-foresight transitions — Figures 2, 4, 7, A1–A5
├── 03_fixN_appendix/         fixed-researchers counterfactual — Figure 3
├── 04_robustness_priors/     Monte Carlo prior-predictive bands — Figures 5, 6
├── 05_ramsey_baseline/       six constrained Ramsey optimizations — Table 4, Figures A6–A8
├── 06_ramsey_sensitivity/    48 Ramsey optimizations under alternative calibrations — Figure 8, Tables A2–A5
│
└── outputs/
    ├── figures/              all paper figures are written here
    ├── tables/               all generated tables are written here
    └── logs/
```

## 4. How to run

**Reproduce all figures and tables from the provided results (~10 minutes):**

```matlab
cd AiraudoPappaSeoane_JMCB_replication
REPLICATE
```

**Re-solve every experiment from scratch and then rebuild all outputs (~9 hours):**

```matlab
cd AiraudoPappaSeoane_JMCB_replication
FULL_RERUN
```

`FULL_RERUN` re-runs, in order: the main Dynare transitions, the fixed-researchers
counterfactual, the SVAR estimation and model overlay for Figure 1, the six baseline
Ramsey optimizations, and the 48 sensitivity Ramsey optimizations, and finally calls
`REPLICATE`.

### What the master scripts do and do not cover

Three computations are shipped in the package but are **not** executed by
`FULL_RERUN` (or are off by default). Each is deliberate, and each can be run on its
own as described below.

1. **Monte Carlo bands for Figures 5–6** — off by default. The published confidence
   bands are reproduced exactly from the provided result files
   (`04_robustness_priors/experiments/results_density_*.mat`). To regenerate the
   bands from scratch instead (about 9 hours per figure; seeded, deterministic),
   either run

   ```matlab
   ms_do_mc = true; FULL_RERUN
   ```

   or run the two scripts directly:

   ```matlab
   cd 04_robustness_priors/experiments
   main_density              % Figure 5
   main_density_change_ss    % Figure 6
   ```

2. **Joint calibration (Table 3)** — standalone by design. The calibrated values
   `xx0 = [0.25 0.04 0.0223 2.522]` are a fixed *input* to every experiment; if the
   calibration were re-estimated inside the replication chain, all downstream results
   would be conditional on a re-estimated parameter vector rather than on the paper's.
   To verify the calibration (deterministic, ~1 minute):

   ```matlab
   cd 00_calibration
   main_calibration
   ```

   This solves the initial steady state at `xx0` and reports the model moments next
   to the Table 2 targets. An optional re-estimation mode
   (`ms_reestimate = true; main_calibration`) re-runs the seeded CMA-ES search
   initialized at the reported calibration. Note the identification caveat in the
   script header: the moment-fit objective is flat in some directions, so
   alternative (EPSILONN, OMEGAG) combinations attain an equivalent fit; the paper's
   sensitivity analyses show the results are robust along this dimension.

3. **Multi-start verification of the Ramsey optima** — supporting evidence, not a
   paper result. The folder `05_ramsey_baseline/multi_start_verification/` contains
   the scripts together with the logs and result files from the verification runs,
   which show that each of the six baseline optimizations converges to the same
   optimum from widely dispersed starting points. To re-run:

   ```matlab
   cd 05_ramsey_baseline/multi_start_verification
   multi_start_all_scenarios      % scenarios 2-6
   multi_start_tax_only           % scenario 1
   ```

Everything else in the package — every computation behind a figure or table printed
in the paper — is covered by the two master scripts.

## 5. Mapping of paper results to code

### Main text

| Result | Output file (`outputs/`) | Generator |
|---|---|---|
| Figure 1 | `figures/Figure1_IRF_data_model.png` | `01_empirical_validation/experiments/main.m` |
| Figure 2 | `figures/Figure2.pdf` | `02_main_simulations/figures/make_Figure2.m` |
| Figure 3 | `figures/Figure3.pdf` | `03_fixN_appendix/figures/make_Figure3.m` |
| Figure 4 | `figures/Figure4.pdf` | `02_main_simulations/figures/make_Figure4.m` |
| Figure 5 | `figures/Figure5.pdf` | `04_robustness_priors/figures/make_Figure5.m` |
| Figure 6 | `figures/Figure6.pdf` | `04_robustness_priors/figures/make_Figure6.m` |
| Figure 7 | `figures/Figure7.pdf` | `02_main_simulations/figures/make_Figure7.m` |
| Figure 8 | `figures/Figure8_Welfare_Ramsey_sensitivity.pdf` | `06_ramsey_sensitivity/generate_welfare_figure.m` |
| Table 4 | `tables/table1_ramsey_benchmarks.tex` | `05_ramsey_baseline/generate_Table1.m` |

### Online Appendix

| Result | Output file (`outputs/`) | Generator |
|---|---|---|
| Figure A1 | `figures/FigureA1.pdf` | `02_main_simulations/figures/plots_baseline_transition_200.m` |
| Figure A2 | `figures/FigureA2.pdf` | `02_main_simulations/figures/make_figure_iota120.m` |
| Figure A3 | `figures/FigureA3.pdf` | `02_main_simulations/figures/plots_sens_onegraph.m` |
| Figure A4 | `figures/FigureA4.pdf` | `02_main_simulations/figures/make_figure4_modified.m` |
| Figure A5 | `figures/FigureA5.pdf` | `02_main_simulations/figures/plots_transitions_eg_tech.m` |
| Figure A6 | `figures/FigureA6_brown_energy.pdf` | `05_ramsey_baseline/generate_transition_figures.m` |
| Figure A7 | `figures/FigureA7_consumption.pdf` | `05_ramsey_baseline/generate_transition_figures.m` |
| Figure A8 | `figures/FigureA8_carbon_tax.pdf` | `05_ramsey_baseline/generate_transition_figures.m` |
| Tables A2–A5 | `tables/table_{epsilonn,omegag,xii,thetapub}.tex` | `06_ramsey_sensitivity/generate_parameter_tables.m` |

The transitions solved by `02_main_simulations/experiments/main.m` and the figures
each one feeds are documented in the scenario table at the top of that script.

## 6. Notes

1. **Figures 5–6.** The published confidence bands were computed from the Monte Carlo
   result files `results_density_3kappas.mat` (773 MB) and
   `results_density_xii_phiin_phitaxb.mat` (47 MB), which exceed e-mail size limits
   and are available from the corresponding author on request. With these files
   present, `REPLICATE` reproduces the published figures exactly. Without them,
   running the (seeded) scripts `04_robustness_priors/experiments/main_density.m` and
   `main_density_change_ss.m` regenerates the bands from scratch; results are
   deterministic given the seed.
2. **Random draws.** All stochastic steps (the SVAR bootstrap of Figure 1 and the
   Monte Carlo exercises of Figures 5–6) are seeded and therefore exactly
   reproducible.
3. **Ramsey persistence parameters.** In scenarios where an instrument's terminal
   level optimizes to zero, its persistence parameter is not identified (the paper's
   table notes state this); re-running the optimizations can move those entries at
   the third decimal without any change in welfare or in the policy ranking.
4. **Investment-Only feasibility at the low green-brown substitution elasticity.**
   In the sensitivity scenario with the low calibration of the substitution
   elasticity (Table A4, Panel A), the Investment-Only optimizer is constrained by
   the upper bound on public green investment (20% of GDP): at the bound the
   year-15 target is not fully attainable (e^B_15/e^B_0 = 0.585 rather than 0.550),
   and `fmincon` reports the corresponding infeasibility exit flag. This outcome is
   exactly reproducible across re-runs and does not affect any welfare ranking;
   it parallels the convergence caveat for the public-capital-share perturbations
   documented in the paper's Table A5 note.

## 7. Contact

Florencia S. Airaudo (florencia.s.airaudo@frb.gov)
Evi Pappa (ppappa@eco.uc3m.es)
Hernán D. Seoane (hseoane@eco.uc3m.es)
