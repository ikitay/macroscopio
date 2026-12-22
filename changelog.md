# Changelog

Notable changes to *Macroscopio — La macroeconomía en datos*.

## 2026-12-22 (public demo)

### Removed
- `netlify.toml`: this repo no longer publishes anything to Netlify. The
  assignment template in `docs/consigna` stays as documentation; a course's
  real page is published from outside this repo.

### Added
- **Link to the public demo** at the top of the README
  (https://ikitay-macroscopio.share.connect.posit.cloud), deployed on Posit
  Connect Cloud from this repository.
- The public-content guard allows that exact address (`ADDR_ALLOW` in
  `scripts/public-guard.sh`) and still blocks every other Netlify or Posit
  Connect address; tests cover look-alike hosts.

## 2026-12-22 (Macroscopio)

### Changed
- **The app is named "Macroscopio"**, with "La macroeconomía en datos" as its
  subtitle (`APP_NAME`, `APP_SUBTITLE` in `R/constants.R`): navbar, welcome
  modal and browser tab. Before, the app had three names. The repository is
  renamed `ikitay/macroscopio`; GitHub redirects the old address.
- The shorter title lets the navbar fit one row from 1280px. README screenshots
  retaken.

## 2026-12-22 (Global Explorer default; region colors; one-row navbar)

### Changed
- **Explorador global starts on "Sin los valores extremos"** (`GE_DEFAULT_SCALE`).
  On the linear scale Venezuela's 2019 inflation (~19.900%) flattened every
  other country into a strip; the note under the scale names the countries left
  out.
- **Region colors**: Asia meridional (`#bcbd22`) and África subsahariana
  (`#8c564b`) were too close to América Latina and to Medio Oriente in the
  legend. The closest pair now differs by 40 in CIELAB, up from 17.
- **Navbar in one row from 1366px wide**: between 992px and 1900px the title,
  tabs and buttons get a smaller font, padding and gap. Before, it took two rows
  below 1900px.
- `tests/testthat/test-region-colors.R`: the minimum distance between region
  colors and the default scale. The README screenshot of the explorer is
  updated.

## 2026-12-22 (README for the portfolio)

### Changed
- **README rewritten in Spanish** for readers who arrive from the author's
  portfolio: the teaching problem, the tabs, screenshots (`docs/img/`) and the
  design decisions, followed by the developer sections.

## 2026-12-22 (Caso integrador; tab order)

### Changed
- **"Diagnóstico" is now "🧩 Caso integrador"**, the name the course notes give
  it. "Diagnóstico" is also a section of the report template, so one name meant
  two things. The activities say they are numbered as in the notes ("Actividad 1
  del apunte"), and a line explains that activity 3 is left out because it does
  not use data.
- **Tab order: tools first, then activities.** Explorar un país, Comparar
  países, Acontecimientos históricos, Perfil del país, Explorador global,
  Correlaciones, then Caso integrador and Desafíos. The navbar and the welcome
  modal are both drawn from `APP_TABS` (`R/constants.R`), so they keep the same
  order.
- `tests/testthat/test-tabs.R`: the order, the new name and its numbering, one
  panel per tab in `app.R`, and the tabs that Desafíos points to.

## 2026-12-22 (data table to copy)

### Added
- **"Tabla de datos" card in Explorar un país**: the country, years and
  indicators of the chart as a table, one row per year and one column per
  indicator (unit in the header), one decimal, "s/d" where there is no value.
  Below it, the source of each indicator with its code, and the years of each
  source when it changes within the period (e.g. Argentina's inflation), plus the
  date of the app's data.
- **"Copiar tabla" button** (`www/copy_table.js`): copies the table as HTML, so a
  document pastes a table, and as tab-separated text, so a spreadsheet pastes one
  value per cell. Where the Clipboard API is blocked it falls back to selecting
  and copying.
- `tests/testthat/test-data-table.R`.

## 2026-12-22 (sources in every tab; rate vs level)

### Fixed
- **Explorador global, Perfil del país and Correlaciones named no source on
  hover.** Their points combine two or three indicators; the new
  `sources_hover()` names the source once when they share it, and
  "indicator: source" for each when they do not. Every chart a student can
  download now carries its source on hover.
- **The test suite failed when shinyWidgets was installed**: the test helper did
  not attach it, as `app.R` does.

### Added
- **"Tasa ≠ nivel" note under the main chart of Explorar un país**, shown when
  GDP growth or inflation is on it, with a link to the "Niveles y tasas" card
  further down. A rate says how much something changed, not how much there is;
  the levels were easy to miss below the main chart.

## 2026-10-26 (static page template)

### Added
- **`docs/consigna/index.html`**: a generic template of a static page that
  frames work on the app. `netlify.toml` publishes that folder on Netlify; the
  real content is kept outside the repo.

## 2026-10-26 (every hover names its source)

### Fixed
- **The hover named the source only for inflation, fiscal balance and public
  debt**, the series whose source the snapshot records per row. The others
  (GDP growth, unemployment, employment, trade balance, current account, FDI)
  showed none. `var_source()` now falls back to the series' own source (World
  Bank WDI or IMF WEO), in Explorar un país, Comparar países and
  Acontecimientos históricos. The "Niveles y tasas" charts also name theirs.
  Activities built on the app can ask students to copy the source from the hover.

### Added
- `tests/testthat/test-sources.R`: every value of every indicator has a source.

## 2026-10-05 (starts on servers without a UTF-8 locale)

### Fixed
- **The app failed to start on Posit Connect Cloud** ("Error sourcing
  R/mod_compare_countries.R"). The server asks for the es_419.UTF-8 locale,
  which is not installed, so R fell back to "C" and could not read the UTF-8
  code (accents, emoji). `app.R` now switches to a UTF-8 locale before
  sourcing anything, and `R/_disable_autoload.R` stops Shiny from sourcing
  `R/` on its own before that. The snapshot is read as UTF-8. Checked by
  running the app with LANG=es_419.UTF-8: it starts and the text is not
  garbled.

## 2026-10-05 (no text boxes)

### Removed
- **Diagnóstico: the text boxes and "Descargar mis respuestas".** The app does
  not record anything, so boxes to type answers into were misleading: the text
  was lost on reload or disconnect unless downloaded. The tab keeps the table,
  the guided reading and the activities, and says that the answers go in
  writing, outside the app. The "¿Qué muestra el caso?" column is gone.

### Added
- A test that no tab has a text box.

## 2026-10-05 (idle tabs disconnect)

### Added
- **A browser tab nobody uses for `IDLE_TIMEOUT_MINUTES` (10) is disconnected**
  (`www/idle_timeout.js`, `R/constants.R`), with a notice asking to reload the
  page. Mouse moves, clicks, typing and scrolling count as use. A forgotten tab
  no longer keeps the app running, which matters on hosting plans billed by
  active hours. Checked against the clock every 15 seconds, so it also works in
  background tabs. `NULL` never disconnects. Checked in Chromium: an idle tab
  disconnects, an active one stays connected, reloading reconnects.

## 2026-10-05 (Desafíos: hide the answers for a period)

### Added
- **`CHALLENGE_ANSWERS_HIDDEN_UNTIL`** (`R/constants.R`): up to and including
  that date, the Desafíos tab hides the hint and solution buttons and the
  "Modo docente" checkbox, and shows a notice with the date instead. The panels
  never render on the server, so their text is never sent to the browser. The
  date is checked per session, so the answers come back the next day without
  restarting the app. `NULL` (the default) never hides them. Meant for graded
  activities on the same countries as the challenges.
- Tests in `tests/testthat/test-challenge-lock.R`.

## 2026-10-04 (glossary aligned with the reference notes)

### Added
- Glossary terms of the notes that were missing: Macroeconomía, Objetivo
  macroeconómico, Indicador, Crecimiento económico, PBI (Producto Bruto Interno),
  PBI real, Empleo, Desempleo, Estabilidad de precios, Nivel general de precios,
  Déficit fiscal, Superávit fiscal, Sector externo, Balanza comercial and
  Déficit y superávit externo. Wording and examples follow the notes.
- The notes' key distinctions appear in the definitions: crecimiento económico ≠
  PBI, déficit fiscal ≠ necesariamente un problema, balanza comercial ≠ balanza
  de pagos, déficit externo ≠ necesariamente insostenibilidad externa.
- Tests in `tests/testthat/test-glossary-notes.R`: every term of the notes is
  present, order, no broken "Relacionado" links, key distinctions kept.

### Changed
- **Order:** the glossary no longer sorts alphabetically. It follows the
  structure of the notes (general concepts, then each objective with its
  indicator), as the notes' own glossary does. Terms the notes do not cover yet
  (policies, statistics) come last. The order is `GLOSSARY_ORDER` in
  `R/glossary.R`.
- "Objetivo e indicador" is now two entries, "Objetivo macroeconómico" and
  "Indicador", as in the notes. The category "Conceptos" is now "Conceptos
  generales" and comes first.
- "Crecimiento del PBI" and "Saldo comercial" are marked as the indicators the
  app uses, and linked to the notes' terms (Crecimiento económico, PBI real,
  Balanza comercial).
- "Disyuntiva (trade-off)" starts from the notes' idea (the objectives do not
  always move together) and keeps the Phillips curve as one example.
- **Explore Country:** the 📖 icon next to "País" showed the definition of GDP
  growth, which had nothing to do with the field. It is now next to the two
  objective headings (Objetivo macroeconómico, Sostenibilidad).

### Fixed
- The glossary test filtered with "All" instead of "Todos", so it checked nothing.

## 2026-10-04 (Argentina as default)

### Changed
- **Argentina is the default country in every tab** (Explorar un país,
  Comparar países, Perfil del país, Diagnóstico, Acontecimientos históricos,
  Correlaciones). It is the first of the preselected countries where several are
  shown, next to the same comparators as before. The defaults live in
  `DEFAULT_COUNTRY`, `DEFAULT_COUNTRIES` and `DEFAULT_PEERS` (`R/constants.R`).
- **Acontecimientos históricos** opens with the 2008 crisis and the COVID-19
  pandemic both ticked (COVID-19 was already there, but only 2008 was selected,
  so it looked missing).
- Tests in `tests/testthat/test-defaults.R`.

## 2026-10-04 (Global Explorer scales)

### Added
- **Global Explorer: "Escala de los ejes"** with three options. The default is
  unchanged (all countries, linear). "Sin los valores extremos" leaves out the
  countries that are orders of magnitude away from the rest (more than 10 times
  as far from the median as the 90th percentile of distances), so one case such
  as Venezuela 2019 (19.906% inflation) no longer flattens the chart, and says
  in the sidebar which countries are not drawn and their values. Argentina 2019
  (53%) stays. "Escala logarítmica simétrica" plots sign(x)·log10(1+|x|), which
  also handles zero and negative values (deflation, recessions), with ticks in
  the original units; the tooltips always show the real values.
- Tests in `tests/testthat/test-global-scales.R`.

## 2026-10-04 (data rebuild)

### Added
- **New indicators from the rebuilt snapshot**: unemployment rate (now the main
  indicator of full employment, as in the reference notes), public debt, current
  account and foreign direct investment inflows. The employment rate stays
  available under "Otros indicadores".
- **Country Profile:** the radar scores unemployment (lower is better) instead
  of the employment rate, and the sustainability table shows the fiscal balance,
  public debt, trade balance and current account with their values five years
  earlier.
- Glossary entries for Cuenta corriente and Inversión extranjera directa.
- **Explore Country: "Niveles y tasas"**, below the main chart: a price index
  built from the inflation series next to its yearly rates (IPC ≠ inflación),
  and nominal vs real GDP as indices (PBI nominal ≠ PBI real), with a log scale
  when the range is very wide. For Argentina 1995–2023, nominal GDP grew 746-fold
  and real GDP 1.7-fold.
- **Challenges** use the new series: C02 (cost of disinflation) and C06
  (recoveries) use the unemployment rate; C04 (good today, sustainable
  tomorrow?) uses unemployment, public debt and the current account, contrasting
  Spain (external imbalance), Greece (fiscal and external) and Czechia (neither).
- **Diagnóstico** lists every indicator under its objective, as in the notes'
  table: full employment shows the unemployment and employment rates, fiscal
  sustainability the fiscal balance and public debt, external sustainability the
  trade balance, current account and FDI inflows. The claim to assess now uses
  the notes' wording ("el PBI creció y el desempleo bajó") when the data allow.

## 2026-10-04

Changes to bring the app in line with the reference notes.

### Changed
- **Country Profile** now scores only the three central objectives: growth,
  employment and price stability. Fiscal and trade balances are shown beside
  the chart with their value five years earlier, and are not scored, because a
  deficit is not automatically worse than a surplus.
- Country Profile scores are now true percentile ranks, so "70 means better
  than 70% of all observations" is accurate. Price stability rewards inflation
  near 2%: deflation no longer gets the top score. Missing data shows as
  "no data" instead of a score of zero.
- **Compare Countries:** "Indexed (base = 100)" is now "Change since base
  year". GDP growth becomes a real GDP index (base year = 100); the other
  indicators show the change in percentage points. Dividing rates by their
  base-year value gave meaningless results (2% → 4% growth showed as 200).
- **Discovery Challenges:** C02 is now "The Cost of Bringing Inflation Down",
  and C04 "Good Today, Sustainable Tomorrow?" scores the central objectives
  first, then asks about fiscal and external sustainability.
- **Glossary:** recession, inflation, GDP growth, fiscal balance and trade
  balance follow the reference definitions (real vs nominal GDP, CPI vs inflation,
  "a deficit is not necessarily a problem"). New entries: Balance of Payments,
  Fiscal Sustainability, Nominal GDP.

- **The app is now in Spanish**, using the reference terms (PBI, IPC, resultado
  fiscal, pleno empleo, balanza de pagos). Country, region and income-group
  names are in Spanish too, so students can search "Alemania" or "Corea del Sur".
  Numbers in text use a decimal comma (2,5%).
- Indicators are grouped into central objectives ("¿qué está ocurriendo?") and
  sustainability objectives ("¿puede sostenerse?") in every tab, and labelled
  "Objetivo: indicador". The About window explains the difference between an
  objective and its indicator.
- New glossary entries from the reference notes: Pleno empleo, Población
  económicamente activa, Tasa de desempleo, IPC, Deflación, Deuda pública,
  Sostenibilidad externa, Objetivo e indicador, Sostenibilidad.

### Fixed
- **Explore Country:** "Shade negative GDP years" did nothing; the years in
  which GDP fell are now shaded.
- **Compare Countries:** the data table had one row per country and year, mostly
  empty; it now has one row per year and one column per country.
- Challenge solutions that the app's own data contradicted (for example,
  Russia 1999–2008 as "growth without jobs", when its employment rate rose).
  Every quoted solution is now checked against the data by the tests.
