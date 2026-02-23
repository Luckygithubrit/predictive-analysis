data("iris")
str(iris)
View(iris)
table(iris$Species)

summary(iris)

normalize <- function(x) {
  num <- x - min(x)
  denom <- max(x) - min(x)
  return(num / denom)
}


iris_norm <- as.data.frame(lapply(iris[, 1:4], normalize))


set.seed(5)

ind <- sample(2, nrow(iris), replace = TRUE, prob = c(0.70, 0.30))


table(ind)


iris.training <- iris[ind == 1, 1:4]
iris.test <- iris[ind == 2, 1:4]
iris.trainlabels <- iris[ind == 1, 5]
iris.testlabels <- iris[ind == 2, 5]

library(class)


iris_pred <- knn(train = iris.training, test = iris.test, cl = iris.trainlabels, k = 3)


accuracy <- mean(iris_pred == iris.testlabels)


accuracy
