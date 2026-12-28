* replicateEverything provenance: author-edited
* Analysis dataset for Humphreys and Weinstein, APSR 2006.
* Prep is the authors' runrun.do through the quasi-unit construction.
* version 8 is required: later Stata rejects score after factor.
* Paths and save replace the original cwd use/save.

do "code/helpers/init_study_paths.do"
version 8
set mem 600m
set matsize 600
use "${datadir}/SLXC_APSR06", clear


*******************************************************************************************
*******************************************************************************************
*
* COMMANDS IN THE NEXT SECTION CREATES QUASI UNIT VARIABLES USED FOR THE APSR ANALYSIS
*
*******************************************************************************************
*******************************************************************************************


*******************************************************************************************
*** MAJOR FACTIONS
*******************************************************************************************


gen RUF = 0 
replace RUF =1 if Faction_R==2
lab var RUF "RUF

gen CDF = 0 
replace CDF =1 if Faction_R==4
lab var CDF "CDF

gen AFRC = 0 
replace AFRC =1 if Faction_R==3
lab var AFRC "AFRC


*******************************************************************************************
*** TAGS
*******************************************************************************************

egen SFDtag = tag(Period RESPLOC_L2 SF_R)
egen FCHtag = tag(Period RESPLOC_L3 Faction_R)
replace FCHtag=0 if DONTKNOW_L3==1

lab var SFDtag "tag for District and Subfaction combinations
lab var FCHtag "tag for Chiefdom and Faction combinations




*******************************************************************************************
**** MEASURE OF INTERNAL DISCIPLINE
*******************************************************************************************

gen DISCIPLINE_MEASURES = .
lab var DISCIPLINE_MEASURES "____________________________________
factor  trouble_drunkc troubl_drunkb trouble_killc trouble_killb trouble_steal_u trouble_rape_u trouble_amputate_u 
score DISCIPLINE
egen tempt=max(DISCIPLINE)
egen templ=min(DISCIPLINE)
replace DISCIPLINE = 1-(DISCIPLINE - templ)/(tempt-templ)
drop tempt templ
lab var DISCIPLINE "discipline of unit based on trouble_drunkc troubl_drunkb trouble_killc trouble_killb trouble_steal_u trouble_rape_u trouble_amputate_u 
egen SFD_DISCIPLINE = mean(DISCIPLINE), by(SF_R RESPLOC_L2 Period)
lab var SFD_DISCIPLINE "Unit discipline based on Subfaction and District
egen FCH_DISCIPLINE = mean(DISCIPLINE), by(Faction_R RESPLOC_L3 Period)
lab var FCH_DISCIPLINE "Unit discipline based on Faction and Chiefdom 





*******************************************************************************************

**** ETHNIC HOMOGENEITY BY SUBFACTION and DISTRICT (Uses all information on people in each region at each point in time)
**** Subfaction Data used post 96

*******************************************************************************************


gen ETHNICITY_VARIABLESII =.
gen dummy=1
egen T1 = sum(dummy), by(Tribe1 Join_91   L91_2) 
egen T2 = sum(dummy), by(Join_91   L91_2) 
egen T3 = tag(Join_91 L91_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Join_91   L91_2) 
gen ELF91 = 1-T5
replace ELF91 = . if T2<=2 | Join_91==6 |  Join_91==. | L91_2==.
lab var ELF91 "1991 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5


egen T1 = sum(dummy), by(Tribe1 Faction_92   L92_2) 
egen T2 = sum(dummy), by(Faction_92   L92_2) 
egen T3 = tag(Faction_92 L92_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_92   L92_2) 
gen ELF92 = 1-T5
replace ELF92 = . if T2<=2 | Faction_92==6 | Faction_92==. | L92_2==.
lab var ELF92 "1992 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5


