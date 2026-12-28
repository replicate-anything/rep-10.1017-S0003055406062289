# replicateEverything provenance: translation (Stata -> R)
# Shared helpers for Humphreys and Weinstein, APSR 2006.
# Estimation uses Stata-style aweights and HC1 cluster-robust SEs.

apsr_plain_df <- function(data) {
  out <- as.data.frame(data, stringsAsFactors = FALSE)
  for (nm in names(out)) {
    if (inherits(out[[nm]], "haven_labelled") || is.numeric(out[[nm]])) {
      out[[nm]] <- as.numeric(out[[nm]])
    }
  }
  if (!"Faction_R" %in% names(out) && "Faction_Rand" %in% names(out)) {
    out$Faction_R <- out$Faction_Rand
  }
  if (!"SF_R" %in% names(out) && "SF_Rand" %in% names(out)) {
    out$SF_R <- out$SF_Rand
  }
  if (!"SFDemb" %in% names(out) && "SFDembedded" %in% names(out)) {
    out$SFDemb <- out$SFDembedded
  }
  if (!"FCHemb" %in% names(out) && "FCHembedded" %in% names(out)) {
    out$FCHemb <- out$FCHembedded
  }
  out
}

apsr_study_root <- function() {
  root <- Sys.getenv("REPLICATE_STUDY_ROOT", unset = "")
  if (nzchar(root)) {
    return(root)
  }
  if (file.exists("replication.yml")) {
    return(normalizePath(".", winslash = "/", mustWork = FALSE))
  }
  normalizePath("..", winslash = "/", mustWork = FALSE)
}

apsr_write_csv <- function(df, name) {
  out_dir <- file.path(apsr_study_root(), "outputs")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  utils::write.csv(df, file.path(out_dir, name), row.names = FALSE)
  invisible(df)
}

apsr_wls_cluster <- function(data, y, rhs, weight, cluster, tag, fe = FALSE) {
  rhs_vars <- rhs
  need <- unique(c(y, rhs_vars, weight, cluster, tag, if (fe) "Faction_R"))
  dat <- data[data[[tag]] == 1, , drop = FALSE]
  dat <- dat[stats::complete.cases(dat[need]), , drop = FALSE]
  if (fe) {
    fml <- stats::as.formula(
      paste(y, "~", paste(c(rhs_vars, "factor(Faction_R)"), collapse = " + "))
    )
  } else {
    fml <- stats::as.formula(paste(y, "~", paste(rhs_vars, collapse = " + ")))
  }
  fit <- stats::lm(fml, data = dat, weights = dat[[weight]])
  V <- sandwich::vcovCL(fit, cluster = dat[[cluster]], type = "HC1")
  b <- stats::coef(fit)
  se <- sqrt(pmax(0, diag(V)))
  names(se) <- names(b)
  list(
    coef = b,
    tstat = b / se,
    n = stats::nobs(fit),
    r2 = summary(fit)$r.squared,
    fit = fit
  )
}

apsr_record_models <- function(models) {
  rows <- lapply(names(models), function(model) {
    m <- models[[model]]
    data.frame(
      model = model,
      term = names(m$coef),
      coef = as.numeric(m$coef),
      tstat = as.numeric(m$tstat),
      n = m$n,
      r2 = m$r2,
      stringsAsFactors = FALSE
    )
  })
  do.call(rbind, rows)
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
  apsr_write_csv(object, "tab_1.csv")
  apsr_fmt_models(
    object,
    "Table 1. Correlates of Abuse: Bivariate Relationships",
    "Weighted OLS with errors clustered by locality. t statistics in the t column."
  )
}

format_tab_2 <- function(object) {
  apsr_write_csv(object, "tab_2.csv")
  apsr_fmt_models(
    object,
    "Table 2. Multivariate Results with Clustering by Region",
    "Weighted least squares. Errors clustered by locality."
  )
}

format_tab_3 <- function(object) {
  apsr_write_csv(object, "tab_3.csv")
  apsr_fmt_models(
    object,
    "Table 3. Robustness Checks on the Dependent Variable",
    "Faction fixed effects. Errors clustered by locality."
  )
}

format_tab_4 <- function(object) {
  apsr_write_csv(object, "tab_4.csv")
  show <- object
  show$mean <- sprintf("%.2f", show$mean)
  show$sd <- sprintf("%.2f", show$sd)
  apsr_html_table(show, "Table 4. Summary Statistics")
}
