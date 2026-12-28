# replicateEverything provenance: translation (Stata -> R)
# Table 3 — robustness checks on the dependent variable.
# Published Table 3 uses the Table3 models, not the unpublished Table3b ELF block.

make_tab_3 <- function(data) {
  d <- apsr_plain_df(data)
  fch_x <- c(
    "POVERTY", "FCHathome", "FCH_SAME_tribe", "FCHcontrol", "FCH_MATERIAL",
    "FCHemb", "FCH_DISCIPLINE", "FCHage", "FCHabducted"
  )
  sfd_x <- c(
    "POVERTY", "SFDathome", "SFD_SAME_tribe", "SFDcontrol", "SFD_MATERIAL",
    "SFDemb", "SFD_DISCIPLINE", "SFDage", "SFDabducted"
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
  models <- lapply(specs, function(s) {
    apsr_wls_cluster(d, s$y, s$x, s$w, s$cl, s$tag, fe = TRUE)
  })
  apsr_record_models(models)
}
