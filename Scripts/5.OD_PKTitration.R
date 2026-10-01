#copywrite koconnor 2025

library(tidyverse)

rm(list = ls())

#read in table

od_data <- read.csv("od_data/pktitration_combined.csv")

od_data$Proteinase_K <- factor(od_data$Proteinase_K, 
                          levels = unique(od_data$Proteinase_K))

# Basic barplot
plot <- ggplot(od_data, aes(x = Proteinase_K, y = OD_600, fill = Strain)) +
  geom_col(position = "dodge", width = 0.7) +
  theme_minimal(base_size = 40) +
  labs(
    x = "Proteinase K concentration (µg/mL)",
    y = "OD600",
    fill = "Strain"
  ) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid.major.x = element_blank()
  )

ggsave("FiguresandstuffJuly2025/PK_titration.png", plot = plot, width = 20, height = 5, dpi = 300, bg = 'white')

#t-tests
# Filter only Proteinase K = 0 samples
df0 <- od_data %>% filter(Proteinase_K == 0)
df0.5 <- od_data %>% filter(Proteinase_K == 0.5)

# Pairwise t-tests across strains with Holm adjustment
t_res <- pairwise.t.test(df0$OD_600, df0$Strain, p.adjust.method = "holm")

t_res <- pairwise.t.test(df0.5$OD_600, df0.5$Strain, p.adjust.method = "holm")


