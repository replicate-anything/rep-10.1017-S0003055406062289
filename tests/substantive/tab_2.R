# Substantive checks for Table 2.

substantive_check_tab_2 <- function(object) {
  truth <- load_step_truth()
  df <- apsr_csv("tab_2.csv")
  got <- vapply(seq_len(nrow(truth)), function(i) {
    apsr_model_stat(df, truth$model[[i]], truth$term[[i]], truth$statistic[[i]])
  }, numeric(1))
  compare_truth_claims(truth, got, label = "Table 2 published")
}
