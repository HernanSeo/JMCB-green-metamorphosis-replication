# Requirements

## Software

| Software | Version tested | Notes |
|---|---|---|
| MATLAB | R2024b | R2021a or later should work. Tested on Windows 11 x64 |
| Dynare | 5.0 | Must be on the MATLAB path before running any driver. Install from [https://www.dynare.org/](https://www.dynare.org/) |
| Optimization Toolbox | (MATLAB) | Provides `fmincon`, required for every Ramsey optimization |

## Setup

1. Install MATLAB and the Optimization Toolbox.
2. Install Dynare 5.0.
3. Add Dynare to the MATLAB path (typical Windows location: `C:\Program Files\Dynare\5.0\matlab`). For example, in MATLAB:
   ```matlab
   addpath('C:\Program Files\Dynare\5.0\matlab');
   ```
4. Navigate to the replication package:
   ```matlab
   cd path/to/AiraudoPappaSeoane_JMCB_replication
   ```
5. Run `REPLICATE` (see `README.md` for fast vs. full-resolve options).

## Expected run time

| Mode | Wall time |
|---|---|
| Fast (re-use saved optima, regenerate figures/tables) | ~5 minutes |
| Full re-solve of baseline (6 optimizations) | ~30 minutes |
| Full re-solve of sensitivity (48 optimizations) | ~5 hours |
| Full package (everything) | ~6 hours |

The sensitivity re-solve is the dominant cost because each optimization involves many Dynare evaluations. Shipping the saved `optimal_results.mat` files makes fast replication practical for a reviewer.

## Disk footprint

- Source code and pre-computed results: ~100 MB
- Output figures and tables: ~1 MB
- Dynare-compiled `+model_energy/` directories (regenerated on first run per folder): ~200 MB total

## Known compatibility notes

- Dynare 6.x has not been tested with this code. Some minor syntax adjustments may be required.
- Running on macOS or Linux should work, but the top-level driver uses forward-slash paths which MATLAB accepts on all platforms.
