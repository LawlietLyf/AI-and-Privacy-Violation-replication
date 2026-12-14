* Figure 3A-C: run the supplied analyses and export their base graphs.
* Run from the repository root. No model API is called.
version 17.0
clear all
set more off
foreach command in grstyle ppmlhdfe coefplot ftools reghdfe ivreghdfe ivreg2 ranktest _gxtile {
    capture which `command'
    if _rc {
        display as error "Missing command: `command'. Follow Paper Figure/fig3/README.md."
        exit 499
    }
}
capture mkdir "outputs"
capture mkdir "outputs/plot_results"
capture mkdir "outputs/plot_results/fig3"
capture log close fig3run
log using "outputs/plot_results/fig3/fig3_run.log", text replace name(fig3run)
display "Started: `c(current_date)' `c(current_time)'"
foreach command in grstyle ppmlhdfe coefplot ftools reghdfe ivreghdfe ivreg2 ranktest _gxtile {
    which `command'
}

do "Paper Figure/fig3/code/fig3a_baseline_regressions.do"
graph save "outputs/plot_results/fig3/fig3a.gph", replace
graph export "outputs/plot_results/fig3/fig3a.pdf", replace
graph export "outputs/plot_results/fig3/fig3a.png", width(2400) replace

do "Paper Figure/fig3/code/fig3b_heterogeneity.do"
graph save "outputs/plot_results/fig3/fig3b.gph", replace
graph export "outputs/plot_results/fig3/fig3b.pdf", replace
graph export "outputs/plot_results/fig3/fig3b.png", width(2400) replace

do "Paper Figure/fig3/code/fig3c_incident_costs.do"
graph save "outputs/plot_results/fig3/fig3c.gph", replace
graph export "outputs/plot_results/fig3/fig3c.pdf", replace
graph export "outputs/plot_results/fig3/fig3c.png", width(2400) replace
display "Completed Figure 3A-C: `c(current_date)' `c(current_time)'"
log close fig3run
