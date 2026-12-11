data(faithful)
set.seed(123)

# a) Generate 100 observations from each distribution
bin = rbinom(100, size = 10, prob = 0.4)
bin
pois = rpois(100, lambda = 4)
pois
norm = rnorm(100, mean = 50, sd = 10)
norm

# b) Mean and standard deviation
mean(bin)
sd(bin)
mean(pois)
sd(pois)
mean(norm)
sd(norm)

# c) Histograms
par(mfrow = c(1, 3))
hist(bin,  main = "Binomial (n=10, p=0.4)",   xlab = "Value", col = "skyblue")
hist(pois, main = "Poisson (lambda=4)",       xlab = "Value", col = "lightgreen")
hist(norm, main = "Normal (mu=50, sd=10)",    xlab = "Value", col = "orange")
par(mfrow = c(1, 1))

# d) Binomial and Poisson are discrete and slightly right-skewed
# Normal is continuous, symmetric and bell-shaped.
