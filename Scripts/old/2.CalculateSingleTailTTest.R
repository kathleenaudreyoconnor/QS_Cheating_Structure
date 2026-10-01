library(tidyverse)

#read in output datafiles

oscaa_controls <- read.csv("oscaa_controls_output.csv")
oscaa_controls$Treatment <- gsub("Social", "Asocial", oscaa_controls$Treatment)

qsm2_controls <- read.csv("qsm2_controls_output.csv")

cheats_os <- read.csv("os_cheats_output.csv")

cheats_qsm2 <- read.csv("qsm2_cheats_output.csv")

cheats_pk <- read.csv("qsm2_pk_cheats_output.csv")

#rbind these to calculate red/green vs cross
#single tailed t-test

output <- rbind(oscaa_controls, qsm2_controls, cheats_os, cheats_qsm2, cheats_pk)

output$logGreen <- log10(output$logGreen) #or natural log or something else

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

meanofMEAN <- mean_output %>%
  group_by(Treatment) %>%
  summarize(
    cross_meanMEAN = mean(cross_mean, na.rm = TRUE),
    green_meanMEAN = mean(green_mean, na.rm = TRUE),
    red_meanMEAN = mean(red_mean, na.rm = TRUE)
  )

write_csv(meanofMEAN,"means.csv")

#single tailed t-test to determine if
#crossdist is higher than red or green by treatment
results <- do.call(rbind, lapply(split(mean_output, mean_output$Treatment), function(df) {
  # Perform t-tests
  cross_vs_red <- t.test(df$cross_mean, df$red_mean, alternative = "greater", paired = FALSE)
  cross_vs_green <- t.test(df$cross_mean, df$green_mean, alternative = "greater", paired = FALSE)
  
  # Collect results
  data.frame(
    Treatment = unique(df$Treatment),
    Cross_vs_Red_p = cross_vs_red$p.value,
    Cross_vs_Green_p = cross_vs_green$p.value
  )
}))

results$Adjusted_P_value_CrossvsRed <- p.adjust(results$Cross_vs_Red_p, method = "bonferroni")
results$Adjusted_P_value_CrossvsGreen <- p.adjust(results$Cross_vs_Green_p, method = "bonferroni")

write_csv(results,"singletailttest.csv")
