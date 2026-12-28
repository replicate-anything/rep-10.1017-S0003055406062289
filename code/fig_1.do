* replicateEverything provenance: author-edited
* Figure 1 — Spatial variation in civilian abuse.
* Original do-file only tabulates district means; it does not draw the published map.
* This step writes those means and a district bar chart. The published exhibit is a map.

do "code/helpers/init_study_paths.do"
version 19
use "${processed}/analysis_data.dta", clear

preserve
keep if RUF == 1 | CDF == 1
collapse (mean) abuse = ABUSE_CIVILIANS, by(RESPLOC_L2 RUF CDF)
export delimited using "${processed}/fig_1.csv", replace
restore

table RESPLOC_L2 if RUF == 1, statistic(mean ABUSE_CIVILIANS)
table RESPLOC_L2 if CDF == 1, statistic(mean ABUSE_CIVILIANS)

graph bar (mean) ABUSE_CIVILIANS if RUF == 1 | CDF == 1, over(RUF) over(RESPLOC_L2) ///
    ytitle("Average reported civilian abuse") ///
    title("Figure 1. District mean abuse, RUF and CDF") ///
    note("Partial reconstruction: original do-file tabulates district means; the article prints a map.")
graph export "${processed}/fig_1.png", replace width(1200)
display "fig_1_done"
