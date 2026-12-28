* replicateEverything provenance: connector
* Append current regress r(table) rows to a postfile handle.

capture program drop apsr_record
program define apsr_record
    args fh model
    tempname T
    matrix `T' = r(table)
    local n = e(N)
    local r2 = e(r2)
    local names : colnames `T'
    local cols = colsof(`T')
    forvalues j = 1/`cols' {
        local term : word `j' of `names'
        post `fh' ("`model'") ("`term'") (`T'[1,`j']) (`T'[3,`j']) (`n') (`r2')
    }
end
