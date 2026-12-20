# Code for: Bayesian Estimation of a Small-Scale New Keynesian Model with Heterogeneous Expectations

This repository contains the MATLAB code and data for:

> Elias, Christopher J. (2022). "Bayesian Estimation of a Small-Scale New Keynesian Model with Heterogeneous Expectations." *Macroeconomic Dynamics*, 26(4), 920–944. https://doi.org/10.1017/S1365100520000401

The article was published online in 2020 and in the journal issue in 2022.

The paper estimates a small-scale New Keynesian model with constant gain adaptive learning on U.S. data for three periods: 1954Q3–1979Q4 (pre-Great Moderation), 1980Q1–2007Q4 (Great Moderation) and 1954Q3–2007Q4 (pre-Great Recession). In the heterogeneous expectations model (HE in the paper, `ALHE3` in the code) there are three types of agents: type A forecasts with both shocks, type B with the demand shock only and type C with the supply shock only. In the homogeneous expectations model (`AL`) all agents are type A. The paper reports the posterior estimates of the HE model, compares the two models by their marginal likelihoods, and repeats the estimation with an HP-filtered output gap, with survey expectations as observables, and with a contemporaneous monetary policy rule.

## Requirements

- MATLAB with the Statistics and Machine Learning Toolbox and the Control System Toolbox.
- Dynare, only for the three `.mod` files, which are not needed for the tables.

## Contents

| Folder | Content | Tables |
|---|---|---|
| `NIPA Data` | The estimation with the output gap, inflation and the interest rate as observables | 2, 3, 4, A1, A2 |
| `Expectation Data` | The estimation with survey expectations of the output gap and inflation as observables | A3, A4 |
| `Alternative Taylor Rule` | The estimation with the contemporaneous monetary policy rule | A5, A6 |
| `Data` | The data workbooks `SNK Data.xlsx` and `SNK Data Expectation.xlsx`, with the source series and their transformations | |
| `Results` | The workbooks `Bayes Factor.xlsx` and `Forecast Performance.xlsx`, with the numbers behind Tables 3, 4, A2, A4 and A6 | |

Each of the first three folders has one folder per model. Each model folder is self-contained, and its scripts are run from inside it.

| Model folder | Model | File prefix |
|---|---|---|
| `AL` | Adaptive learning, homogeneous expectations | `snk_al` |
| `ALHE3` | Adaptive learning, three agent types (HE in the paper) | `snk_alhe3` |
| `ALHE1`, `ALHE2` | Adaptive learning with two agent types; not reported in the paper | `snk_alhe1`, `snk_alhe2` |
| `RE` | Rational expectations, with a Dynare file in `RE/Dynare`; not reported in the paper | `snk_re` |

`Alternative Taylor Rule` has only `AL`, `ALHE3` and `RE`. The main files in a model folder, where `<prefix>` is the prefix in the table above:

| File | Purpose |
|---|---|
| `<prefix>_main.m` | Main script: Random Walk Metropolis-Hastings draws, posterior means, 90 percent intervals, log marginal likelihood, plots of the draws and convergence diagnostics. |
| `<prefix>_load_data_set.m` | Loads the data for the chosen sample and sets the starting values, the priors and the proposal settings. |
| `snk_data_*.mat` | Quarterly U.S. data for the three samples. |
| `<prefix>_sigma_hat_<sample>.csv` | Covariance matrix of the Metropolis-Hastings proposal distribution. |

The other `.m` files are functions that the main script calls: the model equations and state-space form, the learning algorithm, the Kalman filter, the prior densities and the convergence diagnostics. `NIPA Data/ALHE3/snk_alhe3_generate_expectation_graphs.m` calculates the forecast errors of Table 4.

## How to run

**Estimation (Tables 2, 3 and A1 to A6).** Change to a model folder, set the sample near the top of the main script, and run it:

- `data_set_identifier`: 1 = pre-Great Moderation, 2 = Great Moderation, 3 = pre-Great Recession. The stored value differs from script to script, so set it before each run.
- `output_gap_identifier` (in `NIPA Data` only): 1 = output gap with the CBO estimate of potential output (main text, as stored), 2 = HP-filtered output gap (Tables A1 and A2).

For the HE model:

```matlab
snk_alhe3_main
posterior_table = [estimates_point(1,:)' estimates_interval']
log_marginal_likelihood
acceptance_rate
```

For the AL model the first line is `snk_al_main`. `posterior_table` has one row per parameter, with the posterior mean and the 5th and 95th percentiles. One run gives one column of a table. The log Bayes factor in Tables 3, A2, A4 and A6 is the difference between the log marginal likelihoods of the HE and AL models, divided by the natural logarithm of 10.

The main script starts with `clear`, draws two figures and saves nothing, so copy the values that you need before the next run. All main scripts are stored with 500,000 draws, a burn-in of 50 percent and random number seed 123.

**Forecast performance (Table 4).** Run `NIPA Data/ALHE3/snk_alhe3_generate_expectation_graphs.m`. The parameter values are typed near the top of the script; as stored, they are the posterior means for the pre-Great Recession sample. For another sample, type its posterior means and set `data_set_identifier` in the script. The mean squared errors are in the variables `A_x_mean_squared_error`, `A_pi_mean_squared_error` and the same for `B` and `C`.

**Run time.** One estimation run of 500,000 draws takes between half an hour and two hours, depending on the sample. The Table 4 script takes a few seconds.

## Notes

- The Dynare files are for the rational expectations version of the model and are not needed for the tables.
- `gensys.m`, `qzdiv.m` and `qzswitch.m` (Christopher A. Sims), `apm.m`, `momentg.m` and `chis_prb.m` (James P. LeSage) and `gewconv_diagnostic.m` were written by others.
- The tag `v1.0.0` is the code as it was when the paper was published. Since then, `output_gap_identifier` in the main scripts of `NIPA Data` was changed from 2 to 1 (the main-text setting), five folders with the code of the first draft of the paper were removed, and the Dynare files and the workbooks in `Data` and `Results` were added.

## Citation and license

If you use this code, please cite the paper above; the details are in `CITATION.cff`. The author's code is released under the MIT License; see `LICENSE`. The license does not cover the files by other authors named above.