egen T1 = sum(dummy), by(Tribe1 SF96   L96_2) 
egen T2 = sum(dummy), by(SF96   L96_2) 
egen T3 = tag(SF96 L96_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(SF96   L96_2) 
gen ELF96 = 1-T5
replace ELF96 = . if T2<=2 | SF96==6 | SF96==. | L96_2==.
lab var ELF96 "1996 Ethnolinguistic frgmenation of Subfactions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 SF97   L97_2) 
egen T2 = sum(dummy), by(SF97   L97_2) 
egen T3 = tag(SF97 L97_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(SF97   L97_2) 
gen ELF97 = 1-T5
replace ELF97 = . if T2<=2 | SF97==6 | SF97==. | L97_2==.
lab var ELF97 "1997 Ethnolinguistic frgmenation of Subfactions, by Level 2 region 
gen test_ELF97=ELF97
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 SF98   L98_2) 
egen T2 = sum(dummy), by(SF98   L98_2) 
egen T3 = tag(SF98 L98_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(SF98   L98_2) 
gen ELF98 = 1-T5
replace ELF98 = . if T2<=2 | SF98==6 | SF98==. | L98_2==.
lab var ELF98 "1998 Ethnolinguistic frgmenation of Subfactions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 SF99   L99_2) 
egen T2 = sum(dummy), by(SF99   L99_2) 
egen T3 = tag(SF99 L99_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(SF99   L99_2) 
gen ELF99 = 1-T5
replace ELF99 = . if T2<=2 | SF99==6 | SF99==. | L99_2==.
lab var ELF99 "1999 Ethnolinguistic frgmenation of Subfactions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 SF00   L00_2) 
egen T2 = sum(dummy), by(SF00   L00_2) 
egen T3 = tag(SF00 L00_2 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(SF00   L00_2) 
gen ELF00 = 1-T5
replace ELF00 = . if T2<=2 | SF00==6 | SF00==. | L00_2==.
lab var ELF00 "2000 Ethnolinguistic frgmenation of Subfactions, by Level 2 region 
drop T1 T2 T3 T4 T5

gen ELF = ELF91 if Period==1991
replace ELF = ELF92 if Period ==1994
replace ELF = ELF96 if Period ==1996
replace ELF = ELF97 if Period ==1997
replace ELF = ELF98 if Period ==1998
replace ELF = ELF99 if Period ==1999
replace ELF = ELF00 if Period ==2001
drop ELF91 ELF92 ELF96 ELF97 ELF98 ELF99 ELF00
lab var ELF "ELF by Subfaction and District"
ren ELF SFD_ELF


*******************************************************************************************

**** ETHNIC HOMOGENEITY BY FACTION and CHIEFDOM (Uses all information on people in each region at each point in time)

*******************************************************************************************

egen T1 = sum(dummy), by(Tribe1 Join_91   L91_3) 
egen T2 = sum(dummy), by(Join_91   L91_3) 
egen T3 = tag(Join_91 L91_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Join_91   L91_3) 
gen ELF91 = 1-T5
replace ELF91 = . if T2<=2 | Join_91==6 |  Join_91==. | L91_3==.
lab var ELF91 "1991 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5


egen T1 = sum(dummy), by(Tribe1 Faction_92   L92_3) 
egen T2 = sum(dummy), by(Faction_92   L92_3) 
egen T3 = tag(Faction_92 L92_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_92   L92_3) 
gen ELF92 = 1-T5
replace ELF92 = . if T2<=2 | Faction_92==6 | Faction_92==. | L92_3==.
lab var ELF92 "1992 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5


egen T1 = sum(dummy), by(Tribe1 Faction_96   L96_3) 
egen T2 = sum(dummy), by(Faction_96   L96_3) 
egen T3 = tag(Faction_96 L96_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_96   L96_3) 
gen ELF96 = 1-T5
replace ELF96 = . if T2<=2 | Faction_96==6 | Faction_96==. | L96_3==.
lab var ELF96 "1996 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 Faction_97   L97_3) 
egen T2 = sum(dummy), by(Faction_97   L97_3) 
egen T3 = tag(Faction_97 L97_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_97   L97_3) 
gen ELF97 = 1-T5
replace ELF97 = . if T2<=2 | Faction_97==6 | Faction_97==. | L97_3==.
lab var ELF97 "1997 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 Faction_98   L98_3) 
egen T2 = sum(dummy), by(Faction_98   L98_3) 
egen T3 = tag(Faction_98 L98_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_98   L98_3) 
gen ELF98 = 1-T5
replace ELF98 = . if T2<=2 | Faction_98==6 | Faction_98==. | L98_3==.
lab var ELF98 "1998 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 Faction_99   L99_3) 
egen T2 = sum(dummy), by(Faction_99   L99_3) 
egen T3 = tag(Faction_99 L99_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_99   L99_3) 
gen ELF99 = 1-T5
replace ELF99 = . if T2<=2 | Faction_99==6 | Faction_99==. | L99_3==.
lab var ELF99 "1999 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5

egen T1 = sum(dummy), by(Tribe1 Faction_00   L00_3) 
egen T2 = sum(dummy), by(Faction_00   L00_3) 
egen T3 = tag(Faction_00 L00_3 Tribe1)
gen T4 = T3*((T1/T2)^2)
egen T5 = sum(T4), by(Faction_00   L00_3) 
gen ELF00 = 1-T5
replace ELF00 = . if T2<=2 | Faction_00==6 | Faction_00==. | L00_3==.
lab var ELF00 "2000 Ethnolinguistic frgmenation of Factions, by Level 2 region 
drop T1 T2 T3 T4 T5

gen ELF = ELF91 if Period==1991
replace ELF = ELF92 if Period ==1994
replace ELF = ELF96 if Period ==1996
replace ELF = ELF97 if Period ==1997
replace ELF = ELF98 if Period ==1998
replace ELF = ELF99 if Period ==1999
replace ELF = ELF00 if Period ==2001
drop ELF91 ELF92 ELF96 ELF97 ELF98 ELF99 ELF00
lab var ELF "ELF by Faction and CHIEFDOM"
ren ELF FCH_ELF




*******************************************************************************************
*******************************************************************************************
***** MAKE AVERAGES AND SUMS FOR VARIABLES FOR WHICH WHOLE SAMPLE CAN BE USED
*******************************************************************************************
*******************************************************************************************


*******************************************************************************************

** NUMBERS *ACTIVE* IN EACH QUASI UNIT 

*******************************************************************************************


egen Q91 = count(dummy) if Join_91!=6, by(L91_3 Join_91) 
egen Q92 = count(dummy) if Faction_92!=6, by(L92_3 Faction_92) 
egen Q96 = count(dummy) if Faction_96!=6, by(L96_3 Faction_96) 
egen Q97 = count(dummy) if Faction_97!=6, by(L97_3 Faction_97) 
egen Q98 = count(dummy) if Faction_98!=6, by(L98_3 Faction_98) 
egen Q99 = count(dummy) if Faction_99!=6, by(L99_3 Faction_99) 
egen Q00 = count(dummy) if Faction_00!=6, by(L00_3 Faction_00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Number of People from Sample in Faction in Chiefdom
ren Q nFCH
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00

egen Q91 = count(dummy)  if Join_91!=6, by(L91_2 Join_91) 
egen Q92 = count(dummy)  if Faction_92!=6, by(L92_2 Faction_92) 
egen Q96 = count(dummy), by(L96_2 SF96) 
egen Q97 = count(dummy), by(L97_2 SF97) 
egen Q98 = count(dummy), by(L98_2 SF98) 
egen Q99 = count(dummy), by(L99_2 SF99) 
egen Q00 = count(dummy), by(L00_2 SF00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Number of People from Sample in Subfaction in District
ren Q nSFD
gen temp99=Q99
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00




*******************************************************************************************

** TOTAL NUMBERS ACTIVE IN AREAS

*******************************************************************************************

egen Q91 = count(dummy) if Join_91<6, by(L91_2) 
egen Q92 = count(dummy) if Faction_92<6, by(L92_2) 
egen Q96 = count(dummy) if Faction_96<6, by(L96_2) 
egen Q97 = count(dummy) if Faction_97<6, by(L97_2)
egen Q98 = count(dummy) if Faction_98<6, by(L98_2)
egen Q99 = count(dummy) if Faction_99<6, by(L99_2)
egen Q00 = count(dummy) if Faction_00<6, by(L00_2) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Number of People from Sample COMBATANT in District
ren Q nD
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00


egen Q91 = count(dummy)  if Join_91<6, by(L91_3 ) 
egen Q92 = count(dummy) if Faction_92<6, by(L92_3 )
egen Q96 = count(dummy) if Faction_96<6, by(L96_3 )
egen Q97 = count(dummy) if Faction_97<6, by(L97_3 )
egen Q98 = count(dummy) if Faction_98<6, by(L98_3 )
egen Q99 = count(dummy) if Faction_99<6, by(L99_3 )
egen Q00 = count(dummy) if Faction_00<6, by(L00_3 )
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Number of People from Sample COMBATANT in Faction in Chiefdom
ren Q nCH
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00



*******************************************************************************************

** DOMINANCE / CONTROL VARIABLES

*******************************************************************************************

gen SFDcontrol = nSFD/nD
lab var SFDcontrol "Number of people from subfaction in district as a share of total in District
gen FCHcontrol  = nFCH/nCH
lab var FCHcontrol "Number of people from faction in chiefdom as a share of total in Chiefdom

gen FCHcontrolsq = FCHcontrol^2 
gen SFDcontrolsq = SFDcontrol^2 
gen FCHcontrolcu = FCHcontrol^3 
gen SFDcontrolcu = SFDcontrol^3 



*******************************************************************************************

** EMBEDDEDNESS

*******************************************************************************************

factor  know_family know_friends know_community know__noone
score EMBEDDED
lab var EMBEDDED "Extent to which individual knew friends, family or community members in faction
egen tempt=max(EMBEDDED)
egen templ=min(EMBEDDED)
replace EMBEDDED = (EMBEDDED - templ)/(tempt-templ)
drop tempt templ

egen Q91 = mean(EMBEDDED) if Join_91==Faction_R, by(L91_3 Join_91) 
egen Q92 = mean(EMBEDDED) if Faction_92==Faction_R, by(L92_3 Faction_92) 
egen Q96 = mean(EMBEDDED) if Faction_96==Faction_R, by(L96_3 Faction_96) 
egen Q97 = mean(EMBEDDED) if Faction_97==Faction_R, by(L97_3 Faction_97) 
egen Q98 = mean(EMBEDDED) if Faction_98==Faction_R, by(L98_3 Faction_98) 
egen Q99 = mean(EMBEDDED) if Faction_99==Faction_R, by(L99_3 Faction_99) 
egen Q00 = mean(EMBEDDED) if Faction_00==Faction_R, by(L00_3 Faction_00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Share EMBEDDED from Sample in Faction in Chiefdom
ren Q FCHembedded
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00

egen Q91 = mean(EMBEDDED) if Join_91==Faction_R, by(L91_2 Join_91) 
egen Q92 = mean(EMBEDDED) if Faction_92==Faction_R, by(L92_2 Faction_92) 
egen Q96 = mean(EMBEDDED), by(L96_2 SF96) 
egen Q97 = mean(EMBEDDED), by(L97_2 SF97) 
egen Q98 = mean(EMBEDDED), by(L98_2 SF98) 
egen Q99 = mean(EMBEDDED), by(L99_2 SF99) 
egen Q00 = mean(EMBEDDED), by(L00_2 SF00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Share EMBEDDED from Sample in Subfaction in District
ren Q SFDembedded
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00



*******************************************************************************************

*** ABDUCTION RATES

*******************************************************************************************

egen Q91 = mean(reason_a) if Join_91==Faction_R, by(L91_3 Join_91) 
egen Q92 = mean(reason_a) if Faction_92==Faction_R, by(L92_3 Faction_92) 
egen Q96 = mean(reason_a) if Faction_96==Faction_R, by(L96_3 Faction_96) 
egen Q97 = mean(reason_a) if Faction_97==Faction_R, by(L97_3 Faction_97) 
egen Q98 = mean(reason_a) if Faction_98==Faction_R, by(L98_3 Faction_98) 
egen Q99 = mean(reason_a) if Faction_99==Faction_R, by(L99_3 Faction_99) 
egen Q00 = mean(reason_a) if Faction_00==Faction_R, by(L00_3 Faction_00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Share Abdcted from Sample in Faction in Chiefdom
ren Q FCHabducted
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00

egen Q91 = mean(reason_a) if Join_91==Faction_R, by(L91_2 Join_91) 
egen Q92 = mean(reason_a) if Faction_92==Faction_R, by(L92_2 Faction_92) 
egen Q96 = mean(reason_a) if Faction_96==Faction_R, by(L96_2 SF96) 
egen Q97 = mean(reason_a) if Faction_97==Faction_R, by(L97_2 SF97) 
egen Q98 = mean(reason_a) if Faction_98==Faction_R, by(L98_2 SF98) 
egen Q99 = mean(reason_a) if Faction_99==Faction_R, by(L99_2 SF99) 
egen Q00 = mean(reason_a) if Faction_00==Faction_R, by(L00_2 SF00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Share abducted from Sample in Subfaction in District
ren Q SFDabducted
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00




*******************************************************************************************

*** MEASURE OF OFFERS OF MATERIAL GAINS

*******************************************************************************************

factor  get_money get_diamonds 
score MATERIAL
egen tempt=max(MATERIAL)
egen templ=min(MATERIAL)
replace MATERIAL = (MATERIAL - templ)/(tempt-templ)
drop tempt templ

egen Q91 = mean(MATERIAL) if Join_91==Faction_R, by(L91_3 Join_91) 
egen Q92 = mean(MATERIAL) if Faction_92==Faction_R, by(L92_3 Faction_92) 
egen Q96 = mean(MATERIAL) if Faction_96==Faction_R, by(L96_3 Faction_96) 
egen Q97 = mean(MATERIAL) if Faction_97==Faction_R, by(L97_3 Faction_97) 
egen Q98 = mean(MATERIAL) if Faction_98==Faction_R, by(L98_3 Faction_98) 
egen Q99 = mean(MATERIAL) if Faction_99==Faction_R, by(L99_3 Faction_99) 
egen Q00 = mean(MATERIAL) if Faction_00==Faction_R, by(L00_3 Faction_00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Propensity to make offers of material gains  F / CH"
ren Q FCH_MATERIAL
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00

egen Q91 = mean(MATERIAL) if Join_91==Faction_R, by(L91_2 Join_91) 
egen Q92 = mean(MATERIAL) if Faction_92==Faction_R, by(L92_2 Faction_92) 
egen Q96 = mean(MATERIAL) if Faction_96==Faction_R, by(L96_2 SF96) 
egen Q97 = mean(MATERIAL) if Faction_97==Faction_R, by(L97_2 SF97) 
egen Q98 = mean(MATERIAL) if Faction_98==Faction_R, by(L98_2 SF98) 
egen Q99 = mean(MATERIAL) if Faction_99==Faction_R, by(L99_2 SF99) 
egen Q00 = mean(MATERIAL) if Faction_00==Faction_R, by(L00_2 SF00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96 if Period ==1996
replace Q = Q97 if Period ==1997
replace Q = Q98 if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "Propensity to make offers of material gains, SF / D
ren Q SFD_MATERIAL
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00





*******************************************************************************************

*** Whether fighting at home

*******************************************************************************************

gen ATHOME91C = 1
gen ATHOME92C = 0
gen ATHOME96C = 0
gen ATHOME97C = 0
gen ATHOME98C = 0
gen ATHOME99C = 0
gen ATHOME00C = 0

replace ATHOME92C = 1 if L92_3==L91_3
replace ATHOME96C = 1 if L96_3==L91_3
replace ATHOME97C = 1 if L97_3==L91_3
replace ATHOME98C = 1 if L98_3==L91_3
replace ATHOME99C = 1 if L99_3==L91_3
replace ATHOME00C = 1 if L00_3==L91_3

gen ATHOME91D = 1
gen ATHOME92D = 0
gen ATHOME96D = 0
gen ATHOME97D = 0
gen ATHOME98D = 0
gen ATHOME99D = 0
gen ATHOME00D = 0

replace ATHOME92D = 1 if L92_2==L91_2
replace ATHOME96D = 1 if L96_2==L91_2
replace ATHOME97D = 1 if L97_2==L91_2
replace ATHOME98D = 1 if L98_2==L91_2
replace ATHOME99D = 1 if L99_2==L91_2
replace ATHOME00D = 1 if L00_2==L91_2

* FCH

egen Q91 = mean(ATHOME91C) if Join_91!=6, by(L91_3 Join_91) 
egen Q92 = mean(ATHOME92C) if Faction_92!=6, by(L92_3 Faction_92) 
egen Q96 = mean(ATHOME96C) if Faction_96!=6, by(L96_3 Faction_96) 
egen Q97 = mean(ATHOME97C) if Faction_97!=6, by(L97_3 Faction_97) 
egen Q98 = mean(ATHOME98C) if Faction_98!=6, by(L98_3 Faction_98) 
egen Q99 = mean(ATHOME99C) if Faction_99!=6, by(L99_3 Faction_99) 
egen Q00 = mean(ATHOME00C) if Faction_00!=6, by(L00_3 Faction_00) 
gen Q = Q91 if Period==1991
replace Q = Q92  if Period ==1994
replace Q = Q96  if Period ==1996
replace Q = Q97  if Period ==1997
replace Q = Q98  if Period ==1998
replace Q = Q99  if Period ==1999
replace Q = Q00  if Period ==2001
lab var Q "SHARE OF Faction at Home in Chiefdom
ren Q FCHathome
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00


* SFD

egen Q91 = mean(ATHOME91D) if Join_91!=6, by(L91_2 Join_91) 
egen Q92 = mean(ATHOME92D) if Faction_92!=6, by(L92_2 Faction_92) 
egen Q96 = mean(ATHOME96D), by(L96_2 SF96) 
egen Q97 = mean(ATHOME97D), by(L97_2 SF97) 
egen Q98 = mean(ATHOME98D), by(L98_2 SF98) 
egen Q99 = mean(ATHOME99D), by(L99_2 SF99) 
egen Q00 = mean(ATHOME00D), by(L00_2 SF00) 
gen Q = Q91 if Period==1991
replace Q = Q92 if Period ==1994
replace Q = Q96  if Period ==1996
replace Q = Q97  if Period ==1997
replace Q = Q98  if Period ==1998
replace Q = Q99 if Period ==1999
replace Q = Q00 if Period ==2001
lab var Q "SHARE OF sub FACTION WHO ARE AT HOME Subfaction in District
ren Q SFDathome
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00



*******************************************************************************************

*** AGES in Factions

*******************************************************************************************


egen Q91 = mean(age), by(L91_3 Join_91) 
egen Q92 = mean(age), by(L92_3 Faction_92) 
egen Q96 = mean(age), by(L96_3 Faction_96) 
egen Q97 = mean(age), by(L97_3 Faction_97) 
egen Q98 = mean(age), by(L98_3 Faction_98) 
egen Q99 = mean(age), by(L99_3 Faction_99) 
egen Q00 = mean(age), by(L00_3 Faction_00) 
gen Q = Q91 -12 if Period==1991
replace Q = Q92 -11 if Period ==1994
replace Q = Q96 -7 if Period ==1996
replace Q = Q97 -6 if Period ==1997
replace Q = Q98 -5 if Period ==1998
replace Q = Q99 -4 if Period ==1999
replace Q = Q00 -3 if Period ==2001
lab var Q "Average age from Sample in Faction in Chiefdom
ren Q FCHage
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00


egen Q91 = mean(age), by(L91_2 Join_91) 
egen Q92 = mean(age), by(L92_2 Faction_92) 
egen Q96 = mean(age), by(L96_2 SF96) 
egen Q97 = mean(age), by(L97_2 SF97) 
egen Q98 = mean(age), by(L98_2 SF98) 
egen Q99 = mean(age), by(L99_2 SF99) 
egen Q00 = mean(age), by(L00_2 SF00) 
gen Q = Q91 -12 if Period==1991
replace Q = Q92 -11 if Period ==1994
replace Q = Q96 -7  if Period ==1996
replace Q = Q97 -6  if Period ==1997
replace Q = Q98 -5  if Period ==1998
replace Q = Q99 -4 if Period ==1999
replace Q = Q00 -3 if Period ==2001
lab var Q "Average age from Sample in Subfaction in District
ren Q SFDage
drop Q91 Q92 Q96 Q97 Q98 Q99 Q00




*******************************************************************************************

*** Poverty

*******************************************************************************************

/* DATA taken from page 24 of ECA _Poverty Mapping for Selected African Countries_ */


gen POVERTY = .
replace POVERTY  = 	86.4	if RESPLOC_L2 ==	1
replace POVERTY  = 	53.6	if RESPLOC_L2 ==	2
replace POVERTY  = 	40	if RESPLOC_L2 ==	3
replace POVERTY  = 	86	if RESPLOC_L2 ==	4
replace POVERTY  = 	75.8	if RESPLOC_L2 ==	11
replace POVERTY  = 	74.8	if RESPLOC_L2 ==	12
replace POVERTY  = 	68.6	if RESPLOC_L2 ==	13
replace POVERTY  = 	89.2	if RESPLOC_L2 ==	21
replace POVERTY  = 	54.2	if RESPLOC_L2 ==	22
replace POVERTY  = 	79	if RESPLOC_L2 ==	23
replace POVERTY  = 	78.9	if RESPLOC_L2 ==	24
replace POVERTY  = 	72.9	if RESPLOC_L2 ==	25
replace POVERTY  = 	80.8	if RESPLOC_L2 ==	31
replace POVERTY  = 	80.8	if RESPLOC_L2 ==	32

replace POVERTY = POVERTY/100

/* NOTE THAT SINCE POVERTY IS DEFINED AT THE DISTRICT LEVEL IT TAKES THE SAME VALUE FOR FCH AND SFD AND DOES NOT NEED TO BE AVERAGED ACROSS RESPONDENTS*/



*******************************************************************************************

******* SAME TRIBE

*******************************************************************************************


gen SAME_tribe = 0
replace SAME_tribe = 1 if unit_tribe1 == local_tribe1
lab var SAME_tribe "Faction ethnicity same as local ethnicity
egen SFD_SAME_tribe = mean(SAME_tribe), by(SF_R RESPLOC_L2 Period)
egen FCH_SAME_tribe = mean(SAME_tribe), by(Faction_R RESPLOC_L3 Period)




*******************************************************************************************
** DEPENDENT VARIABLES
*******************************************************************************************


gen CIVILIANS = .
lab var CIVILIANS "________________________________________"


*******************************************************************************************
** BASIC DEP VAR
*******************************************************************************************


factor  Food_regular  Food_whenever trouble_steal_civ trouble_rape_civ trouble_amputate_civ Food_forced Prot_Civ Edu_Civ 
score ABUSE_CIVILIANS
lab var ABUSE "Index of civilian Abuse based on Food_regular  Food_whenever trouble_steal_civ trouble_rape_civ trouble_amputate_civ Food_forced Prot_Civ Edu_Civ 
egen tempt=max(ABUSE)
egen templ=min(ABUSE)
replace ABUSE = (ABUSE - templ)/(tempt-templ)
drop tempt templ

egen SFD_ABUSE = mean(ABUSE_C), by(SF_R RESPLOC_L2 Period)
lab var SFD_ABUSE "Unit ABUSE based on Subfaction and District
egen FCH_ABUSE = mean(ABUSE_C), by(Faction_R RESPLOC_L3 Period)
lab var FCH_ABUSE "Unit ABUSE based on Faction and Chiefdom 





*******************************************************************************************

******* WITHOUT DISCIPLINE MEASURES

*******************************************************************************************

factor  Food_regular  Food_whenever Food_forced Prot_Civ Edu_Civ
score ABUSE_CIVILIANS_NO_DISC
lab var ABUSE_CIVILIANS_NO_DISC "ABUSE INDEX EXCLUDING DISCIPLINE MEASURES
egen tempt=max(ABUSE_CIVILIANS_NO_DISC)
egen templ=min(ABUSE_CIVILIANS_NO_DISC)
replace ABUSE_CIVILIANS_NO_DISC = (ABUSE_CIVILIANS_NO_DISC - templ)/(tempt-templ)
drop tempt templ

egen SFD_ABUSE_NOD = mean(ABUSE_CIVILIANS_NO_DISC), by(SF_R RESPLOC_L2 Period)
lab var SFD_ABUSE_NOD "Unit ABUSE (no discipline vars) based on Subfaction and District
egen FCH_ABUSE_NOD = mean(ABUSE_CIVILIANS_NO_DISC), by(Faction_R RESPLOC_L3 Period)
lab var FCH_ABUSE_NOD "Unit ABUSE (no discipline vars) based on Faction and Chiefdom 

*******************************************************************************************

******* ONLY NEGATIVE MEASURES

*******************************************************************************************

factor  trouble_steal_civ trouble_rape_civ trouble_amputate_civ Food_forced if trouble_steal_civ >=0 & trouble_rape_civ >=0 & trouble_amputate_civ >=0
score ABUSE_CIVILIANS_NEG
replace ABUSE_CIVILIANS_NEG=. if trouble_steal_civ <0 | trouble_rape_civ < 0 | trouble_amputate_civ <0
lab var ABUSE_CIVILIANS_NEG "Index of civilian Abuse based on trouble_steal_civ trouble_rape_civ trouble_amputate_civ Food_forced 
egen tempt=max(ABUSE_CIVILIANS_NEG)
egen templ=min(ABUSE_CIVILIANS_NEG)
replace ABUSE_CIVILIANS_NEG = (ABUSE_CIVILIANS_NEG - templ)/(tempt-templ)
drop tempt templ

egen SFD_ABUSE_NEG = mean(ABUSE_CIVILIANS_NEG), by(SF_R RESPLOC_L2 Period)
lab var SFD_ABUSE_NEG "Unit ABUSE (only NEG) based on Subfaction and District
egen FCH_ABUSE_NEG = mean(ABUSE_CIVILIANS_NEG), by(Faction_R RESPLOC_L3 Period)
lab var FCH_ABUSE_NEG "Unit ABUSE (only NEG) based on Faction and Chiefdom 


*******************************************************************************************

******* ONLY POSITIVE MEASURES

*******************************************************************************************

factor  Food_regular  Food_whenever Prot_Civ Edu_Civ 
score ABUSE_CIVILIANS_POS
replace ABUSE_CIVILIANS_POS = -ABUSE_CIVILIANS_POS
lab var ABUSE_CIVILIANS_POS "Index of civilian Abuse based on Food_regular  Food_whenever Prot_Civ Edu_Civ 
egen tempt=max(ABUSE_CIVILIANS_POS)
egen templ=min(ABUSE_CIVILIANS_POS)
replace ABUSE_CIVILIANS_POS = (ABUSE_CIVILIANS_POS - templ)/(tempt-templ)
drop tempt templ

egen SFD_TREAT = mean(ABUSE_CIVILIANS_POS), by(SF_R RESPLOC_L2 Period)
lab var SFD_TREAT "Unit POS_RELATIONS  based on Subfaction and District
egen FCH_TREAT = mean(ABUSE_CIVILIANS_POS), by(Faction_R RESPLOC_L3 Period)
lab var FCH_TREAT "Unit POS_RELATIONS based on Faction and Chiefdom 


*******************************************************************************************

******* JUST FORCED FOOD

*******************************************************************************************

egen SFD_Food_forced = mean(Food_forced), by(SF_R RESPLOC_L2 Period)
lab var SFD_Food_forced "Unit Forced_Food (based on Subfaction and District)
egen FCH_Food_forced = mean(Food_forced), by(Faction_R RESPLOC_L3 Period)
lab var FCH_Food_forced "Unit Forced_Food (based on Faction and Chiefdom) 

*******************************************************************************************

******* TROUBLE_RAPE

*******************************************************************************************

replace trouble_rape_civ=. if trouble_rape_civ==-99
egen SFD_trouble_rape_civ = mean(trouble_rape_civ), by(SF_R RESPLOC_L2 Period)
lab var SFD_trouble_rape_civ "Unit trouble_rape_civ (based on Subfaction and District)
egen FCH_trouble_rape_civ = mean(trouble_rape_civ), by(Faction_R RESPLOC_L3 Period)
lab var FCH_trouble_rape_civ "Unit trouble_rape_civ (based on Faction and Chiefdom) 


drop SF96 SF97 SF98 SF99 SF00

egen N_comp_SFD = count(dummy), by(SF_R RESPLOC_L2 Period)
lab var N_comp_SFD "Number of people *responding* for this SF and district" 

egen N_comp_FCH = count(dummy), by(Faction_R RESPLOC_L3 Period)
lab var N_comp_FCH "Number of people *responding* for this F and chiefdom"

sort SF_R RESPLOC_L2 Period


save "${processed}/analysis_data.dta", replace
display "analysis_data_n=" _N
