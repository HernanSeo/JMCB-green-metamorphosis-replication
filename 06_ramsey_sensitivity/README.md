# 02_ramsey_sensitivity — Sensitivity of the Ramsey benchmarks

**Paper reference:** Section 5.1 "Robustness of the Ramsey benchmarks" and Appendix `app:ramsey_sensitivity` Tables `tab:params_epsilonn`, `tab:params_omegag`, `tab:params_xii`, `tab:params_thetapub`, and Figure `fig:ramsey_sensitivity`.

This folder re-solves the constrained Ramsey problem for all six policy scenarios under alternative calibrations of four structural parameters.

| Parameter | Baseline | Low  | High | Range |
|---|---|---|---|---|
| `EPSILONN` ($\varepsilon$) | baseline | baseline $\times\,0.80$ | baseline $\times\,1.20$ | $\pm 20\%$ |
| `OMEGAG` ($\Omega$)        | baseline | baseline $\times\,0.80$ | baseline $\times\,1.20$ | $\pm 20\%$ |
| `XII` ($\xi$)              | baseline | baseline $\times\,0.80$ | baseline $\times\,1.20$ | $\pm 20\%$ |
| `THETAPUB` ($\gamma$)      | baseline | baseline $\times\,0.90$ | baseline $\times\,1.10$ | $\pm 10\%$ |

The narrower range for `THETAPUB` reflects convergence failures in the Investment-Only scenario when the parameter is pushed $\pm 20\%$ (documented in the paper footnote).

---

## Contents

```
02_ramsey_sensitivity/
├── EPSILONN/
│   ├── low/                          # epsilon = baseline x 0.80
│   │   ├── Exp1_Tax/ ... Exp6_All_Three/
│   │   └── all_results.mat           # aggregate from the 6 Exp folders
│   └── high/                         # epsilon = baseline x 1.20
├── OMEGAG/
│   ├── low/
│   └── high/
├── XII/
│   ├── low/
│   └── high/
├── THETAPUB/
│   ├── low/                          # theta_pub = baseline x 0.90
│   └── high/                         # theta_pub = baseline x 1.10
├── run_all_sensitivity.m             # driver: runs 48 optimizations
├── aggregate_calibration.m           # helper: collects 6 Exp*/ into all_results.mat
├── generate_welfare_figure.m         # produces Figure fig:ramsey_sensitivity
├── generate_parameter_tables.m       # produces the four appendix parameter tables
└── README.md
```

Each `ExpN_*/` folder has the same contents as the baseline version (see `../01_ramsey_baseline/README.md`), except `model_energy.mod` embeds the perturbed value of the relevant parameter.

---

## How to replicate

### Option A: regenerate figure and tables from saved `.mat` files (fast, ~1 min)
```matlab
cd 02_ramsey_sensitivity
generate_welfare_figure      % -> ../outputs/figures/Figure_Welfare_Ramsey_sensitivity.pdf
generate_parameter_tables    % -> ../outputs/tables/table_{epsilonn,omegag,xii,thetapub}.tex
```

### Option B: re-run all 48 optimizations (slow, several hours)
```matlab
cd 02_ramsey_sensitivity
run_all_sensitivity          % re-solves every scenario under every calibration
generate_welfare_figure
generate_parameter_tables
```

### Option C: one calibration only
```matlab
cd 02_ramsey_sensitivity/EPSILONN/low
for scen = {'Exp1_Tax','Exp2_Subsidy','Exp3_Investment','Exp4_Tax_Subsidy','Exp5_Tax_Investment','Exp6_All_Three'}
    cd(scen{1}); run('optimize_ramsey_*.m'); cd('..');
end
run('../../aggregate_calibration.m')   % or just: aggregate_calibration
```

---

## Expected results

The welfare ranking of policies is preserved across every calibration: Investment-Only is dominated by Subsidy-Only, which is dominated by Tax-based scenarios, with Tax + Investment (and All Three) at the top. Optimal policy parameters adjust in economically interpretable ways (higher $\xi$ lowers the optimal tax; lower $\Omega$ raises both the optimal tax and required supply-side effort; higher $\gamma$ reduces the optimal investment level in the Investment-Only scenario).

Specific numbers are reported in the paper's appendix tables.
