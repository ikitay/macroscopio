# Pendientes

Sin decidir (con recomendación).

- **Correr la suite de tests** (`Rscript tests/testthat.R`) en una máquina con
  `testthat`, `shiny`, `bslib`, `plotly` y `WDI`. Al crear este repo solo se
  verificó que los archivos R parsean. Recomendado: correrla antes de publicar.
- **Publicar el repo nuevo en GitHub** y redesplegar la app en Posit Connect Cloud
  desde él. La URL de la app cambia con el repo; hay que actualizarla en la
  página real. Recomendado: nombre de repo genérico.
- **Dónde vive la página real** (fuera de este repo). Recomendado: un repo privado
  o la carpeta del curso, desplegada con `npx netlify deploy --prod --dir=...`.
- **Qué hacer con el repo viejo** (historial con datos del curso): archivarlo como
  privado o borrarlo después de publicar el nuevo.
