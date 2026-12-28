* replicateEverything provenance: author-edited
* Table 4 — Summary statistics
* Original tabstat commands; results exported for Display and truth checks.

do "code/helpers/init_study_paths.do"
version 19
use "${processed}/analysis_data.dta", clear

tempfile results
tempname post1
postfile post1 str8 unit str32 variable n mean sd using `results', replace

foreach unit in SFD FCH {
    if "`unit'" == "SFD" {
        local tag SFDtag
        local vars SFD_ABUSE POVERTY SFDathome SFD_SAME_tribe SFDcontrol SFD_MATERIAL SFDembedded SFD_ELF SFD_DISCIPLINE SFDage SFDabducted
    }
    else {
        local tag FCHtag
        local vars FCH_ABUSE POVERTY FCHathome FCH_SAME_tribe FCHcontrol FCH_MATERIAL FCHembedded FCH_ELF FCH_DISCIPLINE FCHage FCHabducted
    }
    foreach v of local vars {
        quietly summarize `v' if `tag' == 1
        post post1 ("`unit'") ("`v'") (r(N)) (r(mean)) (r(sd))
    }
}
postclose post1
use `results', clear
export delimited using "${processed}/tab_4.csv", replace
display "tab_4_done"
