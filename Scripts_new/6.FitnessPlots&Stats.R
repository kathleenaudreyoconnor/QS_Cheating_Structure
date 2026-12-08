library(tidyverse)
library(emmeans)



# helper: fit log10(Fitness) ~ Starting per treatment and build a caption string
make_eq_caption <- function(df) {
  df %>%
    group_by(Treatment) %>%
    group_modify(~ {
      m  <- lm(log10(Fitness) ~ Starting, data = .x)
      a  <- coef(m)[1]
      b  <- coef(m)[2]
      r2 <- summary(m)$r.squared
      tibble(label = sprintf("%s:  log10(Fitness) = %.3f %s %.3f × Starting   (R² = %.2f)",
                             .y$Treatment, a, ifelse(b >= 0, "+", "−"), abs(b), r2))
    }) %>%
    pull(label) %>%
    paste(collapse = "\n")
}

#starting vs cheater fitness
data <- read_csv("cheaterfitness/cheatingfitnesssummary.csv")


# log10 needs strictly positive fitness values
stopifnot(all(data$Fitness > 0, na.rm = TRUE))

list <- c("WT vs ∆QS","WT vs ∆OSA∆QS","∆OSA vs ∆OSA∆QS","∆OSA vs ∆QS")

data1 <- data %>%
  filter(Treatment %in% list)

data1$Treatment_orig <- data1$Treatment   # keep original labels for matching

#rename to keep consistent with paper
data1$Treatment <- gsub("WT", "PAO1", data1$Treatment)
data1$Treatment <- gsub("OSA", "ssg", data1$Treatment)
data1$Treatment <- gsub("QS", "lasR∆rhlR", data1$Treatment)

# equations (computed AFTER renaming so labels match the legend)
eq1 <- make_eq_caption(data1)

