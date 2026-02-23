getwd()
data(iris)
View(data)
data=data[3:5]
str(data)

data$Purchased=factor(data$Purchased,levels=c(0,1))

library(caTools)

set.seed(123)
split=sample.split(data$Purschased,SplitRatio = 0.75)
training_set=subset(data,split==TRUE)
test_set=subset(data,split==FALSE)
training_set[-3]=scale(training_set[-3])
test_set[-3]=scale(test_set[-3])
installed.packages('randomForest')
library(randomForest)
set.seed(123)


classifier=randomforest(x=training_set[-3],
                        y=training_set$Purchased[-3],
                        ntree=500)
y_pred=predict(classifier,newdata=test_set[-3])

plot(classifier)
print(classifier)

