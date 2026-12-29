# replicateEverything provenance: translation (Stata -> R)
# Table 3 — robustness checks on the dependent variable.
# Published Table 3 uses the Table3 models, not the unpublished Table3b ELF block.
# Weighted OLS with faction fixed effects and Stata-style cluster SEs.

make_tab_3 <- function(data) {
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
    tab3_m1 = list(y = "FCH_ABUSE", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3"),
    tab3_m2 = list(y = "FCH_ABUSE_NEG", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3"),
    tab3_m3 = list(y = "FCH_trouble_rape_civ", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3"),
    tab3_m4 = list(y = "FCH_Food_forced", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3"),
    tab3_m5 = list(y = "FCH_ABUSE_NOD", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3"),
    tab3_m6 = list(y = "SFD_ABUSE", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2"),
    tab3_m7 = list(y = "SFD_ABUSE_NEG", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2"),
    tab3_m8 = list(y = "SFD_trouble_rape_civ", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2"),
    tab3_m9 = list(y = "SFD_Food_forced", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2"),
    tab3_m10 = list(y = "SFD_ABUSE_NOD", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2")
  )

  lapply(specs, function(s) {
    need <- unique(c(s$y, s$x, s$w, s$cl, s$tag, "Faction_Rand"))
    dat <- d[d[[s$tag]] == 1, , drop = FALSE]
    dat <- dat[stats::complete.cases(dat[need]), , drop = FALSE]
    estimatr::lm_robust(
      stats::as.formula(paste(s$y, "~", paste(c(s$x, "factor(Faction_Rand)"), collapse = " + "))),
      data = dat,
      weights = dat[[s$w]],
      clusters = dat[[s$cl]],
      se_type = "stata"
    )
  })
}

format_tab_3 <- function(object) {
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
  utils::write.csv(out, file.path("outputs", "tab_3.csv"), row.names = FALSE)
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
    "<h4>Table 3. Robustness Checks on the Dependent Variable</h4>",
    '<table class="table table-sm replication-table"><thead>', hdr,
    "</thead><tbody>", paste(body, collapse = ""), "</tbody></table>",
    "<p><em>Faction fixed effects. Errors clustered by locality.</em></p>"
  )
}