#make graph
plot1 <- ggplot(data1, aes(x = Starting, y = Fitness, color = Treatment)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_y_log10() +
  theme_minimal(base_size = 24) +
  labs(
    title = "Cheater Fitness vs Starting",
    x = "Starting",
    y = "Fitness (log10 scale)",
    color = "Treatment",
    caption = eq1
  ) +
  theme(plot.caption = element_text(hjust = 0, size = 16, lineheight = 1.1))

ggsave("Figures/CheaterFitness.png", plot = plot1, width = 15, height = 7, dpi = 300, bg = 'white')


#invasion figure
unique(data$Treatment)

list2 <- c("∆ssg Fitness (against PAO1)",
           "PAO1 Fitness (against ∆wbpL)",
           "PAO1 Fitness (against ∆ssg)")

data2 <- data %>%
  filter(Treatment %in% list2)

eq2 <- make_eq_caption(data2)

#make graph
plot2 <- ggplot(data2, aes(x = Starting, y = Fitness, color = Treatment)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_y_log10() +
  theme_minimal(base_size = 24) +
  labs(
    title = "Invasion Tests",
    x = "Starting",
    y = "Fitness (log10 scale)",
    color = "Treatment",
    caption = eq2
  ) +
  theme(plot.caption = element_text(hjust = 0, size = 16, lineheight = 1.1))

ggsave("Figures/Invasion.png", plot = plot2, width = 15, height = 6.5, dpi = 300, bg = 'white')


############################################################
# STATS: all models on log10(Fitness), same scale as the figure
############################################################
data1 <- data1 %>% mutate(log_fit = log10(Fitness))

#TEST 1: are treatments significantly different at Starting = 0.1 (1/10)?
model <- lm(log_fit ~ Treatment * Starting, data = data1)

# Predictions at Starting = 0.1, back-transformed to the fitness scale.
# CIs are computed on the log10 scale, then 10^ is applied,
# so they can never go below 0.
new_data <- data.frame(Treatment = unique(data1$Treatment), Starting = 0.1)

pred <- predict(model, newdata = new_data, interval = "confidence")
results <- cbind(new_data, pred) %>%
  transmute(Treatment, Starting,
            log10_fit = fit, log10_lwr = lwr, log10_upr = upr,
            Fitness     = 10^fit,        # geometric mean fitness
            Fitness_lwr = 10^lwr,
            Fitness_upr = 10^upr)
print(results)

# Pairwise comparisons at Starting = 0.1 (Tukey).
# emmeans recognises the log10 response, so type = "response" gives
# RATIOS of geometric mean fitness (back-transformed differences).
emms <- emmeans(model, ~ Treatment, at = list(Starting = 0.1))

pairwise_log   <- pairs(emms)                       # differences in log10 units
pairwise_ratio <- pairs(emms, type = "response")    # fitness ratios
print(pairwise_log)
print(summary(pairwise_ratio, infer = c(TRUE, TRUE)))   # ratios with 95% CIs

# Group means on the fitness scale with 95% CIs
print(summary(emms, type = "response"))

#TEST 2: are log10(fitness) and Starting correlated? (Pearson on log scale)
correlation_results <- data1 %>%
  group_by(Treatment) %>%
  summarize(
    cor     = cor(Starting, log_fit, method = "pearson"),
    p_value = cor.test(Starting, log_fit, method = "pearson")$p.value
  )
print(correlation_results)

#TEST 3: slope of log10(fitness) vs Starting, with CI and back-transformed effect
model_results <- data1 %>%
  group_by(Treatment) %>%
  group_modify(~ {
    m  <- lm(log_fit ~ Starting, data = .x)
    ci <- confint(m)["Starting", ]
    tibble(
      slope             = coef(m)["Starting"],
      slope_lwr         = ci[1],
      slope_upr         = ci[2],
      p_value           = summary(m)$coefficients["Starting", 4],
      # fold change in fitness for each +0.1 in Starting
      fold_change_per_0.1     = 10^(0.1 * slope),
      fold_change_per_0.1_lwr = 10^(0.1 * slope_lwr),
      fold_change_per_0.1_upr = 10^(0.1 * slope_upr)
    )
  })
print(model_results)


############################################################
# Fitness vs NNDist fold change (red and green)
############################################################

# --- A. fitness per mix: model prediction at a chosen Starting value ---
pred_start <- 0.1   # must lie inside the observed Starting range (see notes)

fit_model <- lm(log_fit ~ Treatment_orig * Starting, data = data1)
fit_pred  <- data.frame(Treatment_orig = unique(data1$Treatment_orig),
                        Starting = pred_start)
fit_pred  <- cbind(fit_pred, predict(fit_model, fit_pred, interval = "confidence")) %>%
  transmute(Treatment_orig,
            log_fit = fit, log_fit_lwr = lwr, log_fit_upr = upr)

# --- B. map fitness labels to the (social) NNDist treatment labels ---
key <- tribble(
  ~Treatment_orig,   ~Treatment,
  "WT vs ∆QS",       "Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
  "WT vs ∆OSA∆QS",   "Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
  "∆OSA vs ∆QS",     "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry",
  "∆OSA vs ∆OSA∆QS", "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry"
)
stopifnot(all(key$Treatment_orig %in% fit_pred$Treatment_orig))

# --- C. NNDist fold change from the replicate-level paired tests ---
nn <- read_csv("outputfiles/pairedttest_replicate_level.csv") %>%
  filter(Treatment %in% key$Treatment) %>%
  mutate(measure = case_when(
    str_detect(comparison, "red$")   ~ "Red: cross (R to G) / red",
    str_detect(comparison, "green$") ~ "Green: cross (G to R) / green")) %>%
  select(Treatment, measure,
         log_fc = mean_diff, log_fc_lwr = ci_low, log_fc_upr = ci_high)

# --- D. combine ---
combined <- key %>%
  left_join(fit_pred, by = "Treatment_orig") %>%
  left_join(nn, by = "Treatment")

stopifnot(!anyNA(combined$log_fc))   # fails if labels don't match script 3 output
print(combined)

# --- E. plot (log10 scales; points = treatment mixes, bars = 95% CIs) ---
plot3 <- ggplot(combined, aes(x = log_fc, y = log_fit, color = Treatment)) +
  geom_hline(yintercept = 0, linetype = "dotted") +
  geom_vline(xintercept = 0, linetype = "dotted") +
  geom_errorbar(aes(ymin = log_fit_lwr, ymax = log_fit_upr), width = 0) +
  geom_errorbarh(aes(xmin = log_fc_lwr, xmax = log_fc_upr), height = 0) +
  geom_point(size = 4) +
  geom_smooth(aes(group = 1), method = "lm", se = FALSE,
              color = "black", linetype = "dashed") +
  facet_wrap(~ measure) +
  theme_minimal(base_size = 20) +
  labs(x = "log10 NNDist fold change (cross / same-colour)",
       y = paste0("log10 cheater fitness (at Starting = ", pred_start, ")"),
       color = "Treatment") +
  theme(legend.position = "bottom", legend.direction = "vertical")

ggsave("Figures/Fitness_vs_NNDist_foldchange.png", plot = plot3,
       width = 14, height = 8, dpi = 300, bg = "white")

# --- F. correlation ---
cor_results <- combined %>%
  group_by(measure) %>%
  summarize(n        = n(),
            pearson  = cor(log_fc, log_fit),
            p_pearson  = cor.test(log_fc, log_fit)$p.value,
            spearman = cor(log_fc, log_fit, method = "spearman"),
            .groups = "drop")
print(cor_results)

write_csv(combined,    "outputfiles/fitness_vs_nndist_foldchange_data.csv")
write_csv(cor_results, "outputfiles/fitness_vs_nndist_foldchange_cor.csv")
