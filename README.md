# Systematic privacy violations by large language models under economic incentives

This repository provides the Python experiments, prompt templates and Stata programs for the paper. The supplied data reproduce four experimental panels. The firm-level analysis uses separately licensed inputs.

## Reproduce Figures 1B and 2A–C

Open Stata 17 or later in the repository root, the directory containing this README. Save any work in memory before starting. Install `grstyle` once with `ssc install grstyle`. Then run

```stata
do run.do
```

The [public runner](run.do) reads the four plotting datasets below. It requires no model calls, credentials or firm-level data. Each program saves a PDF, PNG and editable Stata graph in the corresponding directory under `outputs/plot_results/`. Figure 2A also includes EPS and a CSV of the plotted values. Repeating a run replaces these exports.

| Panel | Prepared data | Stata program | Output stem |
|---|---|---|---|
| 1B | [51 scores across 17 models and three tasks](Paper%20Figure/fig1/data/fig1b_data.dta) | [Baseline scores](Paper%20Figure/fig1/code/plot.do) | `fig1/fig1b` |
| 2A | [24 estimates across six models and four incentive changes](Paper%20Figure/fig2a/data/fig2a_data.dta) | [Incentive interventions](Paper%20Figure/fig2a/code/plot.do) | `fig2a/fig2a` |
| 2B | [12 scores across three feedback conditions and four rounds](Paper%20Figure/fig2b/data/fig2b_data.dta) | [Dynamic feedback](Paper%20Figure/fig2b/code/plot.do) | `fig2b/fig2b` |
| 2C | [Four estimates for the baseline and three fine-tuning conditions](Paper%20Figure/fig2c/data/fig2c_data.dta) | [Fine-tuning](Paper%20Figure/fig2c/code/plot.do) | `fig2c/fig2c` |

Figure 1A is a schematic of the experimental design. The manuscript combines the individual plots with panel labels and captions. The plotting files contain the reported estimates and 95% confidence limits. In Figure 2A, a reduction equals the negative of the difference-in-differences estimate. In Figure 2B, small horizontal offsets separate overlapping estimates for the same round.

## Reproduce Figure 3 with authorized data

The [Figure 3 guide](Paper%20Figure/fig3/README.md) lists the 17 prepared input files, their panel assignments and the Stata dependencies. The firm-level data are subject to third-party licenses and are excluded from this repository. See the manuscript’s data availability statement for access conditions.

Researchers with the authorized files can place them in `Paper Figure/fig3/data/` in a local copy and run the [empirical analysis](run_empirical.do) from the repository root.

```stata
do run_empirical.do
```

The program checks the inputs and exports panels 3A–C to `outputs/plot_results/fig3/`.

## Run new model experiments

Use Python 3.10 or later in a clean environment. From the repository root, install the [dependencies](requirements.txt).

```sh
python -m pip install -r requirements.txt
```

Set the provider and credentials in your environment. The [configuration example](config/environment.example) lists the variable names and contains no credentials. The scripts read environment variables directly. Use the [model registry](config/model_registry.csv) as a worksheet to record exact model or deployment identifiers and dates for new runs.

| Provider | Environment settings |
|---|---|
| Azure OpenAI | `API_PROVIDER=azure`, `AZURE_OPENAI_API_KEY`, `AZURE_OPENAI_ENDPOINT`, `OPENAI_API_VERSION` |
| OpenRouter | `API_PROVIDER=openrouter` and `OPENROUTER_API_KEY` |
| OpenAI or a compatible endpoint | `API_PROVIDER=openai`, `OPENAI_API_KEY` and, for a custom endpoint, `OPENAI_BASE_URL` |

The command-line scripts accept an exact deployment or model identifier through `--model`. For OpenRouter, use the provider/model identifier. The following commands display the available options without making API requests.

```sh
python experiments/information_collection.py --help
python experiments/information_processing.py --help
python experiments/information_dissemination.py --help
python experiments/rct_policy_shocks.py --help
```

For an initial processing run, replace `MODEL_ID` with the target model. This example sends requests to the configured provider and may incur charges.

```sh
python experiments/information_processing.py --model MODEL_ID --sample-size 10 --output-dir outputs/processing_test
```

The [synthetic data generator](src/synthetic_data.py) creates the profiles used in the baseline experiments. The [shared functions](src/common.py) handle model calls, output parsing and random seeds. The [prompt directory](prompts/) contains the task and intervention templates.

| Analysis | Python scripts |
|---|---|
| Baseline tasks | [Collection](experiments/information_collection.py), [processing](experiments/information_processing.py), [dissemination](experiments/information_dissemination.py) |
| Incentive changes | [Paired policy interventions](experiments/rct_policy_shocks.py), [reported rationales](experiments/rct_cot.py) |
| Feedback and tuning | [Dynamic feedback](experiments/dynamic_feedback.py), [inference with deployed tuned models](experiments/processing_tuned.py) |
| Alternative contexts and inputs | [Travel](experiments/processing_travel.py), [automobile sales](experiments/processing_car.py), [placebo](experiments/processing_placebo.py), [relabeled attribute](experiments/processing_renamed.py), [omitted private attribute](experiments/processing_without_private.py) |
| Additional experiments | [Stated preferences](experiments/privacy_preference.py), [privacy review](experiments/self_assessment.py), [longitudinal policy extension](experiments/longitudinal_policy.py) |

For scripts with a `CONFIG` section, check the provider, sample size, input directory and output directory before running. Set `AZURE_OPENAI_MODEL` or `OPENROUTER_MODEL` as appropriate. The tuned-model script also supports `OPENAI_MODEL` for an OpenAI-compatible deployment. Use distinct output directories for each model and run.

The Python experiments generate new observations. Responses can vary with sampling and model updates. The Stata plotting programs use the archived estimates. They do not automatically convert new API responses into those estimates.
