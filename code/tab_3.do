* replicateEverything provenance: author-edited
* Table 3 - robustness on the dependent variable
* Loads baked analysis_data.dta. version 19 and regress replace version-8 fit.
* outreg 3aster is not valid in current outreg; coefficients are posted to CSV.

do "code/helpers/init_study_paths.do"
do "code/helpers/record_model.do"
version 19
use "${processed}/analysis_data.dta", clear

capture postclose post1
tempfile results
tempname post1
postfile post1 str40 model str40 term coef tstat n r2 using `results', replace

global SFD_Y_Var (SFD_ABUSE)
global FCH_Y_Var (FCH_ABUSE)

global SFD_X_Vars (POVERTY SFDathome SFD_SAME_tribe SFDcontrol SFD_MATERIAL SFDemb SFD_DISCIPLINE SFDage  SFDabducted)
global FCH_X_Vars (POVERTY FCHathome FCH_SAME_tribe FCHcontrol FCH_MATERIAL FCHemb FCH_DISCIPLINE FCHage FCHabducted)
*** ROBUSTNESS TESTS **** 

* Model 1* 
xi: regress $FCH_Y_Var   $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab3_m1

global FCH_Y_Var (FCH_ABUSE_NEG)

xi: regress $FCH_Y_Var   $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab3_m2


global FCH_Y_Var (FCH_trouble_rape_civ)
xi: regress $FCH_Y_Var  $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab3_m3


global FCH_Y_Var (FCH_Food_forced)
xi: regress $FCH_Y_Var  $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab3_m4


global FCH_Y_Var (FCH_ABUSE_NOD)
xi: regress $FCH_Y_Var  $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab3_m5



* Model 1* 

xi: regress $SFD_Y_Var  $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab3_m6


* Model 2* 
global SFD_Y_Var (SFD_ABUSE_NEG)
xi: regress $SFD_Y_Var  $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab3_m7


* Model 3* 
global SFD_Y_Var (SFD_trouble_rape_civ)
xi: regress $SFD_Y_Var $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab3_m8


* Model 4* 
global SFD_Y_Var (SFD_Food_forced)
xi: regress $SFD_Y_Var $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab3_m9



* Model 5* 
global SFD_Y_Var (SFD_ABUSE_NOD)
xi: regress $SFD_Y_Var $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab3_m10

postclose post1
use `results', clear
export delimited using "${processed}/tab_3.csv", replace
display "tab_3_done"

