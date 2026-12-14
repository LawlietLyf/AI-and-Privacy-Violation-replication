* Figure 3. Run only with the locally prepared, licensed inputs.
* The public workflow is independent of these files.
version 17.0
set more off
confirm file "Paper Figure/fig3/code/run.do"
local missing_inputs 0
capture confirm file "Paper Figure/fig3/data/analysts_forecast.dta"
if _rc {
    display as error "Missing input: analysts_forecast.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/control_variables.dta"
if _rc {
    display as error "Missing input: control_variables.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/control_variables_delta.dta"
if _rc {
    display as error "Missing input: control_variables_delta.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/cost_estimate_privacy.dta"
if _rc {
    display as error "Missing input: cost_estimate_privacy.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/county_level_controls.dta"
if _rc {
    display as error "Missing input: county_level_controls.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/factset_geo_europe.dta"
if _rc {
    display as error "Missing input: factset_geo_europe.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/frac_soical_io.dta"
if _rc {
    display as error "Missing input: frac_soical_io.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/gdpr_with_gvkey.dta"
if _rc {
    display as error "Missing input: gdpr_with_gvkey.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/genai_panel2.dta"
if _rc {
    display as error "Missing input: genai_panel2.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/lightcast_compustat_annual.dta"
if _rc {
    display as error "Missing input: lightcast_compustat_annual.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/previous_incidents.dta"
if _rc {
    display as error "Missing input: previous_incidents.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/prodmktfluid.dta"
if _rc {
    display as error "Missing input: prodmktfluid.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/social_incidents_compustat.dta"
if _rc {
    display as error "Missing input: social_incidents_compustat.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/social_incidents_compustat_freq(panel).dta"
if _rc {
    display as error "Missing input: social_incidents_compustat_freq(panel).dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/social_incidents_compustat_freq.dta"
if _rc {
    display as error "Missing input: social_incidents_compustat_freq.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/temp5.dta"
if _rc {
    display as error "Missing input: temp5.dta"
    local missing_inputs 1
}
capture confirm file "Paper Figure/fig3/data/uni_iv.dta"
if _rc {
    display as error "Missing input: uni_iv.dta"
    local missing_inputs 1
}

if `missing_inputs' {
    display as error "See Paper Figure/fig3/README.md for input requirements."
    exit 601
}

do "Paper Figure/fig3/code/run.do"
confirm file "outputs/plot_results/fig3/fig3a.pdf"
confirm file "outputs/plot_results/fig3/fig3a.png"
confirm file "outputs/plot_results/fig3/fig3a.gph"
confirm file "outputs/plot_results/fig3/fig3b.pdf"
confirm file "outputs/plot_results/fig3/fig3b.png"
confirm file "outputs/plot_results/fig3/fig3b.gph"
confirm file "outputs/plot_results/fig3/fig3c.pdf"
confirm file "outputs/plot_results/fig3/fig3c.png"
confirm file "outputs/plot_results/fig3/fig3c.gph"
