data(faithful)
str(data)
model <- lm(waiting ~ eruptions, data = faithful)
summary(model)
predictions <- predict(model)

plot(faithful$eruptions, faithful$waiting, 
     xlab = "duration", ylab = "waiting time", main = "actual avlues")
abline(model, col = "orange")

