# Pendientes

Sin decidir (con recomendación).

- **Una falla de test que ya existía.** `Rscript tests/testthat.R` da 788 pasan, 1
  falla, igual en el repo anterior. El error sale de `plotly:::map_size` al
  renderizar un gráfico del test `test-global-scales.R` (línea 30), con plotly
  4.12.0 y R 4.5.3. Sin diagnosticar si es de la versión de plotly o del código.
  Recomendado: investigarlo antes de depender de la suite en CI.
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
