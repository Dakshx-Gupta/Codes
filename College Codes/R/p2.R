data(mtcars)

# a) Simple linear regression (least squares)
model = lm(mpg ~ wt, data = mtcars)
summary(model)

# b) Regression equation and residuals
coef(model)
residuals(model)

# c) Scatter plot with fitted line
plot(mtcars$wt, mtcars$mpg,
     main = "mpg vs Weight", xlab = "Weight (1000 lbs)", ylab = "Miles per gallon",
     pch = 16, col = "blue")
abline(model, col = "red", lwd = 2)

# d) Predict mpg for wt = 3.0
predict(model, newdata = data.frame(wt = 3.0))

