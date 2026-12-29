# replicateEverything provenance: translation (Stata -> R)
# Table 4 — summary statistics for FCH and SFD quasi-units.

make_tab_4 <- function(data) {
  d <- as.data.frame(data, stringsAsFactors = FALSE)
  for (nm in names(d)) {
    if (inherits(d[[nm]], "haven_labelled") || is.numeric(d[[nm]])) {
      d[[nm]] <- as.numeric(d[[nm]])
    }
  }
  if (!"FCHemb" %in% names(d) && "FCHembedded" %in% names(d)) {
    d$FCHemb <- d$FCHembedded
  }
  if (!"SFDemb" %in% names(d) && "SFDembedded" %in% names(d)) {
    d$SFDemb <- d$SFDembedded
  }

  sfd_vars <- c(
    "SFD_ABUSE", "POVERTY", "SFDathome", "SFD_SAME_tribe", "SFDcontrol",
    "SFD_MATERIAL", "SFDemb", "SFD_ELF", "SFD_DISCIPLINE", "SFDage", "SFDabducted"
  )
  fch_vars <- c(
    "FCH_ABUSE", "POVERTY", "FCHathome", "FCH_SAME_tribe", "FCHcontrol",
    "FCH_MATERIAL", "FCHemb", "FCH_ELF", "FCH_DISCIPLINE", "FCHage", "FCHabducted"
  )

  sfd <- d[d$SFDtag == 1, , drop = FALSE]
  fch <- d[d$FCHtag == 1, , drop = FALSE]
  sfd_rows <- lapply(sfd_vars, function(v) {
    x <- sfd[[v]]
    data.frame(
      unit = "SFD", variable = v, n = sum(!is.na(x)),
      mean = mean(x, na.rm = TRUE), sd = stats::sd(x, na.rm = TRUE),
      stringsAsFactors = FALSE
    )
  })
  fch_rows <- lapply(fch_vars, function(v) {
    x <- fch[[v]]
    data.frame(
      unit = "FCH", variable = v, n = sum(!is.na(x)),
      mean = mean(x, na.rm = TRUE), sd = stats::sd(x, na.rm = TRUE),
      stringsAsFactors = FALSE
    )
  })
  rbind(do.call(rbind, sfd_rows), do.call(rbind, fch_rows))
}

format_tab_4 <- function(object) {
  utils::write.csv(object, file.path("outputs", "tab_4.csv"), row.names = FALSE)
  show <- object
  show$mean <- sprintf("%.2f", show$mean)
  show$sd <- sprintf("%.2f", show$sd)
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
    "<h4>Table 4. Summary Statistics</h4>",
    '<table class="table table-sm replication-table"><thead>', hdr,
    "</thead><tbody>", paste(body, collapse = ""), "</tbody></table>"
  )
}
