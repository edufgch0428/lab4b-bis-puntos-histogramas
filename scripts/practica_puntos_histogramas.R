
# practica_puntos_histogramas.R — Práctica guiada 4b-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_puntos_histogramas.R
#
# Requiere: ggplot2, dplyr.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

library(ggplot2)
library(dplyr)

AZUL <- "#205080"
ORO <- "#8a6d1f"

guardar <- function(p, nombre, width = 7, height = 4.2) {
  ggsave(file.path("figuras", paste0(nombre, ".png")), p,
         width = width, height = height, dpi = 150, bg = "white")
}

# TODO 0: crea la carpeta figuras/ si no existe.
#         Pista: dir.create("figuras", showWarnings = FALSE)

dir.create("figuras", showWarnings = FALSE)

# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_express.csv en `ventas` e inspecciona la estructura
#         Pista: read.csv("data/ventas_express.csv"); str(ventas); head(ventas)
# ---------------------------------------------------------------------------

ventas <- read.csv("data/ventas_express.csv")
print(dim(ventas))
str(ventas)
print(head(ventas, 5))
print(colSums(is.na(ventas)))
cat("=======================================================================\n")

# ---------------------------------------------------------------------------
# TODO 2: tablas resumen por tienda y por tipo_dia
#         Columnas: n, media, mediana, desv, minimo, maximo.
#         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
#         Pista: group_by(...) |> summarise(n = n(), media = mean(ventas), ...)
# ---------------------------------------------------------------------------

cat("====== TABLA RESUMEN POR TIENDA ======\n")

resumen_tienda <- ventas |>
  group_by(tienda) |>
  summarise(
    n = n(),
    media = round(mean(ventas), 2),
    mediana = round(median(ventas), 2),
    desv = round(sd(ventas), 2),
    minimo = min(ventas),
    maximo = max(ventas)
  )

print(resumen_tienda)

cat("====== TABLA RESUMEN POR TIPO DE DIA ======\n")

resumen_tipo <- ventas |>
  group_by(tipo_dia) |>
  summarise(
    n = n(),
    media = round(mean(ventas), 2),
    mediana = round(median(ventas), 2),
    desv = round(sd(ventas), 2),
    minimo = min(ventas),
    maximo = max(ventas)
  )

print(resumen_tipo)

cat("====== VERIFICACION DE REGISTROS ======\n")
cat("Total de registros:", nrow(ventas), "\n")
cat("Registros por tienda:", resumen_tienda$n, "\n")
cat("Registros por tipo de día:\n")
print(resumen_tipo[, c("tipo_dia", "n")])
cat("=======================================================================\n")

# ---------------------------------------------------------------------------
# TODO 3: ordena las tiendas por mediana descendente y conviértelas en factor.
#         Pista: levels = resumen_tienda$tienda (después de arrange(desc(mediana)))
#         Convierte tipo_dia en factor con niveles c("Laborable", "Fin de semana").
# ---------------------------------------------------------------------------

resumen_tienda <- resumen_tienda |>
  arrange(desc(mediana))

ventas$tienda <- factor(ventas$tienda, levels = resumen_tienda$tienda)
ventas$tipo_dia <- factor(ventas$tipo_dia, levels = c("Laborable", "Fin de semana"))

# ---------------------------------------------------------------------------
# TODO 4: gráfico de puntos por tienda
#         - geom_jitter(width = 0.16, height = 0, alpha = 0.65, color = AZUL)
#         - mediana de cada tienda: stat_summary(fun = median, fun.min = median,
#           fun.max = median, geom = "errorbar", width = 0.5, color = ORO)
#         - labs(title, x = "Tienda", y = "Ventas diarias (USD)")
#         - coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
#         - Guardar "puntos_ventas_tienda".
# ---------------------------------------------------------------------------

grafico1 <- ggplot(ventas, aes(x = tienda, y = ventas)) +
  geom_jitter(width = 0.16, height = 0, alpha = 0.65,
              color = AZUL, size = 2, seed = 7) +
  stat_summary(fun = median, fun.min = median, fun.max = median,
               geom = "errorbar", width = 0.5, color = ORO, linewidth = 1.2) +
  labs(
    title = "Ventas diarias por tienda - piloto express (30 días)",
    x = "Tienda",
    y = "Ventas diarias (USD)"
  ) +
  coord_cartesian(ylim = c(0, 4000)) +
  theme_minimal()

guardar(grafico1, "puntos_ventas_tienda")

# ---------------------------------------------------------------------------
# TODO 5: los mismos puntos, coloreados por tipo_dia
#         - aes(color = tipo_dia) + scale_color_manual(values = c("Laborable" = AZUL,
#           "Fin de semana" = ORO))
#         - Leyenda con labs(color = "Tipo de día").
#         - Guardar "puntos_ventas_tipo_dia".
# ---------------------------------------------------------------------------

grafico2 <- ggplot(ventas, aes(x = tienda, y = ventas, color = tipo_dia)) +
  geom_jitter(width = 0.16, height = 0, alpha = 0.65,
              size = 2, seed = 7) +
  scale_color_manual(values = c("Laborable" = AZUL, "Fin de semana" = ORO)) +
  labs(
    title = "Ventas diarias por tienda y tipo de dia",
    x = "Tienda",
    y = "Ventas diarias (USD)",
    color = "Tipo de día"
  ) +
  coord_cartesian(ylim = c(0, 4000)) +
  theme_minimal()

guardar(grafico2, "puntos_ventas_tipo_dia")

