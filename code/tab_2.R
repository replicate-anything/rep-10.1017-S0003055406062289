# replicateEverything provenance: translation (Stata -> R)
# Table 2 — multivariate correlates of abuse.

make_tab_2 <- function(data) {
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
    tab2_m1 = list(y = "FCH_ABUSE", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab2_m2 = list(y = "FCH_ABUSE", x = fch_x, tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab2_m3 = list(y = "SFD_ABUSE", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab2_m4 = list(y = "SFD_ABUSE", x = sfd_x, tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE),
    tab2_m5 = list(y = "FCH_ABUSE", x = c(fch_x, "FCH_ELF"), tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = FALSE),
    tab2_m6 = list(y = "FCH_ABUSE", x = c(fch_x, "FCH_ELF"), tag = "FCHtag", w = "N_comp_FCH", cl = "RESPLOC_L3", fe = TRUE),
    tab2_m7 = list(y = "SFD_ABUSE", x = c(sfd_x, "SFD_ELF"), tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = FALSE),
    tab2_m8 = list(y = "SFD_ABUSE", x = c(sfd_x, "SFD_ELF"), tag = "SFDtag", w = "N_comp_SFD", cl = "RESPLOC_L2", fe = TRUE)
  )
  models <- lapply(specs, function(s) {
    apsr_wls_cluster(d, s$y, s$x, s$w, s$cl, s$tag, fe = s$fe)
  })
  apsr_record_models(models)
}
