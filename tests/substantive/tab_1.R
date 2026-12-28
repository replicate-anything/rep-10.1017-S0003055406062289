# Substantive checks for Table 1.

substantive_check_tab_1 <- function(object) {
  truth <- load_step_truth()
  df <- apsr_csv("tab_1.csv")
  got <- vapply(seq_len(nrow(truth)), function(i) {
    apsr_model_stat(df, truth$model[[i]], truth$term[[i]], truth$statistic[[i]])
  }, numeric(1))
  compare_truth_claims(truth, got, label = "Table 1 published")
}
