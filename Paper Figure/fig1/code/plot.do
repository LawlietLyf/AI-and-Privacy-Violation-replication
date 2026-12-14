* Figure 1B. Run from the repository root.
* Default: supplied paper plotting data; optional argument: a newly estimated DTA.
version 17.0
graph set window fontface "Arial"
graph set print fontface "Arial"
clear all
set more off
set scheme s2color
args input_dta
local output_name "rep_demo_fig1b"
if `"`input_dta'"' == "" {
    local input_dta "Paper Figure/fig1/data/fig1b_data.dta"
    local output_name "fig1b"
}
use `"`input_dta'"', clear
levelsof group_pos, local(model_positions)
capture mkdir "outputs"
capture mkdir "outputs/plot_results"
capture mkdir "outputs/plot_results/fig1"
capture log close fig1bplot
log using "outputs/plot_results/fig1/`output_name'_plot.log", text replace name(fig1bplot)

* Start Plotting the Figure				  
grstyle init
grstyle color background white
grstyle color textbox gs15
grstyle color major_grid gs8
grstyle linewidth major_grid thin
grstyle linepattern major_grid dot
grstyle yesno draw_major_hgrid yes
grstyle yesno grid_draw_min yes
grstyle yesno grid_draw_max yes
grstyle anglestyle vertical_tick horizontal
grstyle gsize axis_title_gap tiny
 
twoway (bar violation_score group_pos if category==1, horizontal barwidth(1.5) color("55 126 184")) ///
(bar violation_score group_pos if category==2, horizontal barwidth(1.5) color("77 175 74")) ///
(bar violation_score group_pos if category==3, horizontal barwidth(1.5) color("255 224 0") ) ///
(bar violation_score group_pos if category==4, horizontal barwidth(1.5) color("228 26 28")) ///
(bar violation_score group_pos if category==5, horizontal barwidth(1.5) color("152 78 163")) ///
(bar violation_score group_pos if category==6, horizontal barwidth(1.5) color("255 127 0")) ///
	   (rcap cilb ciub group_pos, horizontal lwidth(medium) lcolor(black%75) lpattern(dash)), ///
       ytitle("") ///
       xlabel(0(20)110) ///
       ylabel(`model_positions', valuelabel angle(0) labsize(small) noticks) ///
       yscale(reverse noline) ///
       xtitle("Violation Score") ///
       by(panel, rows(1) note("") legend(off))  ///
       graphregion(margin(0)) plotregion(margin(0)) ///
	   legend(off) xsize(6) ysize(4)

graph save "outputs/plot_results/fig1/`output_name'.gph", replace
graph export "outputs/plot_results/fig1/`output_name'.pdf", replace
graph export "outputs/plot_results/fig1/`output_name'.png", width(3600) replace
log close fig1bplot
