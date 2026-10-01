library(tidyverse)

#read in output datafiles

oscaa_controls <- read.csv("oscaa_controls_output.csv")

qsm2_controls <- read.csv("qsm2_controls_output.csv")

cheats_os <- read.csv("os_cheats_output.csv")

cheats_qsm2 <- read.csv("qsm2_cheats_output.csv")

cheats_pk <- read.csv("qsm2_pk_cheats_output.csv")

#rbind these to calculate between media effects
#double sided t test
output <- rbind(oscaa_controls, qsm2_controls, cheats_os, cheats_qsm2, cheats_pk)

################################################################
#Define a function to remove outliers
#Do by image

remove_outliers <- function(df) {
  df %>%
    group_by(Names) %>%
    filter(
      CrossNNDist >= quantile(CrossNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(CrossNNDist, na.rm = TRUE),
      CrossNNDist <= quantile(CrossNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(CrossNNDist, na.rm = TRUE),
      GreenNNDist >= quantile(GreenNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(GreenNNDist, na.rm = TRUE),
      GreenNNDist <= quantile(GreenNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(GreenNNDist, na.rm = TRUE),
      RedNNDist >= quantile(RedNNDist, 0.25, na.rm = TRUE) - 1.5 * IQR(RedNNDist, na.rm = TRUE),
      RedNNDist <= quantile(RedNNDist, 0.75, na.rm = TRUE) + 1.5 * IQR(RedNNDist, na.rm = TRUE)
    ) %>%
    ungroup()
}

# Remove outliers
filtered_output <- remove_outliers(output)

#Calculate mean values by image

#qsm_controls
mean_output <- filtered_output %>%
  group_by(Names, Treatment) %>%
  summarize(
    cross_mean = mean(CrossNNDist, na.rm = TRUE),
    green_mean = mean(GreenNNDist, na.rm = TRUE),
    red_mean = mean(RedNNDist, na.rm = TRUE)
  )


# Initialize an empty data frame to store results
t_test_results_df <- data.frame(
  Metric = character(),
  Treatment_Comparison = character(),
  P_value = numeric(),
  stringsAsFactors = FALSE
)

# List of metrics to test
metrics <- c("cross_mean", "red_mean", "green_mean")

# Get unique treatment values
treatments <- unique(mean_output$Treatment)

# Loop through each unique pair of treatments
for (i in 1:(length(treatments) - 1)) {
  for (j in (i + 1):length(treatments)) {
    
    # Subset the data for the two treatments being compared
    treatment_1 <- treatments[i]
    treatment_2 <- treatments[j]
    
    group_1 <- subset(mean_output, Treatment == treatment_1)
    group_2 <- subset(mean_output, Treatment == treatment_2)
    
    # Loop through the metrics
    for (metric in metrics) {
      # Perform the t-test
      t_test <- t.test(group_1[[metric]], group_2[[metric]],
                       alternative = "two.sided", # Change to "greater" or "less" for one-tailed
                       paired = FALSE) # Change to TRUE if data is paired
      
      # Add the result to the data frame
      t_test_results_df <- rbind(t_test_results_df, data.frame(
        Metric = metric,
        Treatment_Comparison = paste(treatment_1, "vs", treatment_2),
        P_value = t_test$p.value
      ))
    }
  }
}


t_test_results_df$Adjusted_P_value <- p.adjust(t_test_results_df$P_value, method = "bonferroni")


write_csv(t_test_results_df,"ttest_output.csv")
