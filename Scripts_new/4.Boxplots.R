library(tidyverse)

rm(list = ls())

rep_means <- read_csv("outputfiles/replicate_means_log10.csv")

rep_means <- rep_means %>%
  mutate(Treatment = if_else(Treatment == "Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherryssg",
                             "Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry", Treatment))

metric_levels <- c("red", "green", "cross_R_to_G", "cross_G_to_R")
color_mapping <- c("red"          = "coral2",
                   "green"        = "limegreen",
                   "cross_R_to_G" = "black",
                   "cross_G_to_R" = "grey50")

# one row per replicate x metric (mean log10 NNDist, images already averaged)
long_all <- rep_means %>%
  pivot_longer(c(red, green, cross_R_to_G, cross_G_to_R),
               names_to = "Metric", values_to = "Value") %>%
  mutate(Metric = factor(Metric, levels = metric_levels))

plot_group <- function(treatments, file, width = 20, height = 5, wrap = 10) {
  d <- long_all %>%
    filter(Treatment %in% treatments) %>%
    mutate(Treatment = factor(Treatment, levels = treatments))
  
  p <- ggplot(d, aes(x = Metric, y = Value, fill = Metric)) +
    geom_boxplot(outlier.shape = NA, alpha = 0.8) +
    geom_point(position = position_jitter(width = 0.1, height = 0), size = 2) +  # one point per replicate
    scale_fill_manual(values = color_mapping) +
    facet_wrap(~ Treatment, nrow = 1,
               labeller = labeller(Treatment = label_wrap_gen(wrap))) +
    theme_minimal() +
    labs(x = "", y = "Mean Log10(NNDist)") +
    theme(axis.text.x  = element_text(angle = 45, hjust = 1, size = 18),
          axis.text.y  = element_text(size = 18),
          axis.title.y = element_text(size = 20),
          strip.text   = element_text(size = 18),
          legend.position = "none")
  
  ggsave(file, plot = p, width = width, height = height, dpi = 300, bg = "white")
  p
}

dir.create("Figures", showWarnings = FALSE)

plot_group(c("Asocial: PAO1 GFP-PAO1 mCherry",
             "Asocial: Δssg GFP-Δssg mCherry",
             "Asocial: PAO1 GFP-Δssg mCherry"),
           "Figures/asocial_controls_boxplot.png", width = 20)

plot_group(c("Social: PAO1 GFP-PAO1 mCherry",
             "Social: Δssg GFP-Δssg mCherry",
             "Social: PAO1 GFP-Δssg mCherry"),
           "Figures/social_controls_boxplot.png", width = 20)

plot_group(c("Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
             "Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
             "Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
             "Asocial: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"),
           "Figures/asocial_cheats_boxplot.png")

plot_group(c("Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
             "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
             "Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
             "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"),
           "Figures/social_cheats_boxplot.png")


