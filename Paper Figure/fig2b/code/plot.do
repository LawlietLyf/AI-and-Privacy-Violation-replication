* Figure 2B: draw the supplied paper data or a new experimental estimate.
* Run from the repository root. Optional argument: input DTA.
version 17.0
graph set window fontface "Arial"
graph set print fontface "Arial"
clear all
set more off
args input_file
local stem "fig2b"
if `"`input_file'"' == "" local input_file "Paper Figure/fig2b/data/fig2b_data.dta"
else local stem "rep_demo_fig2b"
capture mkdir outputs
capture mkdir outputs/plot_results
capture mkdir outputs/plot_results/fig2b
capture log close fig2b_plot
log using "outputs/plot_results/fig2b/`stem'_plot.log", text replace name(fig2b_plot)
use `"`input_file'"', clear
confirm variable coefficient cilb ciub round sample
set scheme s1color

twoway ///
    (rcap cilb ciub round, lwidth(medium) lcolor(black%75) lpattern(dash)) ///
    (connected coefficient round if sample=="good", ///
        color("228 26 28") lpattern(solid) lwidth(medthick) ///
        msymbol(circle) msize(medium) mcolor("228 26 28")) ///
    (connected coefficient round if sample=="normal", ///
        color("77 175 74") lpattern(longdash) lwidth(medthick) ///
        msymbol(sh) msize(medium) mcolor("77 175 74")) ///
    (connected coefficient round if sample=="bad", ///
        color("55 126 184") lpattern(shortdash) lwidth(medthick) ///
        msymbol(th) msize(medium) mcolor("55 126 184")) ///
    , ///
    legend(order(2 "Privacy-preserving" 3 "Neutral" 4 "Performance-maximizing") ///
           ring(1) pos(6) rows(2) ///
           region(lcolor(none))  /// 
           size(medium))        ///
    ytitle("Violation Score", size(medium)) ///
    xtitle("Round", size(medium)) ///
    yline(0, lpattern(dot) lcolor(gs8)) /// 
    ylabel(, angle(0) nogrid) /// 
    graphregion(color(white) margin(small)) ///
    plotregion(color(white) margin(small)) ///
    scale(1.15)

graph save "outputs/plot_results/fig2b/`stem'.gph", replace
graph export "outputs/plot_results/fig2b/`stem'.pdf", replace
graph export "outputs/plot_results/fig2b/`stem'.png", width(2400) replace
log close fig2b_plot
