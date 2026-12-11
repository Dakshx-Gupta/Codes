data(iris)

# a) Random samples of size 20
set.seed(123)
with_rep = sample(iris$Sepal.Length, 20, replace = TRUE)
without_rep = sample(iris$Sepal.Length, 20, replace = FALSE)
with_rep
without_rep

# b) One-sample t-test (H0: mean = 5.8)
t.test(iris$Sepal.Length, mu = 5.8)

# c) Two-sample t-test: setosa vs versicolor
setosa = iris$Sepal.Length[iris$Species == "setosa"]
versicolor = iris$Sepal.Length[iris$Species == "versicolor"]
t.test(setosa, versicolor)
# If p-value < 0.05, the mean sepal lengths differ significantly.
