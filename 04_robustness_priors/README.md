# 05_robustness_priors — Prior-predictive sensitivity (Figures 5 and 6)

**Paper reference:** Section 3.4 "Robustness analysis", Figures 5 and 6.

## Contents

```
experiments/
├── main_density.m                         Monte Carlo over (KAPPAK, KAPPASG, KAPPAP) — produces Figure 5 input
├── main_density_change_ss.m               Monte Carlo over (XII, PHIIN, PHITAXB) — produces Figure 6 input
├── model_energy_density.mod               Dynare model for main_density.m
├── model_energy_density_change_ss.mod     Dynare model for main_density_change_ss.m
├── model_energy_density_steadystate.m
├── model_energy_density_change_ss_steadystate.m
├── path_EG_E.mod
├── cmaes_dsge.m, obj_func.m
├── results_density_xii_phiin_phitaxb.mat  [PRESENT] — 1000 draws for Figure 6 (from coauthors)
└── results_density_3kappas.mat            [MISSING]  — 15,625 draws for Figure 5 (request from coauthors)

figures/
├── make_Figure5.m                         reads results_density_3kappas.mat → Figure5.pdf
└── make_Figure6.m                         reads results_density_xii_phiin_phitaxb.mat → Figure6.pdf
```

## How to regenerate

### Option A (fast) — use shipped `.mat` files
Copy both `results_density_*.mat` files into `experiments/`. Then:
```matlab
cd 05_robustness_priors/figures
make_Figure5     % needs results_density_3kappas.mat
make_Figure6     % needs results_density_xii_phiin_phitaxb.mat
```
Each figure regenerates in seconds.

### Option B (cold) — rerun the Monte Carlo exercises from scratch (~18 hours total)
```matlab
cd 05_robustness_priors/experiments
main_density               % ~9 hours; saves results_density_3kappas.mat
main_density_change_ss     % ~9 hours; saves results_density_xii_phiin_phitaxb.mat
cd ../figures
make_Figure5
make_Figure6
```

Both `main_density.m` and `main_density_change_ss.m` in this package have been modified to seed the random number generator with `rng(0)` at the start. This ensures the regenerated draws are reproducible going forward. **The paper's original Figures 5 and 6 were produced with unseeded draws**, so the regenerated figures will be statistically similar but not byte-identical.

## Reported results

Both figures display the 95% interval (shaded blue band) for 15 endogenous variables over the first 40 years of the carbon-tax transition, with the uncertainty coming from uniform priors over difficult-to-identify parameters:

- Figure 5: priors on adjustment-cost parameters `KAPPAK ∈ U(-5,-0.05)`, `KAPPASG ∈ U(-5,-0.05)`, `KAPPAP ∈ U(10,25)`.
- Figure 6: priors on `XII ∈ U(0.55,0.7)`, `PHIIN ∈ U(0.85,1)`, `PHITAXB ∈ U(0.75,0.85)`.

## Why the intervals are similar to the paper's

The qualitative patterns (shape of the 95% band, variables that are tight vs. wide, medium-run convergence to new steady state) are determined by the model's structure and the prior ranges — not by the specific random draws. Two different seeded runs with the same priors and same number of draws produce statistically equivalent bands.
