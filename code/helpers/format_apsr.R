# replicateEverything provenance: connector
# Format APSR 2006 Stata CSV products for Shiny Display.

apsr_read_csv <- function(name) {
  root <- Sys.getenv("REPLICATE_STUDY_ROOT", unset = ".")
  path <- file.path(root, "outputs", name)
  if (!file.exists(path)) {
    stop("Missing ", path, call. = FALSE)
  }
  utils::read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
}

apsr_html_table <- function(df, title, notes = NULL) {
  esc <- function(x) {
    x <- as.character(x)
    x <- gsub("&", "&amp;", x, fixed = TRUE)
    x <- gsub("<", "&lt;", x, fixed = TRUE)
    x <- gsub(">", "&gt;", x, fixed = TRUE)
    x
  }
  hdr <- paste0("<tr>", paste0("<th>", esc(names(df)), "</th>", collapse = ""), "</tr>")
  body <- apply(df, 1, function(row) {
    paste0("<tr>", paste0("<td>", esc(row), "</td>", collapse = ""), "</tr>")
  })
  html <- paste0(
    "<h4>", esc(title), "</h4>",
    '<table class="table table-sm replication-table"><thead>', hdr,
    "</thead><tbody>", paste(body, collapse = ""), "</tbody></table>"
  )
  if (!is.null(notes) && nzchar(notes)) {
    html <- paste0(html, "<p><em>", esc(notes), "</em></p>")
  }
  html
}

apsr_fmt_models <- function(df, title, notes) {
  show <- data.frame(
    Model = df$model,
    Term = df$term,
    Coefficient = sprintf("%.3f", df$coef),
    t = sprintf("%.2f", df$tstat),
    N = df$n,
    R2 = sprintf("%.2f", df$r2),
    stringsAsFactors = FALSE
  )
  apsr_html_table(show, title, notes)
}

format_tab_1 <- function(object) {
  apsr_fmt_models(
    apsr_read_csv("tab_1.csv"),
    "Table 1. Correlates of Abuse: Bivariate Relationships",
    "Weighted OLS with errors clustered by locality. t statistics in the t column."
  )
}

format_tab_2 <- function(object) {
  apsr_fmt_models(
    apsr_read_csv("tab_2.csv"),
    "Table 2. Multivariate Results with Clustering by Region",
    "Weighted least squares. Errors clustered by locality."
  )
}

format_tab_3 <- function(object) {
  apsr_fmt_models(
    apsr_read_csv("tab_3.csv"),
    "Table 3. Robustness Checks on the Dependent Variable",
    "Faction fixed effects. Errors clustered by locality."
  )
}

format_tab_4 <- function(object) {
  df <- apsr_read_csv("tab_4.csv")
  df$mean <- sprintf("%.2f", df$mean)
  df$sd <- sprintf("%.2f", df$sd)
  apsr_html_table(df, "Table 4. Summary Statistics")
}

format_fig_1 <- function(object) object
format_fig_2 <- function(object) object
