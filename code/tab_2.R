# replicateEverything provenance: translation (Stata -> R)
# Table 2 — multivariate correlates of abuse.
# Weighted OLS with Stata-style cluster SEs.

make_tab_2 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  d$Faction_Rand <- as.numeric(d$Faction_Rand)
  d$RESPLOC_L2 <- as.numeric(d$RESPLOC_L2)

  fch_x <- c(
    "POVERTY", "FCHathome", "FCH_SAME_tribe", "FCHcontrol", "FCH_MATERIAL",
    "FCHembedded", "FCH_DISCIPLINE", "FCHage", "FCHabducted"
  )
  sfd_x <- c(
    "POVERTY", "SFDathome", "SFD_SAME_tribe", "SFDcontrol", "SFD_MATERIAL",
    "SFDembedded", "SFD_DISCIPLINE", "SFDage", "SFDabducted"
  )
  specs <- list(
    tab2_m1 = list(y = "FCH_ABUSE", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab2_m2 = list(y = "FCH_ABUSE", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab2_m3 = list(y = "SFD_ABUSE", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab2_m4 = list(y = "SFD_ABUSE", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab2_m5 = list(y = "FCH_ABUSE", x = c(fch_x, "FCH_ELF"), tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab2_m6 = list(y = "FCH_ABUSE", x = c(fch_x, "FCH_ELF"), tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab2_m7 = list(y = "SFD_ABUSE", x = c(sfd_x, "SFD_ELF"), tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab2_m8 = list(y = "SFD_ABUSE", x = c(sfd_x, "SFD_ELF"), tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE)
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

format_tab_2 <- function(object) {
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
  utils::write.csv(out, file.path("outputs", "tab_2.csv"), row.names = FALSE)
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
    "<h4>Table 2. Multivariate Results with Clustering by Region</h4>",
    '<table class="table table-sm replication-table"><thead>', hdr,
    "</thead><tbody>", paste(body, collapse = ""), "</tbody></table>",
    "<p><em>Weighted least squares. Errors clustered by locality.</em></p>"
  )
}
