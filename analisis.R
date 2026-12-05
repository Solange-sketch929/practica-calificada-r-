# ==============================================================================
# analisis.R - Análisis de asociación entre horas de práctica y puntaje
# ==============================================================================

# 1. Crear carpeta de resultados si no existe
if (!dir.exists("resultados")) {
  dir.create("resultados", recursive = TRUE)
}

# 2. Importar datos con ruta relativa
datos_raw <- read.csv("datos/practica.csv", stringsAsFactors = FALSE)

# 3. Verificación de estructura, identificador y rangos
stopifnot(all(c("id", "horas", "puntaje") %in% names(datos_raw)))
stopifnot(length(unique(datos_raw$id)) == nrow(datos_raw))

# Filtrar valores válidos dentro de rango (horas >= 0, puntaje entre 0 y 20) y pares completos
datos_validos <- subset(
  datos_raw,
  !is.na(horas) & horas >= 0 &
    !is.na(puntaje) & puntaje >= 0 & puntaje <= 20
)

excluidos <- setdiff(datos_raw$id, datos_validos$id)

cat("Registros recibidos:", nrow(datos_raw), "\n")
cat("Registros analizados (pares completos válidos):", nrow(datos_validos), "\n")
cat("Registro(s) excluido(s):", paste(excluidos, collapse = ", "), "\n\n")

# 4. Estadísticos descriptivos (media y desviación estándar muestral)
resumen <- data.frame(
  n_recibidos = nrow(datos_raw),
  n_analizados = nrow(datos_validos),
  excluidos = paste(excluidos, collapse = ";"),
  horas_media = mean(datos_validos$horas),
  horas_sd = sd(datos_validos$horas),
  puntaje_media = mean(datos_validos$puntaje),
  puntaje_sd = sd(datos_validos$puntaje)
)

write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

# 5. Gráfico de dispersión
png("resultados/dispersion.png", width = 800, height = 600, res = 120)
plot(
  datos_validos$horas, datos_validos$puntaje,
  main = "Relación entre horas semanales de práctica y puntaje",
  xlab = "Horas semanales de práctica con R",
  ylab = "Puntaje en evaluación (0 a 20)",
  pch = 19, col = "steelblue", cex = 1.2
)
abline(lm(puntaje ~ horas, data = datos_validos), col = "darkred", lwd = 2)
grid()
dev.off()

# 6. Prueba de correlación de Pearson bilateral (alfa = 0.05)
prueba_cor <- cor.test(
  datos_validos$horas,
  datos_validos$puntaje,
  alternative = "two.sided",
  method = "pearson",
  conf.level = 0.95
)

# Guardar resultados de la correlación
sink("resultados/correlacion.txt")
cat("=== REPORTE DE VALIDACIÓN DE DATOS ===\n")
cat("Registros recibidos:", nrow(datos_raw), "\n")
cat("Registros analizados:", nrow(datos_validos), "\n")
cat("Registro excluido por dato faltante (NA):", paste(excluidos, collapse = ", "), "\n\n")
cat("=== PRUEBA DE CORRELACIÓN DE PEARSON ===\n")
print(prueba_cor)
sink()

# 7. Registrar información de la sesión
sink("resultados/sesion.txt")
sessionInfo()
sink()

cat("Análisis ejecutado con éxito. Archivos generados en resultados/\n")
