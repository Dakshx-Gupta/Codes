battery_life <- c(5.2, 5.5, 5.1, 5.8, 5.4, 5.6, 5.3, 5.7)

# Perform one-sided One-Sample t-test (H0: mu = 5, H1: mu > 5)
t_result <- t.test(battery_life, mu = 5, alternative = "greater", conf.level = 0.95)

sample_mean <- mean(battery_life)
sample_sd <- sd(battery_life)
t_stat <- t_result$statistic
df <- t_result$parameter
p_val <- t_result$p.value

cat("One-Sample t-Test Results (One-Sided)\n")
cat("Sample Mean: ", sample_mean, "\n")
cat("Sample Standard Deviation: ", round(sample_sd, 4), "\n")
cat("t-Statistic: ", round(t_stat, 4), "\n")
cat("Degrees of Freedom: ", df, "\n")
cat("p-value: ", round(p_val, 6), "\n\n")

if (p_val < 0.05) {
  cat("Reject H0 at the 5% significance level. 
      There is sufficient evidence that the mean battery life is greater than 5 hours.\n")
} else {
  cat("Fail to reject H0 at the 5% significance level. 
      There is insufficient evidence to claim that the mean battery life is greater than 5 hours.\n")
}
