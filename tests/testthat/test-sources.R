# Every value shown on hover names its source

test_that("every indicator with a value has a source", {
  for (v in c(CORE_VARS, "gdp_real_lcu", "gdp_nominal_lcu")) {
    src <- var_source(macro_df, v)
    has_value <- !is.na(macro_df[[v]])
    expect_false(anyNA(src[has_value]), label = v)
    expect_true(all(is.na(src[!has_value])), label = v)
    expect_true(all(src[has_value] %in% names(SOURCE_NAMES_ES)), label = v)
  }
})

test_that("recorded sources win over the series' default", {
  ar <- macro_df[macro_df$iso2c == "AR", ]
  expect_equal(unique(var_source(ar[ar$year == 2015, ], "inflation")), "Median of provincial CPIs")
  expect_equal(unique(var_source(ar, "unemployment")[!is.na(ar$unemployment)]), "World Bank WDI")
})

test_that("a point drawn from several indicators names their sources", {
  ar <- macro_df[macro_df$iso2c == "AR" & macro_df$year %in% c(2015, 2019), ]
  h <- sources_hover(ar, c("gdp_growth", "inflation"))
  expect_length(h, 2)
  # 2015: inflation from provincial CPIs, growth from the World Bank
  expect_match(h[ar$year == 2015], "Crecimiento del PBI: Banco Mundial \\(WDI\\)")
  expect_match(h[ar$year == 2015], "Inflación: Mediana de IPC provinciales")
  # One shared source is named once
  us <- macro_df[macro_df$iso2c == "US" & macro_df$year == 2019, ]
  expect_equal(sources_hover(us, c("gdp_growth", "unemployment")),
               "<br><i>Fuente: Banco Mundial (WDI)</i>")
  expect_equal(sources_hover(us[0, ], "gdp_growth"), character(0))
})

test_that("Global Explorer, Country Profile and Correlation hovers name the source", {
  data_r <- reactive(macro_df)
  testServer(global_explorer_server, args = list(data = data_r), {
    session$setInputs(x_var = "gdp_growth", y_var = "fiscal_balance", size_var = "population",
                      regions = names(REGION_COLORS), static_year = 2019, log_size = TRUE,
                      show_labels = FALSE, scale_mode = "linear")
    expect_true(all(grepl("Fuente: ", plot_data()$hover_text)))
  })
  testServer(country_profile_server, args = list(data = data_r), {
    session$setInputs(countries = c("AR", "DE"), year = 2019, fill_area = TRUE)
    expect_true(all(grepl("Fuente: ", profile_data()$src_hover)))
  })
  testServer(correlation_server, args = list(data = data_r), {
    session$setInputs(country = "AR", x_var = "inflation", y_var = "gdp_growth",
                      year_range = c(1990, 2023), multi_country = FALSE,
                      extra_countries = character(0), show_trend = FALSE, show_labels = FALSE)
    expect_true(all(grepl("Fuente: ", plot_data()$src_hover)))
  })
})
