* replicateEverything provenance: connector
* Locate the study root and set path globals for APSR 2006 Stata steps.

version 17
set more off, permanently

local root "`c(pwd)'"
local root : subinstr local root "\" "/", all
while !fileexists("`root'/replication.yml") & "`root'" != "" {
    local parent = substr("`root'", 1, strrpos("`root'", "/") - 1)
    if "`parent'" == "`root'" | !nzchar("`parent'") continue, break
    local root "`parent'"
}

global maindir "`root'"
global datadir "${maindir}/data"
global processed "${maindir}/outputs"

if "${REPLICATE_STATA_RESULT}" != "" {
    global result "${REPLICATE_STATA_RESULT}"
}
else {
    global result "${maindir}/outputs/staging"
}

cap mkdir "${maindir}/outputs"
cap mkdir "${result}"
