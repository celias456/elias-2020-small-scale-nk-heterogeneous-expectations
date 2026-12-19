# Replication package: Bayesian Estimation of a Small-Scale New Keynesian Model with Heterogeneous Expectations

This repository contains the code and data for:

> Elias, Christopher J. (2022). "Bayesian Estimation of a Small-Scale New Keynesian Model with Heterogeneous Expectations." *Macroeconomic Dynamics*, 26(4), 920–944. https://doi.org/10.1017/S1365100520000401

The article was published online in 2020 and in the journal issue in 2022.

The paper estimates a small-scale New Keynesian model with constant gain adaptive learning on U.S. data for three periods: 1954Q3–1979Q4 (pre-Great Moderation), 1980Q1–2007Q4 (Great Moderation) and 1954Q3–2007Q4 (pre-Great Recession). In the heterogeneous expectations model (HE in the paper, `ALHE3` in the code) there are three types of agents: type A forecasts with both shocks, type B with the demand shock only and type C with the supply shock only. In the homogeneous expectations model (AL in the paper, `AL` in the code) all agents are type A. The paper reports the posterior estimates of the HE model, compares the two models by their marginal likelihoods, and repeats the estimation with an HP-filtered output gap, with survey expectations as observables, and with a contemporaneous monetary policy rule.

## Requirements

