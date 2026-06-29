## ---- visualise-data

# point and uncertainty estimates
summary_data <- data_bfi_complete %>%
  group_by(gender_rl) %>%
  summarise(
    mean = mean(a_mean, na.rm = TRUE),
    sd = sd(a_mean, na.rm = TRUE),
    n = sum(!is.na(a_mean)),
    se = sd / sqrt(n),
    lower = mean - 1.96 * se,
    upper = mean + 1.96 * se
  )

# plot data
ggplot(summary_data,
       aes(x = gender_rl, y = mean)) +
  geom_point(size = 3) +
  geom_errorbar(
    aes(ymin = lower, ymax = upper),
    width = 0.1
  ) +
  labs(
    title = "Agreeableness by Gender",
    x = "Gender",
    y = "Mean Agreeableness Score"
  ) +
  theme_minimal()
