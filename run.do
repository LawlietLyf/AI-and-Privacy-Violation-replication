* Redraw the four experimental panels using only the public plotting data.
* Run from the repository root in Stata 17 or later.
version 17.0
set more off

capture which grstyle
if _rc {
    display as error "Install grstyle with ssc install grstyle, then rerun this file."
    exit 499
}

confirm file "Paper Figure/fig1/code/plot.do"
confirm file "Paper Figure/fig1/data/fig1b_data.dta"
confirm file "Paper Figure/fig2a/code/plot.do"
confirm file "Paper Figure/fig2a/data/fig2a_data.dta"
confirm file "Paper Figure/fig2b/code/plot.do"
confirm file "Paper Figure/fig2b/data/fig2b_data.dta"
confirm file "Paper Figure/fig2c/code/plot.do"
confirm file "Paper Figure/fig2c/data/fig2c_data.dta"

clear all

display as text "Drawing Figure 1B"
do "Paper Figure/fig1/code/plot.do"
confirm file "outputs/plot_results/fig1/fig1b.pdf"
confirm file "outputs/plot_results/fig1/fig1b.png"
confirm file "outputs/plot_results/fig1/fig1b.gph"

display as text "Drawing Figure 2A"
do "Paper Figure/fig2a/code/plot.do"
confirm file "outputs/plot_results/fig2a/fig2a.pdf"
confirm file "outputs/plot_results/fig2a/fig2a.png"
confirm file "outputs/plot_results/fig2a/fig2a.gph"

display as text "Drawing Figure 2B"
do "Paper Figure/fig2b/code/plot.do"
confirm file "outputs/plot_results/fig2b/fig2b.pdf"
confirm file "outputs/plot_results/fig2b/fig2b.png"
confirm file "outputs/plot_results/fig2b/fig2b.gph"

display as text "Drawing Figure 2C"
do "Paper Figure/fig2c/code/plot.do"
confirm file "outputs/plot_results/fig2c/fig2c.pdf"
confirm file "outputs/plot_results/fig2c/fig2c.png"
confirm file "outputs/plot_results/fig2c/fig2c.gph"

display as result "Figures 1B and 2A-C saved in outputs/plot_results/."
