data(HairEyeColor)

# a) Observed frequencies of hair colour (summed over eye colour and sex)
observed = apply(HairEyeColor, 1, sum)
observed

# b) Hypotheses (write as comments)
# H0: All four hair colours occur in equal proportions (each = 0.25)
# H1: At least one hair colour proportion is different

# c) Chi-square goodness-of-fit test
chisq.test(observed, p = rep(0.25, 4))

# d) Interpretation
# If p-value < 0.05, reject H0: hair colours are not equally distributed.
# If p-value >= 0.05, fail to reject H0.

