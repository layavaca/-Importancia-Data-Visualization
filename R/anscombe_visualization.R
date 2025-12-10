library(tidyverse)

# Cargar el Cuarteto de Anscombe desde CSV
df <- read_csv("../data/df_anscombe.csv")

p <- ggplot(df, aes(x = x, y = y)) +
  geom_point(color = "darkblue", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  facet_wrap(~group, ncol = 2) +
  theme_minimal() +
  labs(
    title = "Cuarteto de Anscombe",
    subtitle = "Visualización por grupos con la misma regresión",
    x = "X",
    y = "Y"
  )

ggsave(
  "../images/anscombe_quartet.png",
  p,
  width = 8,
  height = 6,
  dpi = 300
)
