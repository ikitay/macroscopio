# Two regions with near colors cannot be told apart in the Global Explorer's legend.

test_that("every pair of region colors is far apart in CIELAB", {
  rgb01 <- t(grDevices::col2rgb(REGION_COLORS)) / 255
  lab <- grDevices::convertColor(rgb01, from = "sRGB", to = "Lab")
  d <- as.matrix(stats::dist(lab))
  diag(d) <- Inf
  closest <- which(d == min(d), arr.ind = TRUE)[1, ]
  expect_gte(min(d), 35,
    label = paste("distance between", names(REGION_COLORS)[closest[1]], "and",
                  names(REGION_COLORS)[closest[2]]))
})

test_that("the Global Explorer starts without the extreme values", {
  expect_identical(GE_DEFAULT_SCALE, "trim")
  html <- as.character(global_explorer_ui("m"))
  expect_match(html, 'value="trim" checked', fixed = TRUE)
})
