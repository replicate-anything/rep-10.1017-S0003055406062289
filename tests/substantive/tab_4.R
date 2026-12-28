# Substantive checks for Table 4.

substantive_check_tab_4 <- function(object) {
  truth <- load_step_truth()
  df <- apsr_csv("tab_4.csv")
  got <- vapply(seq_len(nrow(truth)), function(i) {
    apsr_tab4_stat(df, truth$unit[[i]], truth$variable[[i]], truth$statistic[[i]])
  }, numeric(1))
  compare_truth_claims(truth, got, label = "Table 4 published")
}
