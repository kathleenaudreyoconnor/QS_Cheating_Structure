library(tidyverse)

rm(list = ls())

############################################################
# Read in long-format output files
############################################################
files <- c("outputfiles/oscaa_controls_output.csv",
           "outputfiles/qsm2_controls_output.csv",
           "outputfiles/os_cheats_output.csv",
           "outputfiles/qsm2_cheats_output.csv",
           "outputfiles/qsm2_pk_cheats_output.csv")

# write.csv() added a row-number column (X); drop it
output <- bind_rows(lapply(files, function(f) read.csv(f) %>% select(-any_of("X"))))

# Pull replicate and image labels out of the experiment name
# (assumes names contain e.g. "rep1" and "image2"; adjust the regex if yours differ)
output <- output %>%
  mutate(replicate = str_extract(Names, regex("rep\\d+",   ignore_case = TRUE)),
         image     = str_extract(Names, regex("image\\d+", ignore_case = TRUE)))

stopifnot(!anyNA(output$replicate), !anyNA(output$image))

############################################################
# Log transform, then (optionally) remove outliers
############################################################
output <- output %>% mutate(log_dist = log10(dist))

# log10(0) = -Inf if two cells have identical coordinates; check before dropping
sum(!is.finite(output$log_dist))
output <- output %>% filter(is.finite(log_dist))

# Outlier filter within each image AND distance type
# (comment out the next block, and use filtered_output <- output, to skip it)
remove_outliers <- function(df) {
  df %>%
    group_by(Names, Treatment, type) %>%
    filter(log_dist >= quantile(log_dist, 0.25) - 1.5 * IQR(log_dist),
           log_dist <= quantile(log_dist, 0.75) + 1.5 * IQR(log_dist)) %>%
    ungroup()
}
filtered_output <- remove_outliers(output)

############################################################
# Step 1: mean log10 NNDist per image and distance type
############################################################
image_means <- filtered_output %>%
  group_by(Treatment, replicate, image, type) %>%
  summarise(mean_log = mean(log_dist), .groups = "drop") %>%
  pivot_wider(names_from = type, values_from = mean_log) %>%
  mutate(
    diff_red   = cross_R_to_G - red,     # same red cells in both measures
    diff_green = cross_G_to_R - green    # same green cells in both measures
  )

############################################################
# Step 2: average the two images within each replicate
############################################################
rep_means <- image_means %>%
  group_by(Treatment, replicate) %>%
  summarise(across(c(red, green, cross_R_to_G, cross_G_to_R, diff_red, diff_green), mean),
            n_images = n(), .groups = "drop")

# Design check: expect 3 replicates x 2 images per treatment
rep_means %>% count(Treatment, name = "n_reps") %>% print(n = Inf)
table(rep_means$n_images)

# Table of means by treatment (mean of replicate means)
meanofMEAN <- rep_means %>%
  group_by(Treatment) %>%
  summarise(across(c(red, green, cross_R_to_G, cross_G_to_R), mean), .groups = "drop")
write_csv(meanofMEAN, "logtransformed_meansbyreplicate.csv")

############################################################
# Steps 3-4: paired difference per replicate, two-sided one-sample t-test
############################################################
test_diff <- function(d) {
  tt <- t.test(d)   # one-sample, two-sided, H0: mean difference = 0
  tibble(n_reps = length(d),
         mean_diff  = mean(d),
         ci_low     = tt$conf.int[1],
         ci_high    = tt$conf.int[2],
         ratio      = 10^mean_diff,        # ratio of geometric mean distances
         ratio_low  = 10^ci_low,
         ratio_high = 10^ci_high,
         t  = unname(tt$statistic),
         df = unname(tt$parameter),
         p  = tt$p.value)
}

results <- rep_means %>%
  pivot_longer(c(diff_red, diff_green), names_to = "comparison", values_to = "diff") %>%
  mutate(comparison = recode(comparison,
                             diff_red   = "cross_R_to_G vs red",
                             diff_green = "cross_G_to_R vs green")) %>%
  group_by(Treatment, comparison) %>%
  reframe(test_diff(diff))

############################################################
# Holm adjustment within each family of treatments
############################################################
adjusted_results <- results %>%
  mutate(stage  = str_extract(Treatment, "^[^:]+"),                      # Asocial / Social / PK
         set    = if_else(str_detect(Treatment, "lasR"), "cheats", "controls"),
         family = paste(stage, set)) %>%
  group_by(family, comparison) %>%
  mutate(p_BH = p.adjust(p, method = "BH")) %>%
  ungroup() %>%
  select(-stage, -set)

write_csv(adjusted_results, "pairedttest_replicate_level_holmadjusted.csv")


write_csv(image_means, "outputfiles/image_means_log10.csv")
write_csv(rep_means,   "outputfiles/replicate_means_log10.csv")