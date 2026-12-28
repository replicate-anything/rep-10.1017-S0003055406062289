# Humphreys & Weinstein (2006) — Handling and Manhandling Civilians in Civil War

Folder-backed replication of [10.1017/S0003055406062289](https://doi.org/10.1017/S0003055406062289), *American Political Science Review* 100(3): 429–447.

Study repository: [replicate-anything/rep-10.1017-S0003055406062289](https://github.com/replicate-anything/rep-10.1017-S0003055406062289).

Original materials are mirrored at [macartan.github.io/code/apsr2006](https://macartan.github.io/code/apsr2006/). Survey information and the survey instrument are at [macartan.github.io/projects/sierra-leone-excombatants](https://macartan.github.io/projects/sierra-leone-excombatants/). The older Columbia URLs were not verified as live from this machine.

## Engine

The posted `runrun.do` does not run cleanly on current Stata:

- `version 8` is required for `score` after `factor`
- `version 8` then crashes on Stata 19 clustered `fit`/`regress` (`_b_stat::set_vmat()`)
- `outreg ..., 3aster` and `table ..., c()` are obsolete

Prep stays in author-edited Stata (`code/analysis_data.do`): `version 8` for factor scores. Tables and figures are R translations of those models. On this workstation, Stata 19 later hung while printing regression coefficient tables, including on `sysuse auto`. Weighted OLS coefficients and HC1 cluster *t* statistics from R matched the earlier successful Stata hybrid run and the published tables.

Public Shiny Live Run is off; Display uses baked `outputs/`.

On this workstation Stata is the network install:

```r
options(replicateEverything.stata_executable = "//pasithea/wzb/applications/STATA19/StataMP-64.exe")
```

## Run

From this study folder. Display uses baked files in `outputs/`:

```r
library(replicateEverything)
run_replication("local", "tab_2", format = TRUE)
```

## Layout

```
replication.yml
data/SLXC_APSR06.dta
code/
outputs/
truth/
tests/substantive/
tests/testthat/
```

## What is claimed

| Exhibit | Status |
|---------|--------|
| Table 1 | R translation of the author-edited Stata models |
| Table 2 | R translation of the author-edited Stata models |
| Table 3 | R translation of published Table 3; unpublished Table3b omitted |
| Table 4 | Summary statistics from the Stata analysis file |
| Figure 1 | Partial: district means and a bar chart; the article prints a map |
| Figure 2 | R reconstruction of the published scatter panels |

## Tests

```r
testthat::test_dir("tests/testthat")
replicateEverything::check_and_bake_study(".", build_artifacts = TRUE)
```

## Credits

Humphreys, Macartan, and Jeremy M. Weinstein. 2006. "Handling and Manhandling Civilians in Civil War." *American Political Science Review* 100(3): 429–447.
