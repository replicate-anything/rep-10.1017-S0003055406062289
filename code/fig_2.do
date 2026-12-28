* replicateEverything provenance: author-edited
* Figure 2 — Levels of abuse when units fight in their own neighborhood.
* fit replaced with regress; graphs exported to PNG.

do "code/helpers/init_study_paths.do"
version 19
use "${processed}/analysis_data.dta", clear

regress FCH_ABUSE FCHathome if FCHtag == 1 [aweight = N_comp_FCH], cluster(RESPLOC_L3)
predict W
regress FCH_ABUSE FCHathome if FCHtag == 1 & RUF == 1 [aweight = N_comp_FCH], cluster(RESPLOC_L3)
predict RF
regress FCH_ABUSE FCHathome if FCHtag == 1 & CDF == 1 [aweight = N_comp_FCH], cluster(RESPLOC_L3)
predict CF
xi: regress FCH_ABUSE i.RUF*FCHathome if FCHtag == 1 & (RUF == 1 | CDF == 1) [aweight = N_comp_FCH], cluster(RESPLOC_L3)

scatter FCH_ABUSE W FCHathome if FCHtag == 1 [aw = N_comp_FCH], c(i l) sort msymbol(Oh i) ///
    note("Area of symbol is proportional to number of members in quasi unit" "Quasi units based on faction and chiefdom") ///
    xtitle("Share of quasi unit at home in chiefdom") ytitle("Abuse") legend(off) name(r3, replace)
scatter FCH_ABUSE RF FCHathome if FCHtag == 1 & RUF == 1 [aw = N_comp_FCH], c(i l) sort msymbol(Oh i) ///
    note("Area of symbol is proportional to number of members in quasi unit" "Quasi units based on faction and chiefdom") ///
    xtitle("Share of RUF quasi unit at home in chiefdom") ytitle("Abuse") legend(off) name(r1, replace)
scatter FCH_ABUSE CF FCHathome if FCHtag == 1 & CDF == 1 [aw = N_comp_FCH], c(i l) sort msymbol(Oh i) ///
    note("Area of symbol is proportional to number of members in quasi unit" "Quasi units based on faction and chiefdom") ///
    xtitle("Share of CDF quasi unit at home in chiefdom") ytitle("Abuse") legend(off) name(r2, replace)

graph combine r3 r1 r2, cols(2) title("Figure 2. Levels of Abuse When Units Fight in Their Own Neighborhood")
graph export "${processed}/fig_2.png", replace width(1400)
display "fig_2_done"
