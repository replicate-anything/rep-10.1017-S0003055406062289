# Shared extractors for published-value checks.

apsr_csv <- function(name) {
  root <- Sys.getenv("REPLICATE_STUDY_ROOT", unset = ".")
  utils::read.csv(file.path(root, "outputs", name), stringsAsFactors = FALSE)
}

apsr_model_stat <- function(df, model, term, statistic) {
  row <- df[df$model == model & df$term == term, , drop = FALSE]
  if (!nrow(row)) {
    stop("No CSV row for ", model, " / ", term, call. = FALSE)
  }
  switch(
    statistic,
    coef = row$coef[[1]],
    tstat = row$tstat[[1]],
    n = row$n[[1]],
    r2 = row$r2[[1]],
    stop("Unknown model statistic: ", statistic, call. = FALSE)
  )
}

apsr_tab4_stat <- function(df, unit, variable, statistic) {
  row <- df[df$unit == unit & df$variable == variable, , drop = FALSE]
  if (!nrow(row)) {
    stop("No Table 4 row for ", unit, " / ", variable, call. = FALSE)
  }
  switch(
    statistic,
    n = row$n[[1]],
    mean = row$mean[[1]],
    sd = row$sd[[1]],
    stop("Unknown Table 4 statistic: ", statistic, call. = FALSE)
  )
}
