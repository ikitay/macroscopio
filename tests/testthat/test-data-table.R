# The data table of Explorar un país: what a student copies into a report

ar <- macro_df[macro_df$iso2c == "AR" & macro_df$year %in% 2011:2019, ]
ar <- ar[order(ar$year), ]

test_that("one row per year, one column per indicator, one decimal", {
  html <- as.character(data_table_html(ar, c("gdp_growth", "inflation")))
  expect_equal(lengths(regmatches(html, gregexpr("<tr>", html))), 1 + nrow(ar))
  expect_match(html, "<th[^>]*>Crecimiento del PBI real \\(%\\)</th>")
  expect_match(html, "<th[^>]*>Inflación \\(%\\)</th>")
  expect_match(html, paste0(">", num_es(snap("Argentina", 2018, "gdp_growth"), 1), "<"), fixed = TRUE)
  # no value → s/d
  pl <- macro_df[macro_df$iso2c == "PL" & macro_df$year %in% 1991:1995, ]
  expect_match(as.character(data_table_html(pl, "public_debt")), ">s/d<", fixed = TRUE)
})

test_that("the source line names publisher, code and, when it changes, the years", {
  s <- data_sources_text(ar, c("gdp_growth", "inflation", "fiscal_balance"))
  expect_match(s, "^Fuente: ")
  expect_match(s, "Crecimiento del PBI real (%): Banco Mundial (WDI), NY.GDP.MKTP.KD.ZG.", fixed = TRUE)
  # Argentina's inflation: provincial CPIs up to 2016, then other sources, with years
  expect_match(s, "Inflación (%): Mediana de IPC provinciales (2011–2016); ", fixed = TRUE)
  expect_match(s, "Resultado fiscal (% del PBI): FMI, World Economic Outlook, GGXCNL_NGDP.", fixed = TRUE)
  expect_match(s, "Datos de la app, versión del 04/10/2026.", fixed = TRUE)
  # One source for the whole period: no years
  expect_false(grepl("NY.GDP.MKTP.KD.ZG (", s, fixed = TRUE))
})

test_that("Explorar un país renders the table with its caption and source", {
  testServer(explore_country_server, args = list(data = reactive(macro_df)), {
    session$setInputs(country = "AR", year_range = c(2011, 2019),
                      show_central = c("gdp_growth", "unemployment", "inflation"),
                      show_sustainability = "public_debt", show_other = character(0),
                      show_trend = FALSE, show_recession = TRUE)
    html <- as.character(output$data_table$html)
    expect_match(html, "Argentina, 2011–2019", fixed = TRUE)
    expect_match(html, "Deuda pública (% del PBI)", fixed = TRUE)
    expect_match(html, "Fuente: ", fixed = TRUE)
  })
  ui <- as.character(explore_country_ui("m"))
  expect_match(ui, "copyDataTable(&#39;m-table_box&#39;, this)", fixed = TRUE)   # quotes escaped in HTML
  expect_match(ui, 'id="m-table_box"', fixed = TRUE)
})
