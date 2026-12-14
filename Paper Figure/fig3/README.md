# Figure 3. Firm-level AI adoption and privacy incidents

The three programs use linked firm, year and incident records from licensed data sources. Access is governed by the providers’ terms and the data availability statement in the manuscript. The public repository contains the analysis code. The 17 prepared data files listed below must be obtained separately by authorized researchers.

## Running the analysis

1. From a local copy of the repository, create `Paper Figure/fig3/data/`. Place the prepared DTA files directly in that directory. The crosswalks and identifiers must be consistent across files. Raw vendor downloads require additional preprocessing.
2. Start Stata SE/MP 17 or later in the repository root. Save any work in memory. The programs clear the current session and replace prior exports.
3. Run the following command. It checks for all 17 inputs before starting the regressions.

```stata
do run_empirical.do
```

The [panel runner](code/run.do) writes `fig3a`, `fig3b` and `fig3c` as PDF, PNG and GPH files in `outputs/plot_results/fig3/`. The file `fig3_run.log` records installed command versions and regression output. Keep licensed inputs and any restricted outputs outside public commits.

## Analysis programs

| Panel | Program | Quantity plotted |
|---|---|---|
| 3A | [Baseline regressions](code/fig3a_baseline_regressions.do) | General and generative AI estimates with 95% confidence intervals from long-difference PPML and 2SLS, firm-year PPML and OLS models |
| 3B | [Heterogeneity](code/fig3b_heterogeneity.do) | Interaction estimates by institutional ownership, prior incidents, product market competition and analyst coverage |
| 3C | [Incident costs](code/fig3c_incident_costs.do) | Mean and median market-value losses in millions of US dollars by tercile of change in pre-incident AI hiring intensity |

## Input files by panel

| Local filename | Panel(s) |
|---|---|
| `analysts_forecast.dta` | 3B |
| `control_variables.dta` | 3A, 3B |
| `control_variables_delta.dta` | 3A |
| `cost_estimate_privacy.dta` | 3C |
| `county_level_controls.dta` | 3A |
| `factset_geo_europe.dta` | 3A |
| `frac_soical_io.dta` | 3B |
| `gdpr_with_gvkey.dta` | 3A |
| `genai_panel2.dta` | 3A |
| `lightcast_compustat_annual.dta` | 3A, 3B |
| `previous_incidents.dta` | 3B |
| `prodmktfluid.dta` | 3B |
| `social_incidents_compustat.dta` | 3C |
| `social_incidents_compustat_freq(panel).dta` | 3A, 3B |
| `social_incidents_compustat_freq.dta` | 3A |
| `temp5.dta` | 3C |
| `uni_iv.dta` | 3A |

## Software

The original analysis environment used Stata 18 MP. The panel runner checks for each command listed below and reports any missing dependency. The versions are those recorded by the authors.

| Stata package | Version |
|---|---|
| grstyle | 1.1.1 |
| coefplot | 1.8.6 |
| ppmlhdfe | 2.3.0 |
| ftools | 2.49.1 |
| reghdfe | 6.12.5 |
| ivreghdfe | 1.1.3 |
| ivreg2 | 4.1.12 |
| ranktest | 2.0.04 |
| egenmore | `_gxtile` 2.1 |

If needed, install missing packages from Stata using `ssc install` followed by the package name. The `_gxtile` command is included in `egenmore`.
