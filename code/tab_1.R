# replicateEverything provenance: translation (Stata -> R)
# Table 1 — bivariate correlates of abuse, with and without faction fixed effects.
# Replicates the author-edited Stata models after analysis_data.dta is baked.
# Weighted OLS, Stata-style aweights, HC1 cluster-robust SEs.

make_tab_1 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  for (nm in names(d)) {
    if (inherits(d[[nm]], "haven_labelled") || is.numeric(d[[nm]])) {
      d[[nm]] <- as.numeric(d[[nm]])
    }
  }
  if (!"Faction_R" %in% names(d) && "Faction_Rand" %in% names(d)) {
    d$Faction_R <- d$Faction_Rand
  }
  if (!"FCHemb" %in% names(d) && "FCHembedded" %in% names(d)) {
    d$FCHemb <- d$FCHembedded
  }
  if (!"SFDemb" %in% names(d) && "SFDembedded" %in% names(d)) {
    d$SFDemb <- d$SFDembedded
  }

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
    tab1_m25 = list(y = "FCH_ABUSE", x = "FCHemb", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m26 = list(y = "SFD_ABUSE", x = "SFDemb", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m27 = list(y = "FCH_ABUSE", x = "FCHemb", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m28 = list(y = "SFD_ABUSE", x = "SFDemb", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab1_m29 = list(y = "FCH_ABUSE", x = "FCH_ELF", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab1_m30 = list(y = "SFD_ABUSE", x = "SFD_ELF", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab1_m31 = list(y = "FCH_ABUSE", x = "FCH_ELF", tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab1_m32 = list(y = "SFD_ABUSE", x = "SFD_ELF", tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE)
  )

  models <- lapply(specs, function(s) {
    need <- unique(c(s$y, s$x, s$w, s$cl, s$tag, if (s$fe) "Faction_R"))
    dat <- d[d[[s$tag]] == 1, , drop = FALSE]
    dat <- dat[stats::complete.cases(dat[need]), , drop = FALSE]
    rhs <- if (s$fe) c(s$x, "factor(Faction_R)") else s$x
    fit <- stats::lm(
      stats::as.formula(paste(s$y, "~", paste(rhs, collapse = " + "))),
      data = dat,
      weights = dat[[s$w]]
    )
    V <- sandwich::vcovCL(fit, cluster = dat[[s$cl]], type = "HC1")
    b <- stats::coef(fit)
    se <- sqrt(pmax(0, diag(V)))
    names(se) <- names(b)
    list(coef = b, tstat = b / se, n = stats::nobs(fit), r2 = summary(fit)$r.squared)
  })

  rows <- lapply(names(models), function(model) {
    m <- models[[model]]
    data.frame(
      model = model,
      term = names(m$coef),
      coef = as.numeric(m$coef),
      tstat = as.numeric(m$tstat),
      n = m$n,
      r2 = m$r2,
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
}

format_tab_1 <- function(object) {
  utils::write.csv(object, file.path("outputs", "tab_1.csv"), row.names = FALSE)
  show <- data.frame(
    Model = object$model,
    Term = object$term,
    Coefficient = sprintf("%.3f", object$coef),
    t = sprintf("%.2f", object$tstat),
    N = object$n,
    R2 = sprintf("%.2f", object$r2),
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
