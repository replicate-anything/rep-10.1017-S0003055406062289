# replicateEverything provenance: translation (Stata -> R)
# Figure 2 — abuse and the share of the quasi-unit fighting at home.

make_fig_2 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  for (nm in names(d)) {
    if (inherits(d[[nm]], "haven_labelled") || is.numeric(d[[nm]])) {
      d[[nm]] <- as.numeric(d[[nm]])
    }
  }

  fch <- d[d$FCHtag == 1, , drop = FALSE]
  panels <- list(
    "All quasi-units" = fch,
    "RUF" = fch[fch$RUF == 1, , drop = FALSE],
    "CDF" = fch[fch$CDF == 1, , drop = FALSE]
  )
  plot_rows <- lapply(names(panels), function(panel) {
    sub <- panels[[panel]]
    ok <- stats::complete.cases(sub[c("FCH_ABUSE", "FCHathome", "N_comp_FCH")])
    sub <- sub[ok, , drop = FALSE]
    fit <- stats::lm(FCH_ABUSE ~ FCHathome, data = sub, weights = N_comp_FCH)
    sub$fit <- stats::predict(fit, newdata = sub)
    sub$panel <- panel
    sub
  })
  plot_df <- do.call(rbind, plot_rows)
  plot_df$panel <- factor(plot_df$panel, levels = c("All quasi-units", "RUF", "CDF"))
  ggplot2::ggplot(plot_df, ggplot2::aes(x = FCHathome, y = FCH_ABUSE)) +
    ggplot2::geom_point(ggplot2::aes(size = N_comp_FCH), shape = 1, alpha = 0.7) +
    ggplot2::geom_line(ggplot2::aes(y = fit)) +
    ggplot2::facet_wrap(~panel, nrow = 2) +
    ggplot2::labs(
      title = "Figure 2. Levels of Abuse When Units Fight in Their Own Neighborhood",
      x = "Share of quasi unit at home in chiefdom",
      y = "Abuse",
      size = "N reporting",
      caption = "Area of symbol is proportional to number of members in quasi unit. Quasi units based on faction and chiefdom."
    ) +
    ggplot2::theme_bw() +
    ggplot2::theme(legend.position = "bottom")
}
