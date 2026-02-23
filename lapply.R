install.packages("rpart")
install.packages("caret")

library(rpart)
library(caret)
data <- read.csv(file.choose())


str(data)
data[] <- lapply(data, as.factor)


summary(data)


set.seed(123)  
train_index <- createDataPartition(data$class, p = 0.8, list = FALSE)
train_data <- data[train_index, ]
test_data <- data[-train_index, ]
tree_model <- rpart(class ~ ., data = train_data, method = "class")




plot(tree_model)
text(tree_model)
predictions <- predict(tree_model, test_data, type = "class")
confusion_matrix <- confusionMatrix(predictions, test_data$class)


print(confusion_matrix)

