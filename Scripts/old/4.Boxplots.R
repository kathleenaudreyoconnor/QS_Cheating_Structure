library(tidyverse)

rm(list = ls())

#read in output datafiles

oscaa_controls <- read.csv("oscaa_controls_output.csv")

qsm2_controls <- read.csv("qsm2_controls_output.csv")

cheats_os <- read.csv("os_cheats_output.csv")

cheats_qsm2 <- read.csv("qsm2_cheats_output.csv")

cheats_pk <- read.csv("qsm2_pk_cheats_output.csv")

#rbind all
output <- rbind(oscaa_controls, qsm2_controls, cheats_os, cheats_qsm2, cheats_pk)

################################################################
#remove NA values
#log transform data to normalize
#also remove outliers

# Remove NA values
output <- output %>%
  filter(!is.na(CrossNNDist) & !is.na(RedNNDist) & !is.na(GreenNNDist))

#log transform
output <- output %>%
  mutate(
    Log_CrossNNDist = log10(CrossNNDist),
    Log_RedNNDist = log10(RedNNDist),
    Log_GreenNNDist = log10(GreenNNDist)
  )

#Define a function to remove outliers
#Do by image
remove_outliers <- function(df) {
  df %>%
    group_by(Names) %>%
    filter(
      Log_CrossNNDist >= quantile(Log_CrossNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(Log_CrossNNDist, na.rm = TRUE),
      Log_CrossNNDist <= quantile(Log_CrossNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(Log_CrossNNDist, na.rm = TRUE),
      Log_GreenNNDist >= quantile(Log_GreenNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(Log_GreenNNDist, na.rm = TRUE),
      Log_GreenNNDist <= quantile(Log_GreenNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(Log_GreenNNDist, na.rm = TRUE),
      Log_RedNNDist >= quantile(Log_RedNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(Log_RedNNDist, na.rm = TRUE),
      Log_RedNNDist <= quantile(Log_RedNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(Log_RedNNDist, na.rm = TRUE)
    ) %>%
    ungroup()
}

# Remove outliers
filtered_output <- remove_outliers(output)


################################################################
#Calculate mean values by image, not raw data

mean_output <- filtered_output %>%
  group_by(Names, Treatment) %>%
  summarize(
    cross_mean = mean(Log_CrossNNDist, na.rm = TRUE),
    green_mean = mean(Log_GreenNNDist, na.rm = TRUE),
    red_mean = mean(Log_RedNNDist, na.rm = TRUE)
  )

# Split the results by different groups
control_asocial_results <- mean_output %>% filter(Treatment %in% c("Asocial: PAO1 GFP-PAO1 mCherry",
                                                                   "Asocial: Δssg GFP-Δssg mCherry",
                                                                   "Asocial: PAO1 GFP-Δssg mCherry"))


control_social_results <- mean_output %>% filter(Treatment %in% c("Social: PAO1 GFP-PAO1 mCherry",
                                                                  "Social: PAO1 GFP-Δssg mCherry",
                                                                  "Social: Δssg GFP-Δssg mCherry"))

cheats_asocial_results <- mean_output %>% filter(Treatment %in% c("Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                                  "Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                                  "Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                                  "Asocial: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))

cheats_social_results <- mean_output %>% filter(Treatment %in% c("Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                                 "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                                 "Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                                 "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))

cheats_pk_results <- mean_output %>% filter(Treatment %in% c("PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                             "PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                             "PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                             "PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))

# Pivot the data to long format for ggplot
long_control_asocial <- control_asocial_results %>%
  pivot_longer(cols = c(cross_mean, green_mean, red_mean), 
               names_to = "Metric", 
               values_to = "Value")

#set the order
long_control_asocial$Treatment <- factor(long_control_asocial$Treatment, 
                                         levels = c("Asocial: PAO1 GFP-PAO1 mCherry",
                                                    "Asocial: Δssg GFP-Δssg mCherry",
                                                    "Asocial: PAO1 GFP-Δssg mCherry"))

long_control_social <- control_social_results %>%
  pivot_longer(cols = c(cross_mean, green_mean, red_mean), 
               names_to = "Metric", 
               values_to = "Value")

#set the order
long_control_social$Treatment <- factor(long_control_social$Treatment, 
                                         levels = c("Social: PAO1 GFP-PAO1 mCherry",
                                                    "Social: Δssg GFP-Δssg mCherry",
                                                    "Social: PAO1 GFP-Δssg mCherry"))

long_cheats_asocial <- cheats_asocial_results %>%
  pivot_longer(cols = c(cross_mean, green_mean, red_mean), 
               names_to = "Metric", 
               values_to = "Value")

long_cheats_asocial$Treatment <- factor(long_cheats_asocial$Treatment, 
                                        levels = c("Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                   "Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                   "Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                   "Asocial: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))


long_cheats_social <- cheats_social_results %>%
  pivot_longer(cols = c(cross_mean, green_mean, red_mean), 
               names_to = "Metric", 
               values_to = "Value")

long_cheats_social$Treatment <- factor(long_cheats_social$Treatment, 
                                        levels = c("Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                   "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                   "Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                   "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))

long_cheats_pk <- cheats_pk_results %>%
  pivot_longer(cols = c(cross_mean, green_mean, red_mean), 
               names_to = "Metric", 
               values_to = "Value")

long_cheats_pk$Treatment <- factor(long_cheats_pk$Treatment, 
                                       levels = c("PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                                  "PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                                  "PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                                  "PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry"))

# Create separate boxplots for each group
color_mapping <- c("cross_mean" = "black", 
                   "green_mean" = "limegreen", 
                   "red_mean" = "coral2")  # Magenta-ish color

# Create separate boxplots for each group with custom colors
plot1 <- ggplot(long_control_asocial, aes(x = Metric, y = Value, fill = Metric)) +
  geom_boxplot() +
  scale_fill_manual(values = color_mapping) +  # Apply custom colors
  facet_wrap(~ Treatment, scales = "free_y", 
             labeller = labeller(Treatment = function(x) str_wrap(x, width = 5))) +  # Wrap facet labels
  theme_minimal() +
  labs(x = "Metric",
       y = "Mean Log10(NNDist)") +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, size = 14),  # Increase axis text size
    axis.text.y = element_text(size = 14),  # Increase y-axis text size
    axis.title.x = element_text(size = 16),  # Increase x-axis title size
    axis.title.y = element_text(size = 16),  # Increase y-axis title size
    strip.text = element_text(size = 12),  # Increase facet label size
  ) +
  coord_cartesian(ylim = c(-0.1, 0.2))

ggsave("asocial_controls_boxplot.png", plot = plot1, width = 10, height = 8, dpi = 300, bg = 'white')

plot2 <- ggplot(long_control_social, aes(x = Metric, y = Value, fill = Metric)) +
  geom_boxplot() +
  scale_fill_manual(values = color_mapping) +  # Apply custom colors
  facet_wrap(~ Treatment, scales = "free_y", 
             labeller = labeller(Treatment = function(x) str_wrap(x, width = 5))) +  # Wrap facet labels
  theme_minimal() +
  labs(x = "Metric",
       y = "Mean Log10(NNDist)") +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, size = 14),  # Increase axis text size
    axis.text.y = element_text(size = 14),  # Increase y-axis text size
    axis.title.x = element_text(size = 16),  # Increase x-axis title size
    axis.title.y = element_text(size = 16),  # Increase y-axis title size
    strip.text = element_text(size = 24, face = "bold"),  # Increase facet label size
    legend.position = "none"  # Remove legend
  ) +
  coord_cartesian(ylim = c(-0.08, 0.08))

ggsave("social_controls_boxplot.png", plot = plot2, width = 10, height = 8, dpi = 300, bg = 'white')

plot3 <- ggplot(long_cheats_asocial, aes(x = Metric, y = Value, fill = Metric)) +
  geom_boxplot() +
  scale_fill_manual(values = color_mapping) +  # Apply custom colors
  facet_wrap(~ Treatment, scales = "free_y", nrow = 1, 
             labeller = labeller(Treatment = function(x) str_wrap(x, width = 10))) +  # Wrap facet labels
  theme_minimal() +
  labs(x = "",
       y = "Mean Log10(NNDist)") +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, size = 14),  # Increase axis text size
    axis.text.y = element_text(size = 14),  # Increase y-axis text size
    axis.title.x = element_text(size = 16),  # Increase x-axis title size
    axis.title.y = element_text(size = 20),  # Increase y-axis title size
    strip.text = element_text(size = 24, face = "bold"),  # Increase facet label size
    legend.position = "none"  # Remove legend
  ) +
  coord_cartesian(ylim = c(-0.08, 0.25))

ggsave("boxplotsFeb2025/asocial_cheats_boxplot.png", plot = plot3, width = 20, height = 10, dpi = 300, bg = 'white')

plot4 <- ggplot(long_cheats_social, aes(x = Metric, y = Value, fill = Metric)) +
  geom_boxplot() +
  scale_fill_manual(values = color_mapping) +  # Apply custom colors
  facet_wrap(~ Treatment, scales = "free_y", nrow = 1,  # Force single row layout
             labeller = labeller(Treatment = function(x) str_wrap(x, width = 10))) +  # Wrap facet labels
  theme_minimal() +
  labs(x = "",
       y = "Mean Log10(NNDM)") +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, size = 14),  # Increase axis text size
    axis.text.y = element_text(size = 14),  # Increase y-axis text size
    axis.title.x = element_text(size = 16),  # Increase x-axis title size
    axis.title.y = element_text(size = 20),  # Increase y-axis title size
    strip.text = element_text(size = 24, face = "bold"),  # Increase facet label size
    legend.position = "none"  # Remove legend
  ) +
  coord_cartesian(ylim = c(-0.2, 0.8))

