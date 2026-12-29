# replicateEverything provenance: translation (Stata -> R)
# Figure 1 — district mean abuse for RUF and CDF.
# The original do-file only tabulates district means; the article prints a map.

make_fig_1 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  for (nm in names(d)) {
    if (inherits(d[[nm]], "haven_labelled") || is.numeric(d[[nm]])) {
      d[[nm]] <- as.numeric(d[[nm]])
    }
  }

  sub <- d[d$RUF == 1 | d$CDF == 1, , drop = FALSE]
  means <- stats::aggregate(
    ABUSE_CIVILIANS ~ RESPLOC_L2 + RUF + CDF,
    data = sub,
    FUN = function(z) mean(z, na.rm = TRUE)
  )
  names(means)[names(means) == "ABUSE_CIVILIANS"] <- "abuse"
  utils::write.csv(means, file.path("outputs", "fig_1.csv"), row.names = FALSE)
  means$faction <- ifelse(means$RUF == 1, "RUF", "CDF")
  means$district <- factor(means$RESPLOC_L2)
  ggplot2::ggplot(means, ggplot2::aes(x = district, y = abuse, fill = faction)) +
    ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.8), width = 0.7) +
    ggplot2::labs(
      title = "Figure 1. District mean abuse, RUF and CDF",
      x = "District",
      y = "Average reported civilian abuse",
      fill = NULL,
      caption = "Partial reconstruction: original do-file tabulates district means; the article prints a map."
    ) +
    ggplot2::theme_bw()
}
