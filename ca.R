
install.packages("mlbench")
install.packages("rpart")
install.packages("rpart.plot")


library(mlbench)
library(rpart)
library(rpart.plot)
data(Sonar, package = "mlbench")
str(data)
summary(data)
set.seed(123)
sample<- sample(1:nrow(Sonar), 0.8 * nrow(Sonar))
train_data <- Sonar[sample, ]
test_data <- Sonar[-sample, ]
model <- rpart(class ~ ., data = train_data)
predictions <- predict(model, test_data, type = "class")
conf_matrix <- table(predictions, test_data$class)
accu <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(accu)
rpart.plot(model)