ggsave("boxplotsFeb2025/social_cheats_boxplot.png", plot = plot4, width = 20, height = 8, dpi = 300, bg = 'white')  # Increase width for better spacing

plot5 <- ggplot(long_cheats_pk, aes(x = Metric, y = Value, fill = Metric)) +
  geom_boxplot() +
  scale_fill_manual(values = color_mapping) +  # Apply custom colors
  facet_wrap(~ Treatment, scales = "free_y", nrow = 1,  # Force single row layout
             labeller = labeller(Treatment = function(x) str_wrap(x, width = 10))) +  # Wrap facet labels
  theme_minimal() +
  labs(x = "",
       y = "Mean Log10(NNDM)") +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, size = 14),  # Increase axis text size
    axis.text.y = element_text(size = 14),  # Increase y-axis text size
    axis.title.x = element_text(size = 16),  # Increase x-axis title size
    axis.title.y = element_text(size = 20),  # Increase y-axis title size
    strip.text = element_text(size = 24, face = "bold"),  # Increase facet label size
    legend.position = "none"  # Remove legend
  ) +
  coord_cartesian(ylim = c(-0.2, 0.8))

ggsave("boxplotsFeb2025/pk_cheats_boxplot.png", plot = plot5, width = 20, height = 8, dpi = 300, bg = 'white')