- Hyperinflation example: Argentina 1990 (2,314%) instead of 2023, which was
  far below the 50%-a-month definition.
- The glossary failed to open when the shinyWidgets package was not installed.

### Added
- **New tab "🩺 Diagnóstico" (¿Cómo está esta economía?)**: the reference notes'
  integrative case with real data. Students pick a country and a year, read each
  objective's indicator (sustainability rows also show the value five years
  earlier), write what each one shows, assess a claim built from that case
  ("La economía de … está bien porque el PBI creció…"), list the information
  they would still need, and download their answers as a text file. An optional
  guided reading describes the numbers without judging them.
- **Snapshot build collects the series the notes rely on** (not yet shown in the
  tabs): unemployment rate, public debt (IMF), current account, FDI inflows,
  CPI index, and nominal and real GDP levels. Rebuild the snapshot with
  `Rscript scripts/prepare_wdi_snapshot.R` to include them; see `data/README.md`.
- Automated tests (`Rscript tests/testthat.R`).

## 2026-10-01

### Added
- **IMF data to fill World Bank gaps.** Fiscal balance now comes from the IMF
  World Economic Outlook (general government net lending/borrowing), raising
  coverage from 49% to 78% of country-years; Japan and China now have full
  series. Missing inflation years are filled from the IMF as well
  (coverage 80% → 87%).
