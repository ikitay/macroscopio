# The repo is public: no e-mail addresses, Netlify / Posit Connect addresses or
# private terms (scripts/public-guard.sh; the private list is never versioned).

guard <- file.path(app_root, "scripts", "public-guard.sh")

run_guard <- function(...) {
  out <- suppressWarnings(system2("sh", c(shQuote(guard), ...), stdout = TRUE, stderr = TRUE))
  list(status = attr(out, "status") %||% 0L, out = out)
}

skip_if_no_guard <- function() {
  skip_if_not(file.exists(guard) && dir.exists(file.path(app_root, ".git")),
              "needs a git checkout")
  skip_if(nzchar(Sys.which("sh")) == FALSE, "needs sh")
}

test_that("the tracked files at HEAD have no private content", {
  skip_if_no_guard()
  old <- setwd(app_root); on.exit(setwd(old))
  r <- run_guard("tree")
  expect_equal(r$status, 0L, info = paste(r$out, collapse = "\n"))
})

test_that("the guard catches what it should", {
  skip_if_no_guard()
  tmp <- tempfile("guard-"); dir.create(tmp); old <- setwd(tmp); on.exit(setwd(old))
  system2("git", c("init", "-q"))
  priv <- file.path(tmp, "private.txt"); writeLines("misterio-privado", priv)
  Sys.setenv(PUBLIC_GUARD_PATTERNS = priv); on.exit(Sys.unsetenv("PUBLIC_GUARD_PATTERNS"), add = TRUE)
  stage <- function(text) {
    writeLines(text, "f.txt"); system2("git", c("add", "f.txt"))
    run_guard("staged")$status
  }
  expect_equal(stage("analisis de datos"), 0L)
  at <- "@"   # the examples are built in pieces so this file does not trip the guard
  expect_equal(stage(paste0("contacto: alguien", at, "ejemplo.com")), 1L)
  expect_equal(stage(paste0("ok: 12345+noreply", at, "users.noreply.github.com")), 0L)
  expect_equal(stage(paste0("https://algo.", "netlify", ".app")), 1L)
  expect_equal(stage(paste0("https://algo.share.", "connect.posit", ".cloud")), 1L)
  demo <- paste0("ikitay-macroscopio.share.", "connect.posit", ".cloud")
  expect_equal(stage(paste0("[demo](https://", demo, ")")), 0L)
  expect_equal(stage(paste0("https://", demo, "/")), 0L)
  expect_equal(stage(paste0("https://x", demo)), 1L)
  expect_equal(stage(paste0("https://", demo, ".otro.com")), 1L)
  expect_equal(stage(paste0("https://", demo, " y https://otra.share.", "connect.posit", ".cloud")), 1L)
  expect_equal(stage("El MISTERIO-PRIVADO"), 1L)
})
