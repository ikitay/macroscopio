# The navbar and the welcome modal are both drawn from APP_TABS (R/constants.R).

test_that("the tabs go tools first, then activities", {
  expect_identical(names(APP_TABS),
    c("explore", "compare", "events", "profile", "global", "correlation",
      "integrative", "challenges"))
  labels <- vapply(APP_TABS, `[[`, "", "label")
  expect_false(any(duplicated(labels)))
  expect_true(all(nzchar(vapply(APP_TABS, `[[`, "", "desc"))))
})

test_that("the notes' integrative case keeps the notes' name and numbering", {
  # "Diagnóstico" is section 8 of the report template, so no tab takes that name
  labels <- vapply(APP_TABS, `[[`, "", "label")
  expect_match(APP_TABS$integrative[["label"]], "Caso integrador", fixed = TRUE)
  expect_false(any(grepl("Diagnóstico", labels, fixed = TRUE)))
  html <- as.character(diagnosis_ui("m"))
  for (n in c(1, 2, 4, 5))
    expect_match(html, paste0("Actividad ", n, " del apunte"), fixed = TRUE)
  expect_match(html, "la 3 (Relacionar) no usa datos", fixed = TRUE)
})

test_that("app.R draws one panel per tab in APP_TABS", {
  src <- paste(readLines(file.path(app_root, "app.R"), encoding = "UTF-8"), collapse = "\n")
  expect_match(src, "lapply(names(APP_TABS)", fixed = TRUE)
  for (k in names(APP_TABS))
    expect_match(src, paste0("\n\\s+", k, "\\s+= [a-z_]+_ui\\(\"mod_"), info = k)
})

test_that("the tabs that Desafíos points to exist", {
  src <- paste(readLines(file.path(app_root, "R", "mod_challenges.R"), encoding = "UTF-8"),
               collapse = "\n")
  # Tab names are quoted with their emoji: 'NAME' right after "pestaña", "Usá" or "o"
  named <- regmatches(src, gregexpr("(pestaña|Usá|, o) '[^']+'", src, perl = TRUE))[[1]]
  named <- sub("^[^']*'([^']+)'$", "\\1", named, perl = TRUE)
  labels <- vapply(APP_TABS, `[[`, "", "label")
  expect_gt(length(named), 0)
  for (t in named) expect_true(t %in% labels, info = t)
})

test_that("the app has one name, drawn from APP_NAME and APP_SUBTITLE", {
  expect_identical(APP_NAME, "Macroscopio")
  expect_identical(APP_SUBTITLE, "La macroeconomía en datos")
  src <- paste(readLines(file.path(app_root, "app.R"), encoding = "UTF-8"), collapse = "\n")
  expect_false(grepl("a través de los datos", src, fixed = TRUE))
  expect_match(src, 'paste("📊", APP_NAME)', fixed = TRUE)
  expect_match(src, "window_title   = paste(APP_NAME", fixed = TRUE)
})