- **Rebuilt inflation series for Argentina, 1990–2016.** INDEC's official CPI
  is used through 2006. For 2007–2016, when the official index was discredited
  and later suspended, the app uses the median of independent provincial CPIs
  (San Luis, Neuquén, Chaco and, from 2014, the City of Buenos Aires), taken
  from [datos.gob.ar](https://datos.gob.ar).
- **Data sources in tooltips.** Hovering over an inflation or fiscal-balance
  value in Explore Country, Compare Countries or Historical Events shows where
  it comes from.
- Sources for each variable are listed in the About window, `README.md` and
  `data/README.md`.

### Changed
- The snapshot build (`scripts/prepare_wdi_snapshot.R`) reuses the World Bank
  files already downloaded to `data/wdi_download_tmp/`. Set
  `WDI_FORCE_DOWNLOAD=1` to download them again.
- The build stops with a clear message if the World Bank retires one of the
  app's indicators, instead of silently producing a snapshot without it.
- `data/wdi_snapshot.csv` is now committed to the repository, so the app runs
  right after cloning.

### Fixed
- **Explore Country** showed a blank page with "Argumento no numérico para una
  función matemática" (non-numeric argument to mathematical function), and
  **Country Profile** showed an error. Both happened because the World Bank
  retired the fiscal balance indicator, leaving that column missing. The app
  now treats any missing indicator as empty data instead of crashing.
- **Discovery Challenges:** the "Choose a challenge" list was cut off by its
  card and had to be scrolled; it now opens fully.

### Removed
- The `REFRESH_WDI` setting. It loaded World Bank data directly and skipped the
  IMF and Argentine additions. To get newer data, run
  `Rscript scripts/prepare_wdi_snapshot.R`.

## Before version control

- Seven interactive tabs: Explore Country, Compare Countries, Global Explorer,
  Country Profile, Historical Events, Discovery Challenges and Correlation
  Explorer, plus a glossary.
- Offline data snapshot built from the World Bank WDI bulk download
  (`scripts/prepare_wdi_snapshot.R`), so the app no longer calls the World Bank
  API on every launch. If the snapshot is missing, the app falls back to a disk
  cache, then the live API, then synthetic demo data.
