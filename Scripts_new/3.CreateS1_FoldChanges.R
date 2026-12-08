library(tidyverse)

############################################################
# Read the outputs of script 3
############################################################
means <- read_csv("logtransformed_meansbyreplicate.csv")              # mean of replicate means
res   <- read_csv("pairedttest_replicate_level.csv")     # paired tests, Holm p

############################################################
# One row per treatment: test results for both comparisons
############################################################
res_wide <- res %>%
  mutate(comparison = recode(comparison,
                             "cross_R_to_G vs red"   = "red",
                             "cross_G_to_R vs green" = "green")) %>%
  select(Treatment, family, comparison, ratio, ratio_low, ratio_high, p) %>%
  pivot_wider(names_from  = comparison,
              values_from = c(ratio, ratio_low, ratio_high, p),
              names_glue  = "{.value}_{comparison}")

tbl <- means %>%
  left_join(res_wide, by = "Treatment")

############################################################
# Section labels and row order
############################################################
section_labels <- c("Asocial controls" = "Asocial Means",
                    "Social controls"  = "Social Means",
                    "Asocial cheats"   = "Asocial Cheat Means",
                    "Social cheats"    = "Social Cheat Means",
                    "PK cheats"        = "PK Cheat Means")

# Preferred order within sections (any treatment not listed goes last in its section)
treatment_order <- c(
  "Asocial: PAO1 GFP-PAO1 mCherry", "Asocial: Δssg GFP-Δssg mCherry", "Asocial: PAO1 GFP-Δssg mCherry",
  "Social: PAO1 GFP-PAO1 mCherry",  "Social: Δssg GFP-Δssg mCherry",  "Social: PAO1 GFP-Δssg mCherry",
  "Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry", "Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
  "Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry", "Asocial: Δssg GFP-PAO1ΔlasRΔrhlR mCherry",
  "Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",  "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
  "Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",  "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry",
  "PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",      "PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
  "PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",      "PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry")

tbl <- tbl %>%
  mutate(section = factor(section_labels[family], levels = section_labels)) %>%
  arrange(section, match(Treatment, treatment_order))

############################################################
# Formatting helpers
############################################################
fmt_p     <- function(p) if_else(p < 0.001, "<0.001", sprintf("%.3f", p))
fmt_ratio <- function(r, lo, hi) sprintf("%.2f (%.2f-%.2f)", r, lo, hi)

table_s1 <- tbl %>%
  transmute(
    section,
    Treatment,
    `NNDist Red-to-Red Mean`     = sprintf("%.3f", red),
    `NNDist Cross Mean (R to G)` = sprintf("%.3f", cross_R_to_G),
    `Fold Change: Cross (R to G) / Red`     = fmt_ratio(ratio_red, ratio_low_red, ratio_high_red),
    `Adjusted p-value: Cross (R to G) vs Red` = fmt_p(p_red),
    `NNDist Green-to-Green Mean`   = sprintf("%.3f", green),
    `NNDist Cross Mean (G to R)`   = sprintf("%.3f", cross_G_to_R),
    `Fold Change: Cross (G to R) / Green`     = fmt_ratio(ratio_green, ratio_low_green, ratio_high_green),
    `Adjusted p-value: Cross (G to R) vs Green` = fmt_p(p_green)
  )

############################################################
# Insert a header row for each section, then save
############################################################
table_s1_out <- table_s1 %>%
  group_split(section, .keep = TRUE) %>%
  map_dfr(function(d) {
    header <- tibble(Treatment = as.character(d$section[1]))
    bind_rows(header, d %>% select(-section) %>% mutate(across(everything(), as.character)))
  })

table_s1_out[is.na(table_s1_out)] <- ""
write_csv(table_s1_out, "TableS1_NNDist_replicate_level.csv")
table_s1_out