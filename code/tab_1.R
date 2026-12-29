# replicateEverything provenance: translation (Stata -> R)
# Table 1 — bivariate correlates of abuse, with and without faction fixed effects.
# Replicates the author-edited Stata models after analysis_data.dta is baked.
# Weighted OLS with Stata-style cluster SEs.

make_tab_1 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  d$Faction_Rand <- as.numeric(d$Faction_Rand)
  d$RESPLOC_L2 <- as.numeric(d$RESPLOC_L2)

  specs <- list(
    tab1_m1 = list(y = "FCH_ABUSE", x = "POVERTY", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m2 = list(y = "SFD_ABUSE", x = "POVERTY", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m3 = list(y = "FCH_ABUSE", x = "POVERTY", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m4 = list(y = "SFD_ABUSE", x = "POVERTY", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m5 = list(y = "FCH_ABUSE", x = "FCHathome", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m6 = list(y = "SFD_ABUSE", x = "SFDathome", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m7 = list(y = "FCH_ABUSE", x = "FCHathome", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m8 = list(y = "SFD_ABUSE", x = "SFDathome", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m9 = list(y = "FCH_ABUSE", x = "FCH_SAME_tribe", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m10 = list(y = "SFD_ABUSE", x = "SFD_SAME_tribe", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m11 = list(y = "FCH_ABUSE", x = "FCH_SAME_tribe", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m12 = list(y = "SFD_ABUSE", x = "SFD_SAME_tribe", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m13 = list(y = "FCH_ABUSE", x = "FCHcontrol", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m14 = list(y = "SFD_ABUSE", x = "SFDcontrol", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m15 = list(y = "FCH_ABUSE", x = "FCHcontrol", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m16 = list(y = "SFD_ABUSE", x = "SFDcontrol", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m17 = list(y = "FCH_ABUSE", x = "FCH_DISCIPLINE", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m18 = list(y = "SFD_ABUSE", x = "SFD_DISCIPLINE", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m19 = list(y = "FCH_ABUSE", x = "FCH_DISCIPLINE", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m20 = list(y = "SFD_ABUSE", x = "SFD_DISCIPLINE", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m21 = list(y = "FCH_ABUSE", x = "FCH_MATERIAL", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m22 = list(y = "SFD_ABUSE", x = "SFD_MATERIAL", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m23 = list(y = "FCH_ABUSE", x = "FCH_MATERIAL", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m24 = list(y = "SFD_ABUSE", x = "SFD_MATERIAL", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m25 = list(y = "FCH_ABUSE", x = "FCHembedded", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m26 = list(y = "SFD_ABUSE", x = "SFDembedded", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m27 = list(y = "FCH_ABUSE", x = "FCHembedded", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m28 = list(y = "SFD_ABUSE", x = "SFDembedded", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m29 = list(y = "FCH_ABUSE", x = "FCH_ELF", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m30 = list(y = "SFD_ABUSE", x = "SFD_ELF", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m31 = list(y = "FCH_ABUSE", x = "FCH_ELF", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m32 = list(y = "SFD_ABUSE", x = "SFD_ELF", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE)
  )

  lapply(specs, function(s) {
    need <- unique(c(s$y, s$x, s$w, s$cl, s$tag, if (s$fe) "Faction_Rand"))
    dat <- d[d[[s$tag]] == 1, , drop = FALSE]
    dat <- dat[stats::complete.cases(dat[need]), , drop = FALSE]
    rhs <- if (s$fe) c(s$x, "factor(Faction_Rand)") else s$x
    estimatr::lm_robust(
      stats::as.formula(paste(s$y, "~", paste(rhs, collapse = " + "))),
      data = dat,
      weights = dat[[s$w]],
      clusters = dat[[s$cl]],
      se_type = "stata"
    )
  })
}

format_tab_1 <- function(object) {
  rows <- lapply(names(object), function(model) {
    fit <- object[[model]]
    td <- estimatr::tidy(fit)
    data.frame(
      model = model,
      term = td$term,
      coef = td$estimate,
      tstat = td$statistic,
      n = fit$nobs,
      r2 = fit$r.squared,
      stringsAsFactors = FALSE
    )
  })
  out <- do.call(rbind, rows)
  utils::write.csv(out, file.path("outputs", "tab_1.csv"), row.names = FALSE)
  show <- data.frame(
    Model = out$model,
    Term = out$term,
    Coefficient = sprintf("%.3f", out$coef),
    t = sprintf("%.2f", out$tstat),
    N = out$n,
    R2 = sprintf("%.2f", out$r2),
    stringsAsFactors = FALSE
  )
  esc <- function(x) {
    x <- as.character(x)
    x <- gsub("&", "&amp;", x, fixed = TRUE)
    x <- gsub("<", "&lt;", x, fixed = TRUE)
    x <- gsub(">", "&gt;", x, fixed = TRUE)
    x
  }
  hdr <- paste0("<tr>", paste0("<th>", esc(names(show)), "</th>", collapse = ""), "</tr>")
  body <- apply(show, 1, function(row) {
    paste0("<tr>", paste0("<td>", esc(row), "</td>", collapse = ""), "</tr>")
  })
  paste0(
    "<h4>Table 1. Correlates of Abuse: Bivariate Relationships</h4>",
    '<table class="table table-sm replication-table"><thead>', hdr,
    "</thead><tbody>", paste(body, collapse = ""), "</tbody></table>",
    "<p><em>Weighted OLS with errors clustered by locality. t statistics in the t column.</em></p>"
  )
}
