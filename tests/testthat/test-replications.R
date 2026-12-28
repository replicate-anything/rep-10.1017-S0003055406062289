DOI <- "10.1017/S0003055406062289"
FOLDER <- "10.1017_s0003055406062289"
STUDY_REPO <- "replicate-anything/rep-10.1017-S0003055406062289"
DISPLAY_HTML <- c("tab_1", "tab_2", "tab_3", "tab_4")
DISPLAY_PNG <- c("fig_1", "fig_2")

study_test_context <- function() {
  study_root <- normalizePath(
    testthat::test_path("..", ".."),
    winslash = "/",
    mustWork = FALSE
  )
  registry_root <- normalizePath(
    file.path(study_root, "..", "registry"),
    winslash = "/",
    mustWork = FALSE
  )
  monorepo_root <- normalizePath(
    file.path(study_root, ".."),
    winslash = "/",
    mustWork = FALSE
  )

  local_index <- data.frame(
    folder = FOLDER,
    doi = DOI,
    title = "Handling and Manhandling Civilians in Civil War",
    journal = "American Political Science Review",
    year = 2006L,
    authors = "Humphreys, Weinstein",
    repo = STUDY_REPO,
    stringsAsFactors = FALSE
  )

  list(
    study_root = study_root,
    registry_root = registry_root,
    monorepo_root = monorepo_root,
    local_index = local_index
  )
}

test_that("baked display artifacts exist for Shiny Display", {
  ctx <- study_test_context()
  for (what in DISPLAY_HTML) {
    art <- file.path(ctx$study_root, "outputs", paste0(what, ".html"))
    testthat::expect_true(file.exists(art), info = art)
  }
  for (what in DISPLAY_PNG) {
    art <- file.path(ctx$study_root, "outputs", paste0(what, ".png"))
    testthat::expect_true(file.exists(art), info = art)
  }
  testthat::expect_true(file.exists(file.path(ctx$study_root, "outputs", "analysis_data.dta")))
})

test_that("published table claims match baked CSV products", {
  testthat::skip_if_not_installed("replicateEverything")
  ctx <- study_test_context()
  testthat::skip_if_not(
    file.exists(file.path(ctx$study_root, "outputs", "tab_1.csv")),
    "baked table CSVs missing"
  )
  withr::with_options(
    list(
      replicateEverything.registry_root = ctx$registry_root,
      replicateEverything.index = ctx$local_index,
      replicateEverything.use_sibling_packages = TRUE,
      replicateEverything.study_folders_root = ctx$monorepo_root
    ),
    {
      for (what in DISPLAY_HTML) {
        chk <- replicateEverything:::run_substantive_check(
          object = NULL,
          doi = DOI,
          what = what,
          study_root = ctx$study_root
        )
        testthat::expect_true(chk$checked, info = what)
        testthat::expect_true(chk$ok, info = paste(what, chk$message))
      }
    }
  )
})
