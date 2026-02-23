#decision tree
install.packages("rpart")
data("iris")
str(iris)
indexes=sample(150,100)
indexes
iris_train=iris[indexes,]
iris_train
iris_train=iris[-indexes,]
iris_train
target=Species~Sepal.Length+Sepal.Width+Petal.Length+Petal.Width
target
tree=rpart(target,data=iris_train,method="class")
install.packages("rpart.plot")
library("rpart.plot")
rpart.plot(tree)
predictions=predict(tree,iris_test)
predictions



data<-read.csv(file.choose())
str(data)
set.seed(1234)
pd<-sample(2,nrow(data),replace=TRUE,prob=c(0.8,0.2))
train<-data[pd==1,]
test<-data[pd==2,]
install.packages("party")
library(party)
tree<-ctree(NSPF~LB+AC+FM,data=train,controls=ctree_control(mincriterion=0.90,minsplit=200))
tree
plot(tree)
predict(tree,test,type="prob")
predict(tree,test)
library(rpart)
tree1<-rpart(NSPF~LB+AC+FM,train)
library(rpart.plot)
rpart.plot(tree1)
table<-table(predict(tree),training$NSPF)
table
1-sum(diag(table)/sum(table))#misclassification
#misclassificaion error for tesiong data
predtest<-predict(tree,test)
table<-table(predtest,test$NSPF)
table
1-sum(diag(table)/sum(table))
