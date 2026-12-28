* replicateEverything provenance: author-edited
* Table 1 - bivariate correlates of abuse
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


xi: regress $FCH_Y_Var   POVERTY  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m1
xi: regress $SFD_Y_Var   POVERTY  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m2
xi: regress $FCH_Y_Var   POVERTY   i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m3
xi: regress $SFD_Y_Var   POVERTY   i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m4


xi: regress $FCH_Y_Var   FCHathome if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m5
xi: regress $SFD_Y_Var   SFDathome 			if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m6
xi: regress $FCH_Y_Var   FCHathome  i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m7
xi: regress $SFD_Y_Var   SFDathome i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m8


xi: regress $FCH_Y_Var   FCH_SAME_tribe if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m9
xi: regress $SFD_Y_Var   SFD_SAME_tribe 		if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m10
xi: regress $FCH_Y_Var   FCH_SAME_tribe  i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m11
xi: regress $SFD_Y_Var   SFD_SAME_tribe i.Faction_R  	if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m12


xi: regress $FCH_Y_Var   FCHcontrol if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m13
xi: regress $SFD_Y_Var SFDcontrol   if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m14
xi: regress $FCH_Y_Var   FCHcontrol i.Faction_R if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m15
xi: regress $SFD_Y_Var SFDcontrol    i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m16




xi: regress $FCH_Y_Var   FCH_DISCIPLINE if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m17
xi: regress $SFD_Y_Var   SFD_DISCIPLINE if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m18
xi: regress $FCH_Y_Var   FCH_DISCIPLINE  i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m19
xi: regress $SFD_Y_Var   SFD_DISCIPLINE  i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m20



xi: regress $FCH_Y_Var   FCH_MATERIAL  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m21
xi: regress $SFD_Y_Var   SFD_MATERIAL  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m22
xi: regress $FCH_Y_Var   FCH_MATERIAL   i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m23
xi: regress $SFD_Y_Var   SFD_MATERIAL   i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m24



xi: regress $FCH_Y_Var   FCHemb if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m25
xi: regress $SFD_Y_Var   SFDemb if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m26
xi: regress $FCH_Y_Var   FCHemb  i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m27
xi: regress $SFD_Y_Var   SFDemb  i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m28




xi: regress $FCH_Y_Var   FCH_ELF if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m29
xi: regress $SFD_Y_Var SFD_ELF   if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m30
xi: regress $FCH_Y_Var   FCH_ELF  i.Faction_R  if FCHtag==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
apsr_record post1 tab1_m31
xi: regress $SFD_Y_Var SFD_ELF    i.Faction_R  if SFDtag==1 [aweight= N_comp_SFD], cluster(RESPLOC_L2)
apsr_record post1 tab1_m32

/* Comment in text:*/
xi: regress $FCH_Y_Var   FCH_ELF if FCHtag==1 & RUF==1 [aweight= N_comp_FCH], cluster(RESPLOC_L3)
				





postclose post1
use `results', clear
export delimited using "${processed}/tab_1.csv", replace
display "tab_1_done"

