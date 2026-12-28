# replicateEverything provenance: translation (Stata -> R)
# Table 4 — summary statistics for FCH and SFD quasi-units.

make_tab_4 <- function(data) {
  d <- apsr_plain_df(data)
  one <- function(unit, tag, vars) {
    sub <- d[d[[tag]] == 1, , drop = FALSE]
    rows <- lapply(vars, function(v) {
      x <- sub[[v]]
      data.frame(
        unit = unit,
        variable = v,
        n = sum(!is.na(x)),
        mean = mean(x, na.rm = TRUE),
        sd = stats::sd(x, na.rm = TRUE),
        stringsAsFactors = FALSE
      )
    })
    do.call(rbind, rows)
  }
  rbind(
    one(
      "SFD", "SFDtag",
      c(
        "SFD_ABUSE", "POVERTY", "SFDathome", "SFD_SAME_tribe", "SFDcontrol",
        "SFD_MATERIAL", "SFDemb", "SFD_ELF", "SFD_DISCIPLINE", "SFDage", "SFDabducted"
      )
    ),
    one(
      "FCH", "FCHtag",
      c(
        "FCH_ABUSE", "POVERTY", "FCHathome", "FCH_SAME_tribe", "FCHcontrol",
        "FCH_MATERIAL", "FCHemb", "FCH_ELF", "FCH_DISCIPLINE", "FCHage", "FCHabducted"
      )
    )
  )
}
