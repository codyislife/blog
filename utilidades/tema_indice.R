# Paleta y tema de ggplot2 del blog.
# Uso en un post:   source("utilidades/tema_indice.R")
#
# Para que un gráfico cambie solo con el modo claro/oscuro del sitio, usa en el chunk:
#   #| renderings: [light, dark]
# y dibuja el gráfico dos veces: con theme_indice("claro") y con theme_indice("oscuro").
# (Hay un ejemplo en posts/2026-12-10-matricula-r/index.qmd)

library(ggplot2)

indice_colores <- list(
  claro = list(
    texto = "#142033", texto_suave = "#5A6678", rejilla = "#D5DCE5",
    datos = c("#1E4E8C", "#4A90D9", "#9CC3EB", "#E39B2D", "#2E9C8F", "#7A8799"),
    secuencial = c("#EAF2FB", "#BFD7F2", "#7FAEE3", "#3B7DD0", "#1E4E8C", "#0E2A52"),
    divergente = c("#C27C0E", "#E8C27A", "#E8ECF2", "#7FAEE3", "#1E4E8C")
  ),
  oscuro = list(
    texto = "#E6EBF2", texto_suave = "#93A0B2", rejilla = "#2A3646",
    datos = c("#6FA8F0", "#3B7DD0", "#BFD7F2", "#F0B44C", "#4CC2B3", "#93A0B2"),
    secuencial = c("#1C2633", "#1E4E8C", "#3B7DD0", "#6FA8F0", "#A9CBF5", "#E6F0FC"),
    divergente = c("#F0B44C", "#8A6A2E", "#2A3646", "#3B7DD0", "#6FA8F0")
  )
)

theme_indice <- function(modo = c("claro", "oscuro"), base_size = 13) {
  modo <- match.arg(modo)
  col <- indice_colores[[modo]]
  theme_minimal(base_size = base_size) %+replace%
    theme(
      plot.background   = element_rect(fill = "transparent", colour = NA),
      panel.background  = element_rect(fill = "transparent", colour = NA),
      legend.background = element_rect(fill = "transparent", colour = NA),
      text              = element_text(colour = col$texto),
      axis.text         = element_text(colour = col$texto_suave),
      panel.grid.major  = element_line(colour = col$rejilla, linewidth = 0.4),
      panel.grid.minor  = element_blank(),
      plot.title        = element_text(face = "bold", size = rel(1.2), hjust = 0, margin = margin(b = 6)),
      plot.subtitle     = element_text(colour = col$texto_suave, hjust = 0, margin = margin(b = 10)),
      plot.caption      = element_text(colour = col$texto_suave, size = rel(0.75), hjust = 0, margin = margin(t = 10)),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      legend.position   = "top",
      legend.justification = "left"
    )
}

# Escalas de color
scale_colour_indice <- function(modo = "claro", ...) {
  scale_colour_manual(values = indice_colores[[modo]]$datos, ...)
}
scale_fill_indice <- function(modo = "claro", ...) {
  scale_fill_manual(values = indice_colores[[modo]]$datos, ...)
}
scale_fill_indice_c <- function(modo = "claro", ...) {      # continua (mapas de calor, coropletas)
  scale_fill_gradientn(colours = indice_colores[[modo]]$secuencial, ...)
}
scale_fill_indice_div <- function(modo = "claro", ...) {    # divergente (sobre / bajo un promedio)
  scale_fill_gradientn(colours = indice_colores[[modo]]$divergente, ...)
}
