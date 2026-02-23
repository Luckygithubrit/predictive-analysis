data(iris)
str(data)  
View(data)
data <- data[, -1] 

#names(data) <- c("lucky", "chikku", "ram", "bheem", "don", "wife", "gone", "to", "homw")
str(data)  
#ab$ram <- as.numeric(as.character(ab$ram))  
str(data)  


trainingset <- ab[1:63, 1:9]
testset <- ab[64:100, 1:9]
trainingoutcomes <- ab[1:63, 10]
testoutcomes <- ab[64:100, 10]

library(class)
predictions <- knn(train = trainingset, cl = trainingoutcomes, k = 10, test = testset)


conf_matrix <- table(actual = testoutcomes, predicted = predictions)  

print(conf_matrix)  
print(accuracy)  

