# Macroscopio

**La macroeconomía en datos.**

**[Abrir la demo](https://ikitay-macroscopio.share.connect.posit.cloud)**, en Posit Connect Cloud.

[![tests](https://github.com/ikitay/macroscopio/actions/workflows/tests.yml/badge.svg)](https://github.com/ikitay/macroscopio/actions/workflows/tests.yml)
![R](https://img.shields.io/badge/R-Shiny-276DC3?logo=r&logoColor=white)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-blue)

Una aplicación web en R Shiny para que estudiantes de los primeros años de economía lean la situación
macroeconómica de un país con datos reales: qué está ocurriendo (crecimiento, empleo, precios) y si puede
sostenerse (situación fiscal y externa). Trae unos 215 países, de 1990 a 2023, con datos del Banco Mundial y del
FMI. La interfaz está en castellano rioplatense y sigue el apunte *La mirada macroeconómica: objetivos e
indicadores*.

![Explorar un país: los indicadores de la Argentina, con la fuente de un dato al pasar el mouse](docs/img/explorar.png)

## El problema docente

Un apunte de macroeconomía enseña a distinguir objetivos de indicadores con casos armados para que se lean bien.
Los datos reales no son así: tienen huecos, cambian de fuente en medio de una serie, mezclan tasas con niveles y
traen valores extremos que aplastan un gráfico. Ahí es donde un estudiante aprende a leer evidencia, y también
donde se equivoca:

- **Lee un solo número.** «La economía está bien porque el PBI creció» deja afuera el empleo, los precios y la
  sostenibilidad.
- **Confunde una tasa con un nivel.** Un año con +2% de crecimiento puede seguir por debajo del PBI de años
  anteriores.
- **Copia un dato sin su fuente**, o sin ver que la fuente cambió. La inflación de la Argentina entre 2007 y 2016 no
  sale del índice oficial, que en esos años perdió credibilidad y después se suspendió.
- **Pierde el tiempo buscando.** Bajar series del Banco Mundial y del FMI, cada una con su formato, se come las horas
  que deberían ir a interpretar.

La app pone los datos de todos los países en un mismo lugar, con la estructura del apunte, y deja a la vista lo que
complica la lectura en lugar de esconderlo.

## Qué hace

Ocho pestañas: primero las herramientas, de un país a todos, y al final dos actividades.

| Pestaña | Para qué sirve |
|---|---|
| 🔍 Explorar un país | Los indicadores de un país a lo largo del tiempo, con los años de caída del PBI sombreados. Incluye «Niveles y tasas» (PBI real e índice de precios) y una tabla de datos para copiar |
| ⚖️ Comparar países | Las trayectorias de hasta seis países en un indicador |
| 📅 Acontecimientos históricos | Cinco crisis (asiática, argentina, financiera global, COVID-19, energética europea) marcadas sobre las series |
| 🕸️ Perfil del país | Los tres objetivos centrales de hasta cuatro países en un año, puntuados frente a todos los países; la sostenibilidad al lado, sin puntaje |
| 🌍 Explorador global | Burbujas animadas con todos los países: dos indicadores, un año |
| 📊 Correlaciones | Si dos indicadores se mueven juntos, con cuántos años se calcula |
| 🧩 Caso integrador | El caso integrador del apunte («¿Cómo está esta economía?») con un país y un año reales |
| 🎯 Desafíos | Siete investigaciones guiadas, con pistas, soluciones y notas para docentes |

Nueve indicadores, agrupados por objetivo como en el apunte: crecimiento del PBI real, tasa de desempleo, tasa de
empleo, inflación, resultado fiscal, deuda pública, saldo comercial, cuenta corriente e inversión extranjera
directa.

## Capturas

**La tabla de datos.** Lo que muestra el gráfico, una fila por año, para pegar en un documento o en una planilla.
Al pie va la fuente de cada indicador, con los años de cada una cuando la fuente cambia dentro del período.

![Tabla de datos de la Argentina, 1995–2023, con el botón «Copiar tabla» y las fuentes al pie](docs/img/tabla.png)

**El caso integrador.** Las actividades del apunte con datos reales. La afirmación que hay que evaluar se arma con
los resultados favorables de ese año, y la lectura guiada describe los números sin interpretarlos.

![Caso integrador: Argentina 2017, con la lectura guiada y la afirmación para evaluar](docs/img/caso-integrador.png)

**El explorador global sin los valores extremos.** La app dice qué países quedaron fuera del gráfico y con qué
valores.

![Explorador global: inflación y crecimiento en 2019, con Venezuela y Zimbabue listados fuera del gráfico](docs/img/explorador-global.png)

## Decisiones de diseño

- **La estructura del apunte.** Los indicadores se agrupan en objetivos centrales («¿qué está ocurriendo?») y de
  sostenibilidad («¿puede sostenerse?»), con los mismos nombres que usa el apunte. Un indicador no es el objetivo:
  el PBI real se mira para seguir el crecimiento, como un termómetro se mira para saber si hay fiebre.
- **Cada dato con su fuente.** Al pasar el mouse sobre un punto aparecen el organismo y la serie de ese valor, en
  todos los gráficos. Cuando una serie se completa con otra fuente (el FMI donde falta el Banco Mundial, los IPC
  provinciales en la Argentina), la fuente se ve año por año.
- **Tasa no es nivel.** Junto al crecimiento y la inflación, un aviso lleva a «Niveles y tasas», donde el PBI real
  aparece como índice con base en el primer año del período.
- **Lo que se ve es lo que se copia.** La tabla de datos sigue al gráfico, sin selectores propios: elegir los
  indicadores es parte del trabajo del estudiante.
- **La app describe y el estudiante interpreta.** La lectura guiada del caso integrador dice qué muestran los
  números, nunca si son buenos o malos. El perfil del país puntúa solo los objetivos centrales: la sostenibilidad
  depende de trayectorias que un puntaje de un año no capta.
- **Nada se esconde sin decirlo.** Un dato que falta se muestra como «s/d» o queda en blanco, nunca como cero. Un
  país que no entra en el gráfico se nombra.
- **No guarda nada.** No hay cuentas, formularios ni cuadros de texto: las respuestas se escriben fuera de la app.
  No hay datos de estudiantes que proteger porque no se recoge ninguno.
- **Los mismos números para todos.** Los datos vienen en un archivo incluido en el repo, no de una consulta en vivo
  a las APIs. La app funciona aunque el Banco Mundial no responda, y lo que muestra coincide con la planilla que se
  puede repartir si la app no está disponible.
- **Pensada para un trabajo evaluado.** Las soluciones de Desafíos pueden quedar bajo candado hasta una fecha
  (`CHALLENGE_ANSWERS_HIDDEN_UNTIL`), para que no resuelvan las preguntas de un trabajo sobre los mismos países. Una
  pestaña sin uso durante 10 minutos se pausa, así una pestaña olvidada no mantiene el servidor encendido.

## Cómo se usa en un curso

`docs/consigna/index.html` es una plantilla genérica de la página que acompaña a la app en un trabajo grupal: la
pregunta general, una consigna por caso, la plantilla del informe en diez apartados y la rúbrica. Es una sola
página estática, sin compilación. `netlify.toml` publica esa carpeta en Netlify y `.rscignore` la deja fuera del
despliegue de Shiny. El contenido real de cada curso no se guarda en este repo: se publica desde una carpeta aparte
con `npx netlify deploy --prod --dir=<carpeta>`.

## Uso local

```r
install.packages(c("shiny", "bslib", "plotly", "dplyr", "tidyr",
                   "WDI", "cachem", "shinyWidgets"))

shiny::runApp(".")   # usa data/wdi_snapshot.csv, incluido en el repo
```

## Tests

Hace falta además `testthat`. Desde la raíz de la app (`Rscript` tiene que estar en el `PATH`; en Windows está en
`C:\Program Files\R\R-<versión>\bin`):

```sh
Rscript tests/testthat.R
```

Los tests cargan los datos incluidos, arman la interfaz de cada pestaña y dibujan cada gráfico y cada panel con
datos reales: un cambio que rompe una pestaña hace fallar la corrida. GitHub Actions corre el mismo comando en cada
push, en una máquina Ubuntu limpia (`.github/workflows/tests.yml`); la insignia de arriba muestra el último
resultado.

## Contenido privado fuera de este repo público

`scripts/public-guard.sh` bloquea direcciones de correo, direcciones de Netlify y de Posit Connect, y los términos
de una lista privada. La lista va en `.git/info/private-patterns`, una expresión regular por línea, y nunca se
versiona: una lista en el repo publicaría lo que prohíbe. Los hooks se activan una vez por clon:

```sh
git config core.hooksPath .githooks
# después, crear .git/info/private-patterns con los términos que no pueden entrar
```

`pre-commit` revisa lo que está en el área de preparación; `pre-push`, cada commit que está por salir, con sus
mensajes, así que también encuentra contenido que se agregó y después se borró. `test-public-content.R` revisa los
archivos versionados (donde falta `sh`, se saltea). `--no-verify` saltea los hooks, y la lista privada no viaja
con un clon.

## Datos

| Indicador | Fuente |
|---|---|
| Crecimiento del PBI, empleo, desempleo, comercio, cuenta corriente, IED, población | Banco Mundial, WDI |
| Inflación | Banco Mundial, WDI; los años faltantes, del FMI, World Economic Outlook (`PCPIPCH`) |
| Resultado fiscal y deuda pública | FMI, World Economic Outlook (`GGXCNL_NGDP`, `GGXWDG_NGDP`), gobierno general |
| Inflación de la Argentina, 1990–2016 | IPC oficial del INDEC hasta 2006; de 2007 a 2016, la mediana de IPC provinciales independientes (San Luis, Neuquén, Chaco, CABA), vía [datos.gob.ar](https://datos.gob.ar) |

La app carga los datos en este orden:

1. **`data/wdi_snapshot.csv`**, el archivo incluido en el repo (recomendado).
2. La caché en disco o la API del Banco Mundial, solo si falta el archivo: datos del Banco Mundial sin los
   complementos del FMI ni de la Argentina.
3. Datos de demostración (25 países) si no hay nada más.

Para actualizar el archivo con datos más nuevos:

```r
install.packages(c("dplyr", "tidyr", "jsonlite"))
Rscript scripts/prepare_wdi_snapshot.R
```

Descarga el archivo completo de WDI (~280 MB comprimido, ~540 MB descomprimido) en `data/wdi_download_tmp/`, que
git ignora y se puede borrar después. Las corridas siguientes lo reutilizan; `WDI_FORCE_DOWNLOAD=1` lo descarga de
nuevo. Los complementos los aplica `scripts/supplementary_sources.R`; los detalles y la descarga manual están en
[`data/README.md`](data/README.md).

## Estructura

```
app.R                           # Punto de entrada: interfaz, modales y servidor
scripts/
  prepare_wdi_snapshot.R        # Arma data/wdi_snapshot.csv desde el CSV masivo de WDI
  supplementary_sources.R       # Completa con el FMI y los IPC de la Argentina
  public-guard.sh               # Guardia de contenido privado (hooks en .githooks/)
data/
  wdi_snapshot.csv              # Datos reales incluidos (~1 MB)
  wdi_snapshot_meta.txt         # Cómo y cuándo se armó el archivo
R/
  constants.R                   # Constantes compartidas: pestañas, años, países por defecto
  country_names_es.R            # Nombres de países, regiones y grupos de ingreso
  data_utils.R                  # Carga de datos, caché, metadatos de cada indicador
  glossary.R                    # Glosario
  events_data.R                 # Acontecimientos históricos
  challenges_data.R             # Desafíos
  mod_explore_country.R         # Pestaña 1: Explorar un país
  mod_compare_countries.R       # Pestaña 2: Comparar países
  mod_historical_events.R       # Pestaña 3: Acontecimientos históricos
  mod_country_profile.R         # Pestaña 4: Perfil del país
  mod_global_explorer.R         # Pestaña 5: Explorador global
  mod_correlation.R             # Pestaña 6: Correlaciones
  mod_diagnosis.R               # Pestaña 7: Caso integrador
  mod_challenges.R              # Pestaña 8: Desafíos
www/                            # Estilos, copia de la tabla, pausa por inactividad
tests/testthat/                 # Tests
docs/consigna/                  # Plantilla de la página del trabajo grupal
docs/img/                       # Capturas de este README
```

Los cambios están en [`changelog.md`](changelog.md).

## Autor y licencia

[Iván Kitay](https://ikitay.github.io). GPL-3.0: ver [`LICENSE`](LICENSE).
