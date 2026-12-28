# replicateEverything provenance: translation (Stata -> R)
# Table 1 — bivariate correlates of abuse, with and without faction fixed effects.
# Replicates the author-edited Stata models after analysis_data.dta is baked.

make_tab_1 <- function(data) {
  d <- apsr_plain_df(data)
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
    apsr_wls_cluster(d, s$y, s$x, s$w, s$cl, s$tag, fe = s$fe)
  })
  apsr_record_models(models)
}