- MATLAB with the Statistics and Machine Learning Toolbox (`mvnrnd`, `unifrnd`, `normrnd`, `chi2inv`) and the Control System Toolbox (`dlyap`, called by `kalman_filter_initialize.m`).
- Dynare is needed only for the three `.mod` files, which are not part of the replication steps; see [Dynare files](#dynare-files).

The results in the paper were most likely produced with MATLAB R2018a or R2019b on Windows 10: figure files that the author saved between October and December 2019 name these two releases. The release was not recorded with the results. This package was tested with MATLAB R2025a on Windows 11. See [Verification](#verification) for what was tested.

## Contents

| Folder | Content | Tables |
|---|---|---|
| `NIPA Data` | The estimation with the output gap, inflation and the interest rate as observables | 2, 3, 4, A1, A2 |
| `Expectation Data` | The estimation with the expected output gap and expected inflation from the Survey of Professional Forecasters as observables | A3, A4 |
| `Alternative Taylor Rule` | The estimation with the contemporaneous monetary policy rule | A5, A6 |
| `Data` | The author's two data workbooks | |
| `Results` | The author's two results workbooks; see [Results workbooks](#results-workbooks) | 3, 4, A2, A4, A6 |

Each of the first three folders has one folder per model. Each model folder is self-contained, and its scripts are run from inside it.

| Model folder | Model | File prefix |
|---|---|---|
| `AL` | Adaptive learning, homogeneous expectations (AL in the paper) | `snk_al` |
| `ALHE3` | Adaptive learning, three agent types (HE in the paper) | `snk_alhe3` |
| `ALHE1` | Adaptive learning, agent types A and B only; not reported in the paper | `snk_alhe1` |
| `ALHE2` | Adaptive learning, agent types A and C only; not reported in the paper | `snk_alhe2` |
| `RE` | Rational expectations; not reported in the paper | `snk_re` |

`Alternative Taylor Rule` has only `AL`, `ALHE3` and `RE`.

The files in a model folder, where `<prefix>` is the prefix in the table above:

| File | Purpose |
|---|---|
| `<prefix>_main.m` | Main script. Draws from the posterior distribution with the Random Walk Metropolis-Hastings algorithm, then calculates the posterior means, the 90 percent intervals and the log marginal likelihood, draws histograms and trace plots of the draws, and calculates convergence diagnostics. |
| `<prefix>_load_data_set.m` | Loads the data for the chosen sample and sets the starting values, the priors and the scaling parameter and covariance matrix of the proposal distribution. |
| `<prefix>_random_walk_metropolis_hastings_algorithm.m`, `<prefix>_log_posterior_calculate.m`, `log_prior_calculate.m`, `log_pdf_*.m` | Metropolis-Hastings algorithm, log posterior kernel and prior densities. |
| `<prefix>_build_state_space_matrices.m`, `snk_re_build_state_space_matrices.m` | Model equations and state-space form. The second file gives the rational expectations solution, which every model checks for determinacy. |
| `<prefix>_estability.m`, `<prefix>_initialize_learning.m`, `recursive_least_squares_adaptive_learning_algorithm.m` | Heterogeneous expectations equilibrium (HEE) and its E-stability, initial beliefs, and the constant gain learning algorithm (not in `RE`). |
| `kalman_filter.m`, `kalman_filter_initialize.m` | Kalman filter for the likelihood. |
| `bayesian_estimates.m`, `modified_harmonic_mean.m` | Posterior means and intervals; log marginal likelihood by the modified harmonic mean. |
| `<prefix>_posterior_distributions.m`, `<prefix>_trace_plots.m`, `gewconv_diagnostic.m`, `apm.m`, `momentg.m`, `chis_prb.m` | Histograms of the draws, trace plots and Geweke convergence diagnostics. |
| `gensys.m`, `qzdiv.m`, `qzswitch.m` | Solution of the linear rational expectations model. Third-party code; see [Third-party code](#third-party-code). |
| `snk_data_*.mat` | Data; see [Data](#data). |
| `<prefix>_sigma_hat_<sample>.csv` | Covariance matrix of the proposal distribution; see [Data](#data). |

Scripts that are not main scripts:

- `NIPA Data/ALHE3/snk_alhe3_generate_expectation_graphs.m` calculates the mean squared forecast errors of Table 4 and draws six figures of the agents' forecasts, which are not in the article.
- `snk_alhe3_estability_simulation.m` (in the three `ALHE3` folders) simulates the model with decreasing gain learning at parameter values that are typed in the script and plots the agents' beliefs.
- `snk_ree.m` (in `NIPA Data/ALHE3` and in the three `RE` folders) calculates the rational expectations solution at parameter values that are typed in the script.

No result in the article comes from the last two scripts.

## Data

### Observed series

The data are quarterly U.S. series. Appendix B of the paper describes the sources and the transformations. The `.mat` files hold the series that the models use.

| Folder | File | Variables | Rows | Observations (rows 2 to the last row) |
|---|---|---|---|---|
| `NIPA Data` | `snk_data_pre_great_moderation.mat` | `GAP`, `INFL`, `INT`, `GAP_HP` | 103 | 1954Q3–1979Q4 |
| | `snk_data_great_moderation.mat` | | 113 | 1980Q1–2007Q4 |
| | `snk_data_pre_great_recession.mat` | | 215 | 1954Q3–2007Q4 |
| `Expectation Data` | `snk_data_pre_great_moderation_expectation.mat` | `EGAP`, `EINFL`, `INT` | 46 | 1968Q4–1979Q4 |
| | `snk_data_great_moderation_expectation.mat` | | 113 | 1980Q1–2007Q4 |
| | `snk_data_pre_great_recession_expectation.mat` | | 158 | 1968Q4–2007Q4 |
| `Alternative Taylor Rule` | the three file names of `NIPA Data` | `GAP`, `INFL`, `INT` | 103, 113, 215 | as in `NIPA Data` |

`GAP` is the output gap with the potential output estimate of the Congressional Budget Office, `GAP_HP` is the output gap with HP-filtered real GDP as potential output, `INFL` is inflation, `INT` is the federal funds rate, and `EGAP` and `EINFL` are the expected output gap and expected inflation. Each series has its sample mean removed. The first row of each file is zeros and is not used (`first_observation = 2`).

Data files with the same name are the same in all model folders of `NIPA Data`, and likewise in `Expectation Data` and in `Alternative Taylor Rule`.

**Two versions of the data files.** The files in `Alternative Taylor Rule` and in `NIPA Data/RE/Dynare` are an older version of the files in the model folders of `NIPA Data`: they were created on 10 October 2019, and those in the model folders of `NIPA Data` on 16 November 2019. For the samples 1954Q3–1979Q4 and 1954Q3–2007Q4 the series `GAP`, `INFL` and `INT` are equal in the two versions. For 1980Q1–2007Q4 they are not: in the older file `GAP` is lower by 0.0158 and `INT` is lower by 0.0637 in every quarter, so that these two series have sample means of −0.0158 and −0.0637 and not zero. `INFL` is equal. The older file has no `GAP_HP`.

**The Great Moderation columns of Tables 2 and 3 were estimated with the older file**, not with the file that is stored in `NIPA Data/AL` and `NIPA Data/ALHE3`; see [Step 1](#step-1-estimation-tables-2-3-and-a1-to-a6) and [Verification](#verification).

### Data workbooks

`Data/SNK Data.xlsx` and `Data/SNK Data Expectation.xlsx` are the author's data workbooks. Each has the sheets `Full Data Set`, `Pre Great Moderation`, `Great Moderation` and `Pre Great Recession`, with the source series, the formulas of the transformations and the series with the sample mean removed.

- The series `GAP`, `INFL`, `INT` and `GAP_HP` in `SNK Data.xlsx` are equal to the series in the `NIPA Data` files, and the series `EGAP`, `EINFL` and `INT` in `SNK Data Expectation.xlsx` are equal to the series in the `Expectation Data` files, for all three samples (largest difference 0).
- No script reads the workbooks or writes the `.mat` files.
- In `SNK Data Expectation.xlsx` the HP filter is calculated by an Excel add-in (`HPFilter.xla`) that is not part of this repository. The workbook holds the values that the add-in returned.
- The copies in this repository differ from the author's files in two respects: the folder path that Excel stores inside a workbook was removed from both, and in `SNK Data Expectation.xlsx` the folder part of the link to the add-in was removed. All cells, formulas and stored values are unchanged.

The source files that the author downloaded are not in this repository:

| Series | Source |
|---|---|
| `GDPC1` real GDP, `GDPPOT` potential real GDP (CBO), `GDPDEF` GDP deflator, `FEDFUNDS` federal funds rate | FRED, Federal Reserve Bank of St. Louis |
| `NGDP2` (mean forecast of the level of nominal GDP, one quarter ahead), `PGDP2` and `PGDP3` (mean forecasts of the level of the GDP price index, one and two quarters ahead) | Survey of Professional Forecasters, Federal Reserve Bank of Philadelphia |

The values of these series that the author used are in the workbooks.

### Results workbooks

`Results/Bayes Factor.xlsx` and `Results/Forecast Performance.xlsx` are the author's records of two sets of results. No script reads or writes them.

- `Bayes Factor.xlsx` has one sheet for each of Tables 3, A2, A4 and A6 (`NIPA Data`, `HP Filter`, `Expectation Data`, `Alternative MP Rule`). Each sheet holds the log marginal likelihoods of the AL and HE models (`ALHE` in the workbook) as printed in the paper, with one decimal place, and the formulas that give the log Bayes factor.
- `Forecast Performance.xlsx` holds, for the three samples, the mean squared forecast errors of Table 4 with four decimal places and the variances of the forecasts, which are not in the article. They are the variables `*_mean_squared_error` and `*_forecast_variance` of `NIPA Data/ALHE3/snk_alhe3_generate_expectation_graphs.m`.
- The copies in this repository differ from the author's files in one respect: the folder path that Excel stores inside a workbook was removed. All cells, formulas and stored values are unchanged.

### Starting values, priors and proposal covariance

- The starting values and the priors are typed in `<prefix>_load_data_set.m`, one block per sample. Each parameter is a row of four numbers: the starting value, the code of the prior distribution and its two hyperparameters. The codes are listed at the top of `log_prior_calculate.m`: 1 beta, 2 gamma, 3 normal, 4 inverse gamma, 5 uniform. A comment in the code says that the starting values are the values at the posterior mode, obtained from Dynare. The Dynare files describe the rational expectations model, which has no learning parameters; where the starting values of the learning parameters come from is not documented.
- The order of the parameters in the vector `theta` is the order of the rows of Tables 1, 2, A1, A3 and A5: σ_x, σ_π, σ_i, σ, β, κ, i_x, i_π, ρ_x, ρ_π, the gains of agent types A, B and C, and the proportions of agent types A and B. `ALHE3` has these 15 parameters; `AL` has the first 11; `ALHE1` has 13 (the gains of A and B and the proportion of A); `ALHE2` has 13 (the gains of A and C and the proportion of A); `RE` has the first 10.
- `<prefix>_sigma_hat_<sample>.csv` is the covariance matrix of the Metropolis-Hastings proposal distribution. The loader makes it symmetric and the algorithm multiplies it by the square of the scaling parameter `c`, which is set for each sample in the loader. A comment in the code says that the matrices were obtained from Dynare. The block for the 10 parameters of the rational expectations model is equal to the matrix in the `RE` folder to within 0.00005. The rows and columns of the learning parameters have variances of 0.00003 for a gain and 0.0001 for a proportion and zero covariances; how these values were chosen is not documented.

### Saved draws

The main scripts save nothing to disk, and no saved draws are distributed with this package. With the settings given below, a run gives the same draws every time (random number seed 123).

## How to replicate

### Settings of the stored code

The sample and, in `NIPA Data`, the measure of the output gap are set in the main script. The main scripts in `NIPA Data` are stored with `output_gap_identifier = 1`, the output gap of the main text (Tables 2 and 3). In v1.0.0 they were stored with `output_gap_identifier = 2`, the HP-filtered output gap of Appendix A.1; this is the only change to a code file since v1.0.0. The stored sample differs from script to script, so set `data_set_identifier` before each run.

| Main script | `data_set_identifier`: line, stored value | `output_gap_identifier`: line, stored value |
|---|---|---|
| `NIPA Data/ALHE3/snk_alhe3_main.m` | line 25, 2 | line 30, 1 |
| `NIPA Data/AL/snk_al_main.m` | line 24, 1 | line 29, 1 |
| `NIPA Data/ALHE1/snk_alhe1_main.m`, `NIPA Data/ALHE2/snk_alhe2_main.m`, `NIPA Data/RE/snk_re_main.m` | line 25, 3 | line 30, 1 |
| `Expectation Data/ALHE3/snk_alhe3_main.m`, `Alternative Taylor Rule/ALHE3/snk_alhe3_main.m` | line 26, 3 | |
| `Expectation Data/AL/snk_al_main.m`, `Alternative Taylor Rule/AL/snk_al_main.m` | line 25, 3 | |
| `Expectation Data/ALHE1/snk_alhe1_main.m`, `Expectation Data/ALHE2/snk_alhe2_main.m` | line 26, 3 | |
| `Expectation Data/RE/snk_re_main.m`, `Alternative Taylor Rule/RE/snk_re_main.m` | line 25, 3 | |

- `data_set_identifier`: 1 = pre-Great Moderation, 2 = Great Moderation, 3 = pre-Great Recession.
- `output_gap_identifier`: 1 = CBO estimate of potential output (main text), 2 = HP filter (Appendix A.1).

All main scripts are stored with `seed = 123`, `number_draws = 500000` and `burn_proportion = 0.5`; the paper reports 500,000 draws and a burn-in of 50 percent.

The scaling parameter `c` of each sample is set in `<prefix>_load_data_set.m`. The stored values for the two models of the paper are:

| Loader | Pre-Great Moderation | Great Moderation | Pre-Great Recession |
|---|---|---|---|
| `NIPA Data/ALHE3`, CBO output gap | 0.2 (line 36) | 0.02 (line 71) | 0.32 (line 106) |
| `NIPA Data/ALHE3`, HP output gap | 0.3 (line 40) | 0.1 (line 75) | 0.15 (line 110) |
| `NIPA Data/AL`, CBO output gap | 0.47931 (line 36) | 0.43759 (line 67) | 0.1 (line 98) |
| `NIPA Data/AL`, HP output gap | 0.47931 (line 40) | 0.43759 (line 71) | 0.06 (line 102) |
| `Expectation Data/ALHE3` | 0.4 (line 30) | 0.15 (line 74) | 0.2 (line 118) |
| `Expectation Data/AL` | 0.3 (line 30) | 0.25 (line 66) | 0.2 (line 102) |
| `Alternative Taylor Rule/ALHE3` | 0.46987 (line 30) | 0.25 (line 74) | 0.25 (line 118) |
| `Alternative Taylor Rule/AL` | 0.46987 (line 30) | 0.4 (line 66) | 0.1 (line 102) |

The cases that were tested are the six with the CBO output gap and the pre-Great Moderation cases with the HP output gap and in `Expectation Data`. With the stored value the published numbers are reproduced in all of them except one: the pre-Great Recession run of `NIPA Data/ALHE3` with the CBO output gap (0.32). The two Great Moderation cases need the older data file. See [Verification](#verification).

### Step 1. Estimation (Tables 2, 3 and A1 to A6)

| Table | Model folder | Settings |
|---|---|---|
| 2 | `NIPA Data/ALHE3` | `output_gap_identifier = 1` (as stored); `data_set_identifier` = 1, 2, 3 for the three pairs of columns |
| 3 | `NIPA Data/AL` and `NIPA Data/ALHE3` | the same |
| A1 | `NIPA Data/ALHE3` | `output_gap_identifier = 2`; `data_set_identifier` = 1, 2, 3 |
| A2 | `NIPA Data/AL` and `NIPA Data/ALHE3` | the same |
| A3 | `Expectation Data/ALHE3` | `data_set_identifier` = 1, 2, 3 |
| A4 | `Expectation Data/AL` and `Expectation Data/ALHE3` | the same |
| A5 | `Alternative Taylor Rule/ALHE3` | `data_set_identifier` = 1, 2, 3 |
| A6 | `Alternative Taylor Rule/AL` and `Alternative Taylor Rule/ALHE3` | the same |

Set these values in the main script (the lines are in the table under [Settings of the stored code](#settings-of-the-stored-code)), change to the model folder and run the main script. For the HE model:

```matlab
snk_alhe3_main
posterior_table = [estimates_point(1,:)' estimates_interval']
log_marginal_likelihood
acceptance_rate
```

For the AL model the first line is `snk_al_main`.

- `posterior_table` has one row per parameter in the order of the rows of Table 2. Its columns are the posterior mean and the 5th and 95th percentiles of the draws after the burn-in.
- `log_marginal_likelihood` is the entry of Tables 3, A2, A4 and A6.
- The log Bayes factor in those tables is the difference between the log marginal likelihoods of the HE model and the AL model, divided by the natural logarithm of 10. For example, for the first pair of columns of Table 3:

```matlab
log_bayes_factor = log10(exp(-518.5 - (-551.6)))
```

One run gives one column of a table. The main script starts with `clear`, draws two figures and saves nothing, so copy the values that you need before the next run.

**Great Moderation columns of Tables 2 and 3.** These columns are reproduced only with the older version of the Great Moderation data file (see [Data](#data)). Before these two runs, in `NIPA Data/ALHE3` and in `NIPA Data/AL`, copy the older file over the stored one:

```matlab
copyfile('../RE/Dynare/snk_data_great_moderation.mat','snk_data_great_moderation.mat')
```

and restore the stored file afterwards:

```matlab
copyfile('../RE/snk_data_great_moderation.mat','snk_data_great_moderation.mat')
```

The older file has no HP-filtered output gap, so the runs for Tables A1 and A2 and the Table 4 script need the stored file.

### Step 2. Forecast performance (Table 4)

`NIPA Data/ALHE3/snk_alhe3_generate_expectation_graphs.m` calculates the forecasts of the three agent types at parameter values that are typed in lines 15 to 29 of the script, for the sample in line 39 (`data_set_identifier`) and the output gap measure in line 42 (`output_gap_identifier`, stored as 1). As stored, the script has the posterior means of the pre-Great Recession column of Table 2 and `data_set_identifier = 3`, and gives the third panel of Table 4. For the other two panels, type the posterior means of the matching column of Table 2 in lines 15 to 29 and set line 39 to 1 or 2. For the Great Moderation panel, type `gn_B = 0.0001;` in line 26; Table 2 prints this value as 0.000 (see [Verification](#verification)).

```matlab
snk_alhe3_generate_expectation_graphs
table_4 = [A_x_mean_squared_error A_pi_mean_squared_error B_x_mean_squared_error B_pi_mean_squared_error C_x_mean_squared_error C_pi_mean_squared_error]
```

The six values are in the order of the columns of Table 4.

### Run time

Times were measured on the test machine, except where the table says otherwise. A single session on its own was not timed.

| Step | Time |
|---|---|
| One estimation run of 500,000 draws, samples of 102 or 112 quarters | 48 to 50 minutes with two MATLAB sessions running at the same time; 54 to 63 minutes with six |
| One estimation run of 500,000 draws, sample of 214 quarters | 105 minutes with six MATLAB sessions running at the same time |
| One estimation run of 500,000 draws, sample of 45 quarters (`Expectation Data`) | 30 minutes with up to six sessions running at the same time |
| Table 4 script | a few seconds |

The workspace after an estimation run takes 7 to 18 MB if it is saved. Memory use was not measured.

## Verification

Checked on 18 December 2026 with MATLAB R2025a on Windows 11, on copies of this repository. The tables of the paper were read from the published article; the author's final manuscript has the same values. "The author's records" are the two workbooks in `Results`, the logs of the author's Dynare runs, and seven MATLAB workspaces that the author saved in October and November 2019. None of the seven is the run behind a published column. The logs and the workspaces are not part of this repository.

| Result | Status | How it was checked |
|---|---|---|
| Table 1 | Agrees with the code | Prior type and hyperparameters in every `<prefix>_load_data_set.m`, and the means and standard deviations that they imply |
| Table 2, pre-Great Moderation | Reproduced: 45 of 45 values | Step 1, full run |
| Table 2, Great Moderation | Reproduced with the older data file: 45 of 45 values. With the stored data file: 4 of 45; see below | Step 1, full runs with each file |
| Table 2, pre-Great Recession | **Not reproduced**: 11 of 45 values; the others differ by up to 0.116; see below | Step 1, full run |
| Table 3, log marginal likelihoods | 5 of 6 values reproduced, the two Great Moderation values with the older data file. HE, pre-Great Recession: −1089.9 against −1090.1 in the paper | Step 1, full runs of both models for the three samples |
| Table 3, log Bayes factors | 2 of 3 values reproduced. Pre-Great Recession: 14.7 against 14.6 in the paper; see below | The formula in step 1, with the log marginal likelihoods of the runs rounded to one decimal place |
| Table 4 | Reproduced: 18 of 18 values, with `gn_B = 0.0001` in the Great Moderation panel; see below | Step 2 for the three samples |
| Table A1 | Pre-Great Moderation: reproduced, 45 of 45 values. The other two samples were not tested | Step 1, full run |
| Table A2 | Pre-Great Moderation: both log marginal likelihoods and the log Bayes factor reproduced. The other two samples were not tested | Step 1, full runs of both models |
| Table A3 | Pre-Great Moderation: reproduced, 45 of 45 values. The other two samples were not tested | Step 1, full run |
| Table A4 | Pre-Great Moderation: both log marginal likelihoods and the log Bayes factor reproduced. The other two samples were not tested | Step 1, full runs of both models |
| Tables A5 and A6 | Not tested. The two main scripts run without error with 2,000 draws | |
| Table B1 | Not calculated by the code | |

"Reproduced" means equal at the number of decimal places printed in the paper. A "full run" has 500,000 draws.

**The full runs.** Twelve full runs were made, each on a copy of a model folder in which only the settings named here were changed:

| Folder | Settings | Acceptance rate | Log marginal likelihood | Paper |
|---|---|---|---|---|
| `NIPA Data/ALHE3` | CBO output gap, pre-Great Moderation | 0.394 | −518.547 | −518.5 |
| `NIPA Data/ALHE3` | CBO output gap, Great Moderation, older data file | 0.245 | −530.911 | −530.9 |
| `NIPA Data/ALHE3` | CBO output gap, Great Moderation, stored data file | 0.455 | −527.159 | |
| `NIPA Data/ALHE3` | CBO output gap, pre-Great Recession | 0.365 | −1089.855 | −1090.1 |
| `NIPA Data/AL` | CBO output gap, pre-Great Moderation | 0.308 | −551.635 | −551.6 |
| `NIPA Data/AL` | CBO output gap, Great Moderation, older data file | 0.225 | −531.367 | −531.4 |
| `NIPA Data/AL` | CBO output gap, Great Moderation, stored data file | 0.229 | −531.296 | |
| `NIPA Data/AL` | CBO output gap, pre-Great Recession | 0.230 | −1123.744 | −1123.7 |
| `NIPA Data/ALHE3` | HP output gap, pre-Great Moderation | 0.315 | −510.252 | −510.3 |
| `NIPA Data/AL` | HP output gap, pre-Great Moderation | 0.335 | −535.444 | −535.4 |
| `Expectation Data/ALHE3` | Pre-Great Moderation | 0.292 | −232.672 | −232.7 |
| `Expectation Data/AL` | Pre-Great Moderation | 0.291 | −240.833 | −240.8 |

Because of a time limit on single runs on the test machine, each chain was made in segments of 26 minutes: in the copy, `<prefix>_random_walk_metropolis_hastings_algorithm.m` was given extra lines that save the draws and the state of the random number generator at the end of a segment and continue from them in the next. The lines of the algorithm were not changed. For a chain of 3,000 draws, the run in segments and the run in one piece gave identical draws and identical results. The commands of steps 1 and 2 were also run exactly as written on a fresh copy of this repository, the estimation commands with `number_draws` set to 2,000. Two of the full runs (`NIPA Data/ALHE3` with the CBO output gap, pre-Great Moderation, and Great Moderation with the older data file) were then repeated in one piece on a fresh copy, following step 1 as written; they gave the same acceptance rates, log marginal likelihoods and posterior tables as the runs in segments.

The scaling parameter, the starting values, the seed and the number of draws were the stored ones in every run. Where a column is reproduced, all 45 printed values are equal, which indicates that the stored code gives the author's draws again in R2025a.

**Great Moderation columns of Tables 2 and 3: the data file.** With the Great Moderation data file that is stored in `NIPA Data/ALHE3` and `NIPA Data/AL`, the estimation does not give the published columns. With the older version of the file (see [Data](#data)) it gives them exactly. The two versions differ only by a constant in `GAP` (0.0158) and in `INT` (0.0637): in the older file these two series do not have a sample mean of exactly zero. The results with the stored file, in which they do, are:

| | Paper (older file) | Stored file |
|---|---|---|
| Posterior means, in the order of the rows of Table 2 | 0.931, 0.940, 0.796, 1.049, 0.989, 0.974, 0.210, 1.464, 0.959, 0.903, 0.089, 0.000, 0.025, 0.385, 0.244 | 0.729, 0.941, 0.939, 1.352, 0.993, 0.973, 0.235, 1.662, 0.951, 0.916, 0.083, 0.000, 0.057, 0.371, 0.274 |
| Log marginal likelihood, AL | −531.4 | −531.3 |
| Log marginal likelihood, HE | −530.9 | −527.2 |
| Log Bayes factor | 0.22 | 1.8 |
| Acceptance rate, HE | 0.245 | 0.455 |

The paper says that the scaling parameter is set to give an acceptance rate between 20 and 40 percent; with the stored file and the stored scaling parameter (0.02) the acceptance rate of the HE model is outside this range. No other value of the scaling parameter was tried with the stored file. The Great Moderation panel of Table 4 was calculated with the stored file (see below). The Great Moderation columns of Tables A1 and A2 need a file with the HP-filtered output gap, which the older file does not have; they were not tested. The model folders of `Alternative Taylor Rule` hold the older file; the Great Moderation columns of Tables A5 and A6 were not tested.

**Pre-Great Recession columns of Tables 2 and 3: not reproduced.** The AL model gives the published log marginal likelihood (−1123.744; −1123.7 in the paper). The HE model, with the stored scaling parameter of 0.32, does not give the published column:

| | Paper | This package |
|---|---|---|
| Posterior means, in the order of the rows of Table 2 | 0.505, 1.010, 1.156, 1.256, 0.990, 0.982, 0.778, 1.805, 0.949, 0.893, 0.015, 0.065, 0.054, 0.640, 0.037 | 0.522, 1.001, 1.150, 1.244, 0.990, 0.982, 0.818, 1.828, 0.949, 0.891, 0.015, 0.037, 0.046, 0.625, 0.041 |
| Log marginal likelihood, HE | −1090.1 | −1089.9 |
| Log Bayes factor | 14.6 | 14.7 |

The largest difference in the column is in the upper bound of the interval of i_x: 1.102 against 0.986 in the paper. The data file of this sample is the same in the two versions. The published column most likely comes from a run with a different scaling parameter, or with different starting values, from the ones that are stored; the author's records do not say which. No other setting was tried.

**Bayes factors.** `Results/Bayes Factor.xlsx` calculates each log Bayes factor from the two log marginal likelihoods rounded to one decimal place, as in the command in step 1. The Bayes factors printed in the twelve columns of Tables 3, A2, A4 and A6 are equal to this formula applied to the log marginal likelihoods printed in the same tables. With the log marginal likelihoods of the runs, rounded in the same way, the formula gives 14.4 and 0.22 for the first two Bayes factors of Table 3 (Great Moderation: older data file), 10.9 for the first of Table A2 and 3.5 for the first of Table A4, as in the paper, and 14.7 for the third of Table 3 (14.6 in the paper), because the log marginal likelihood of the HE model differs. From the unrounded values of the runs, the Great Moderation Bayes factor of Table 3 is 0.20.

**Table 4.** The script gives the published values for the pre-Great Moderation and pre-Great Recession panels when the posterior means are typed as printed in Table 2, with three decimal places. For the Great Moderation panel this gives 1.39, 1.53, 8.61, 23.53, 1.37 and 3.67, of which two agree with the paper (1.39, 1.54, 8.19, 21.66, 1.34, 3.67). Table 2 prints the gain of agent type B as 0.000; its posterior mean in the run that reproduces the column is 0.00003, and the upper bound of its interval is 0.0001. With `gn_B = 0.0001` the script gives all six published values, and the values of `Results/Forecast Performance.xlsx` to four decimal places. The script as stored also gives the six forecast variances of the pre-Great Recession panel of the workbook; the variances of the other two panels were not checked. The panel is calculated with the stored Great Moderation data file; with the older file, the values of the workbook were not obtained for any value of this gain that was tried (75 values between 0 and 0.002; the closest result differs by 0.07). The parameter values of this panel therefore come from the estimation with the older file, and the forecasts from the stored file.

**The IS equation in `NIPA Data`.** Equation (1) of the paper is x_t = Ê_t x_{t+1} − σ⁻¹(i_t − Ê_t π_{t+1}) + u^x_t, where Ê is the average of the expectations of the three agent types, weighted by their proportions. Expected inflation of every agent type therefore enters the output gap equation with a positive sign. In `snk_alhe3_build_state_space_matrices.m` in `NIPA Data/ALHE3` (lines 108 and 109; the same two lines are in `ALHE1` and `ALHE2`), expected inflation of type-A agents enters with a positive sign and expected inflation of type-B and type-C agents with a negative sign: the terms are `- (sigma^-1)*alpha_B*B_02*rho_x` and `- (sigma^-1)*(1-alpha_A-alpha_B)*C_02*rho_pi`. The functions `snk_alhe3_estability.m` in the same folder and `snk_alhe3_build_state_space_matrices.m` in `Expectation Data` and `Alternative Taylor Rule` have a positive sign for all three types. In the AL model the proportions of types B and C are zero, so the two terms vanish.

The HE results of Tables 2, 3, 4, A1 and A2 are the results of the code as stored, and this package reproduces them with it. The code was not changed. At the posterior means of Table 2, the log likelihood of the three samples is −496.09, −485.99 and −1058.95 with the code as stored and −526.67, −652.47 and −1113.51 with the two signs changed to positive (Great Moderation: stored data file). The model was not estimated again with the changed signs, so these numbers show only that the two signs matter for the likelihood, not how the estimates would change.

**Other differences between the article and the files.**

- Appendix B says that the samples with expectation data start in 1968Q1. The series in the data files and in the workbook start in 1968Q4.
- In v1.0.0 the main scripts in `NIPA Data` have the output gap setting of Appendix A.1, not that of the main text; see [Settings of the stored code](#settings-of-the-stored-code).

**Other scripts.**

- All 13 main scripts run without error in R2025a as stored, with `number_draws` set to 2,000: the five models in `NIPA Data` and in `Expectation Data` and the three in `Alternative Taylor Rule`. The five in `NIPA Data` were run with both settings of the output gap.
- `snk_alhe3_estability_simulation.m` (three folders) and `snk_ree.m` (four folders) run without error as stored.
- No function that the code calls is missing in R2025a. Nothing in the code had to be changed for it to run.

**Not tested.**

- The Great Moderation and pre-Great Recession columns of Tables A1 to A4, and Tables A5 and A6 as a whole.
- Full runs of the `ALHE1`, `ALHE2` and `RE` models, which the paper does not report.
- The estimation of the HE model with a positive sign for all three agent types in the IS equation.
- Other values of the scaling parameter for the pre-Great Recession column of Table 2.
- The convergence diagnostics, the histograms and the trace plots, beyond the fact that they are produced without error.
- The code on macOS or Linux.

## Dynare files

`NIPA Data/RE/Dynare/snk.mod`, `Expectation Data/RE/Dynare/snk_expectation.mod` and `Alternative Taylor Rule/RE/Dynare/snk_ATR.mod` are Dynare model files for the rational expectations version of the three specifications. They are not needed to produce the tables. Comments in the files say what the author used them for: to compare the solution and the value of the log posterior with the MATLAB code, and to get the posterior mode and the covariance matrix of the proposal distribution. The `.mat` files next to each `.mod` file are the data files that its `estimation` commands name; in `NIPA Data/RE/Dynare` they are the older version of the data files (see [Data](#data)).

As stored, the active `estimation` command is:

| File | Sample | Command |
|---|---|---|
| `snk.mod` | Pre-Great Moderation | Mode search (`mode_compute=6`), then 500,000 Metropolis-Hastings draws |
| `snk_expectation.mod` | Pre-Great Recession | Mode search (`mode_compute=6`), no draws |
| `snk_ATR.mod` | Pre-Great Moderation | Value of the log posterior at the initial parameter values (`mode_compute=0`), no draws |

The commands for the other samples are commented out.

The logs of the author's runs name Dynare 4.5.7. The files were tried with Dynare 6.5 and MATLAB R2025a: with the `matlab` folder of Dynare on the MATLAB path, change to the folder and run

```matlab
dynare snk
```

or `dynare snk_expectation`, or `dynare snk_ATR`. All three files are preprocessed without error and the Blanchard-Kahn rank condition is verified.

- `snk_ATR.mod` finishes in a few seconds. The initial value of the log posterior is −771.1302.
- `snk_expectation.mod` finishes in about three minutes. At the mode it reports 706.821 for minus the log posterior and −731.506 for the log data density (Laplace approximation). The author's log has 706.750 and −730.202.
- `snk.mod` reports 524.923 for minus the log posterior at the mode and −547.813 for the log data density (Laplace approximation); the author's log has 529.335 and −550.187. It then made the 500,000 draws with an acceptance rate of 29.7 percent. The run was stopped after ten minutes, before Dynare had finished processing the draws.

The differences from the author's logs were not investigated. The mode search with `mode_compute=6` uses random numbers, and the Dynare versions differ.

## Third-party code

These files were written by others and are included because the code calls them. They are not covered by the license of this repository; the rights remain with their authors.

- `gensys.m`, `qzdiv.m` and `qzswitch.m`, by Christopher A. Sims (in every model folder). The headers of `qzdiv.m` and `qzswitch.m` carry the notice "Copyright: C.A. Sims, 1996, Yale University".
- `apm.m`, `momentg.m` and `chis_prb.m`, by James P. LeSage (in every model folder). The headers of the first two say that they draw on MATLAB programs by Siddhartha Chib.
- `gewconv_diagnostic.m` (in every model folder). The file names no author; its comments refer to the defaults of Dynare.

Some of the author's functions follow published sources, which their comments name: `kalman_filter.m`, `kalman_filter_initialize.m` and `modified_harmonic_mean.m` follow Herbst and Schorfheide, *Bayesian Estimation of DSGE Models*; `recursive_least_squares_adaptive_learning_algorithm.m` follows Evans and Honkapohja, *Learning and Expectations in Macroeconomics*; `log_pdf_inverse_gamma_1.m` takes the density from the YADA manual.

## Versions

- **v1.0.0** is the code as it was when the paper was published.
- Changes since v1.0.0:
  - Changed: `output_gap_identifier` in the five main scripts of `NIPA Data`, from 2 (Appendix A.1) to 1 (main text). No other code file, and no data file or parameter file, was changed.
  - Removed: the folders `Model - Homogeneous AL`, `Model - Heterogeneous AL Version 1`, `Version 2` and `Version 3`, and `Model - RE`. They hold the code of the first draft of the paper (2018), which had two agent types, a sample of 1954Q3–2017Q4 and different priors. No result in the article comes from that code. The folders remain in v1.0.0.
  - Added: the three Dynare model files with the data files that they name (`NIPA Data/RE/Dynare`, `Expectation Data/RE/Dynare`, `Alternative Taylor Rule/RE/Dynare`), the two data workbooks in `Data`, the two results workbooks in `Results`, a license, a citation file and a `.gitignore` file. This README replaces the short one of v1.0.0.

## Citation

If you use this code, please cite the paper above. Citation metadata is in `CITATION.cff`.

## License

The author's code is released under the MIT License; see `LICENSE`. See [Third-party code](#third-party-code) for the files it does not cover.
