* replicateEverything provenance: author-edited
* Table 2 - multivariate results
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
* Table 2* 

xi: regress $FCH_Y_Var   $FCH_X_Vars 		if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab2_m1

xi: regress $FCH_Y_Var   $FCH_X_Vars i.Faction_R  	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab2_m2

xi: regress $SFD_Y_Var  $SFD_X_Vars 			if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab2_m3

xi: regress $SFD_Y_Var  $SFD_X_Vars  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab2_m4


* With ELF* 

xi: regress $FCH_Y_Var   $FCH_X_Vars 	FCH_ELF 	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab2_m5

xi: regress $FCH_Y_Var   $FCH_X_Vars i.Faction_R  FCH_ELF 	if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab2_m6

xi: regress $SFD_Y_Var  $SFD_X_Vars SFD_ELF 			if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab2_m7

xi: regress $SFD_Y_Var  $SFD_X_Vars  SFD_ELF  i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2) 
apsr_record post1 tab2_m8

postclose post1
use `results', clear
export delimited using "${processed}/tab_2.csv", replace
display "tab_2_done"

