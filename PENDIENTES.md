# Pendientes

Sin decidir (con recomendación).

- **28 advertencias de plotly en la suite** (`line.width does not currently
  support multiple values`), en los tests del Explorador Global
  (`test-global-scales.R`, `test-modules.R:58`). Las emite `plotly:::map_size`
  en toda traza scatter con `size = ~...` mapeado; el gráfico se dibuja bien.
  Opciones: dejarlas (costo: ruido en la salida); pasar el tamaño por
  `marker = list(size = ...)` con la escala hecha a mano (costo: cambia cómo se
  ven las burbujas y hay que revisarlas); silenciarlas en el test (costo: oculta
  advertencias nuevas). Recomendado: dejarlas.
- **Completar la lista privada** `.git/info/private-patterns` con los nombres del
  curso, la institución, el docente y los estudiantes (hoy solo tiene dos
  términos). Recomendado: hacerlo en cada clon donde se trabaje.
- **Respaldo del lado del servidor.** Los hooks locales se saltan con
  `--no-verify`. Una GitHub Action con la lista en un secret avisaría después del
  push, pero no lo impide. Recomendado: no hacerlo por ahora.
- **Redesplegar la app en Posit Connect Cloud** desde este repo (ya se llama
  `macro-indicators-app`; el repo anterior quedó archivado y privado como
  `macro-indicators-app-old`). La URL de la app cambia: actualizarla en la página
  real. Recomendado: en una sesión aparte.
- **Dónde vive la página real**, fuera de este repo (sin decidir). Recomendado: un
  repo privado, desplegado a Netlify desde ese repo.
