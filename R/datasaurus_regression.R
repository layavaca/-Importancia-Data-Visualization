library(ggplot2)
library(datasauRus)
library(dplyr)

# Seleccionar dataset bullseye
datos_bullseye <- datasaurus_dozen %>%
  filter(dataset == "bullseye")

# Modelo 1: Regresión lineal
modelo_lineal <- lm(y ~ x, data = datos_bullseye)

# Modelo 2: Regresión polinómica (propuesta personal)
modelo_polinomico <- lm(y ~ poly(x, 2), data = datos_bullseye)

# Gráfico comparativo
p <- ggplot(datos_bullseye, aes(x = x, y = y)) +
  geom_point(color = "gray30", size = 2) +
  
  # Línea de regresión lineal
  geom_smooth(
    method = "lm",
    se = FALSE,
    color = "red",
    linewidth = 1
  ) +
  
  # Línea de regresión polinómica
  geom_smooth(
    method = "lm",
    formula = y ~ poly(x, 2),
    se = FALSE,
    color = "blue",
    linewidth = 1
  ) +
  
  labs(
    title = "Comparación de Modelos de Regresión – Dataset Bullseye",
    subtitle = paste(
      "Lineal (R² =", round(summary(modelo_lineal)$r.squared, 4), ") |",
      "Polinómica grado 2"
    ),
    x = "X",
    y = "Y",
    caption = "Rojo: Regresión lineal | Azul: Regresión polinómica"
  ) +
  theme_minimal()

# Guardar imagen
ggsave(
  filename = "../images/bullseye_regression_compare.png",
  plot = p,
  width = 7,
  height = 6,
  dpi = 300
)