# ---------------------------------------------------------------------------
# TODO 6: histogramas de 10 y 40 intervalos
#         - geom_histogram(bins = b, boundary = limites[1], fill = AZUL, color = "white")
#         - limites <- range(ventas$ventas) para que todos los gráficos sean comparables.
#         - coord_cartesian(xlim = c(0, 4000)).
#         - Guardar "hist_bins10" y "hist_bins40".
# ---------------------------------------------------------------------------

valores <- ventas$ventas
limites <- range(valores)

for (b in c(10, 40)) {

  bordes <- seq(limites[1], limites[2], length.out = b + 1)

  grafico <- ggplot(ventas, aes(x = ventas)) +
    geom_histogram(breaks = bordes, fill = AZUL, color = "white") +
    labs(
      title = paste0("Distribucion de ventas diarias (", b, " intervalos)"),
      x = "Ventas diarias (USD)",
      y = "Días"
    ) +
    coord_cartesian(xlim = c(0, 4000)) +
    theme_minimal()

  guardar(grafico, paste0("hist_bins", b))
}

# ---------------------------------------------------------------------------
# TODO 7: histograma elegido (20 intervalos) con media y mediana
#         - geom_vline(xintercept = media, color = ORO) y otra discontinua para la mediana.
#         - subtitle que explique qué línea es cuál.
#         - Guardar "hist_bins20".
# ---------------------------------------------------------------------------

valores <- ventas$ventas
limites <- range(valores)

media <- mean(valores)
mediana <- median(valores)

bordes <- seq(limites[1], limites[2], length.out = 21)

grafico3 <- ggplot(ventas, aes(x = ventas)) +
  geom_histogram(breaks = bordes, fill = AZUL, color = "white") +
  geom_vline(xintercept = media, color = ORO, linewidth = 1.2) +
  geom_vline(xintercept = mediana, color = "#C4DE58",
             linewidth = 1.2, linetype = "dashed") +
  labs(
    title = "Distribucion de ventas diarias (20 intervalos)",
    subtitle = paste0("Media: ", round(media, 0),
                      " USD (línea sólida) | Mediana: ",
                      round(mediana, 0), " USD (línea discontinua)"),
    x = "Ventas diarias (USD)",
    y = "Días"
  ) +
  coord_cartesian(xlim = c(0, 4000)) +
  theme_minimal()

guardar(grafico3, "hist_bins20")

# ---------------------------------------------------------------------------
# TODO 8: histograma por tipo de día (dos paneles)
#         - aes(x = ventas, fill = tipo_dia) + geom_histogram(bins = 20, ...)
#         - facet_wrap(~ tipo_dia, ncol = 2)
#         - geom_vline con la mediana de cada grupo (data = medianas por tipo).
#         - coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)).
#         - Guardar "hist_por_tipo_dia" (width = 9.2, height = 4).
# ---------------------------------------------------------------------------

limites <- range(ventas$ventas)
bordes <- seq(limites[1], limites[2], length.out = 21)

medianas <- ventas |>
  group_by(tipo_dia) |>
  summarise(mediana = median(ventas))

grafico4 <- ggplot(ventas, aes(x = ventas, fill = tipo_dia)) +
  geom_histogram(breaks = bordes, color = "white") +
  scale_fill_manual(values = c("Laborable" = AZUL, "Fin de semana" = ORO)) +
  facet_wrap(~ tipo_dia, ncol = 2) +
  geom_vline(data = medianas, aes(xintercept = mediana),
             color = "black", linewidth = 1.2, linetype = "dashed") +
  labs(
    title = "Distribucion de ventas por tipo de día",
    x = "Ventas diarias (USD)",
    y = "Días"
  ) +
  coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)) +
  theme_minimal() +
  theme(legend.position = "none")

guardar(grafico4, "hist_por_tipo_dia", width = 9.2, height = 4)

# ---------------------------------------------------------------------------
# TODO 9: verificación final
#         - Imprime los conteos por bin para 10, 20 y 40 con hist(..., plot = FALSE).
#         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
#         - Confirma que hay 6 gráficos en figuras/.
# ---------------------------------------------------------------------------

cat("====== CONTEOS POR INTERVALO ======\n")

valores <- ventas$ventas
limites <- range(valores)

for (b in c(10, 20, 40)) {
  bordes <- seq(limites[1], limites[2], length.out = b + 1)

  conteos <- hist(valores, breaks = bordes, plot = FALSE,
                  right = FALSE, include.lowest = TRUE)$counts

  cat("Histograma con", b, "intervalos:\n")
  print(conteos)
}

cat("====== 3 VENTAS MAS BAJAS ======\n")

ventas_bajas <- ventas |>
  arrange(ventas) |>
  select(fecha, tienda, ventas) |>
  head(3)

print(ventas_bajas)

cat("====== 3 VENTAS MAS ALTAS ======\n")

ventas_altas <- ventas |>
  arrange(desc(ventas)) |>
  select(fecha, tienda, ventas) |>
  head(3)

print(ventas_altas)

cat("====== VERIFICACION DE GRAFICOS ======\n")

graficos <- list.files("figuras", pattern = "\\.png$")

print(paste("Cantidad de gráficos guardados:", length(graficos)))

if (length(graficos) == 6) {
  print("Se guardaron los 6 gráficos correctamente")
} else {
  print("Revisar la cantidad de gráficos guardados")
}

print(graficos)

cat("Listo: revisa los gráficos en figuras/\n")
