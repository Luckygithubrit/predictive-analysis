ab<-read.csv(file.choose())

str(ab)
View(ab)
ab<-ab[-1]
head(ab)
summary(ab)
table(ab$lucky)
names(ab)<-c("lucky","chikku","ram","bheem","don","wife","gone","to","homw","come")
str(ab)
ab$ram<-as.character(ab$ram)
str(ab)
ab$ram<-as.numeric(ab$ram)
str(ab)
table(ab$lucky)
ab$lucky<-factor(ab$lucky,levels=c("B","M"),labels=c("belignin","melignant"))
str(ab)

trainingset<-ab[1:65,1:9]
testset<-ab[66:100,1:9]
trainingoutcomes<-ab[1:65,10]
testoutcomes<-ab[66:100,10]
#knn
library(class)
predictions <- knn(train = trainingset,test = testset , cl = trainingoutcomes, k = 10)

predictions

table(testoutcomes,predictions) 
#finding accuaracy
actual predict<-data.frame(cbind(actuals=testoutcomes),predicted=predictions)
correlation<-cor(actual predict)
head(actual predict)