# =============================================================================
# APP CONSTANTS
# Shared values used across modules. Source this file before any other R/ scripts.
# =============================================================================

# The indicators shown in the app (excluding population), grouped by objective
# in VARS (R/data_utils.R)
CORE_VARS <- c("gdp_growth", "unemployment", "inflation",
               "fiscal_balance", "public_debt", "trade_balance", "current_account",
               "fdi_inflows", "employment")

# The app's name and subtitle: navbar, welcome modal and browser tab
APP_NAME     <- "Macroscopio"
APP_SUBTITLE <- "La macroeconomía en datos"

# The two kinds of macroeconomic objectives, each with the question it answers
OBJECTIVE_GROUPS <- c(
  central        = "Objetivos centrales: ¿qué está ocurriendo?",
  sustainability = "Objetivos de sostenibilidad: ¿puede sostenerse?",
  other          = "Otros indicadores"
)

# The app's tabs, in menu order: the tools first (one country, several, the
# world, relations between indicators), then the activities. app.R draws both
# the navbar and the welcome modal from this list, so they cannot disagree.
APP_TABS <- list(
  explore     = c(label = "🔍 Explorar un país",
                  desc  = "Seguí los indicadores de un país a lo largo del tiempo"),
  compare     = c(label = "⚖️ Comparar países",
                  desc  = "Compará las trayectorias de varios países"),
  events      = c(label = "📅 Acontecimientos históricos",
                  desc  = "Relacioná los datos con la historia económica"),
  profile     = c(label = "🕸️ Perfil del país",
                  desc  = "Objetivos centrales y sostenibilidad en un año"),
  global      = c(label = "🌍 Explorador global",
                  desc  = "Gráfico de burbujas animado con todos los países"),
  correlation = c(label = "📊 Correlaciones",
                  desc  = "Analizá si dos indicadores se mueven juntos"),
  integrative = c(label = "🧩 Caso integrador",
                  desc  = "El caso del apunte con datos reales: ¿cómo está esta economía?"),
  challenges  = c(label = "🎯 Desafíos",
                  desc  = "Consignas para investigar con los datos")
)

# Default year range
YEAR_MIN <- 1990
YEAR_MAX <- 2023

# Argentina is the default country everywhere in the app; the others are the
# comparators preselected next to it
DEFAULT_COUNTRY   <- "AR"
DEFAULT_COUNTRIES <- c("AR", "US", "DE", "CN", "KR", "ZA")   # up to 6 countries
DEFAULT_PEERS     <- c("AR", "US", "DE", "KR")               # up to 4 countries

# World Bank regions (used for color coding). Every pair differs by at least 35
# in CIELAB distance (test-region-colors.R), so the legend tells them apart.
# (names match the Spanish region names in R/country_names_es.R)
REGION_COLORS <- c(
  "Asia oriental y Pacífico"        = "#e74c3c",
  "Europa y Asia central"           = "#3498db",
  "América Latina y el Caribe"      = "#f39c12",
  "Medio Oriente y Norte de África" = "#27ae60",
  "América del Norte"               = "#8e44ad",
  "Asia meridional"                 = "#bcbd22",
  "África subsahariana"             = "#8c564b",
  "Otras"                           = "#95a5a6"
)

# Desafíos: the hints, solutions and teacher notes stay hidden up to and
# including this date, e.g. during a graded assignment on the same countries.
# Example: as.Date("2026-10-20"). NULL never hides them.
CHALLENGE_ANSWERS_HIDDEN_UNTIL <- NULL

# Minutes without clicks, typing or scrolling before a browser tab is
# disconnected (www/idle_timeout.js), so forgotten tabs do not keep the app
# running on the hosting service. NULL never disconnects.
IDLE_TIMEOUT_MINUTES <- 10

# Bundled offline WDI snapshot (see scripts/prepare_wdi_snapshot.R)
WDI_SNAPSHOT_PATH <- file.path("data", "wdi_snapshot.csv")
