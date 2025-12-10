library(ggplot2)
library(datasauRus)

p <- ggplot(datasaurus_dozen, aes(x = x, y = y)) +
  geom_point(color = "steelblue", size = 1.5) +
  facet_wrap(~dataset) +
  theme_minimal() +
  labs(
    title = "Datasaurus Dozen",
    subtitle = "Los 13 datasets tienen estadísticas similares pero distribuciones distintas",
    x = "X",
    y = "Y"
  )

ggsave(
  filename = "../images/datasaurus_all.png",
  plot = p,
  width = 10,
  height = 8,
  dpi = 300
)

