a<-read.csv(file.choose())
str(a)
summary(a)
#View(a)
#  delete allrows with missing data and the new dataset as a 
a<-na.omit(a)
View(a)
summary(a)
#repalce the missing values with the mean values of each variable
a$Sales[is.na(a$Sales)]<-mean(a$Sales, na.rm =TRUE)
a$Profit[is.na(a$Profit)]<-mean(a$Profit, na.rm =TRUE)
a$Unit.Price[is.na(a$Unit.Price)]<-mean(a$Unit.Price, na.rm =TRUE)
summary(a)
#repalce the missing values with with random value between min and max variable
a$Sales[is.na(a$Order.Priority)]<-sample(a$Order.Priority,size = sum(is.na(a$Order.Priority)),replace=TRUE)
a$Sales[is.na(a$Ship.Mode)]<-sample(a$Ship.Mode,size = sum(is.na(a$Ship.Mode)),replace=TRUE)
a$Sales[is.na(a$Customer.Name)]<-sample(a$Customer.Name,size = sum(is.na(a$Customer.Name)),replace=TRUE)
summary(a)
#data exploration






getwd()
wbcd<- read.csv("Prostate_cancer.csv",stringsAsFactors = FALSE)
str(wbcd)
wbcd<- wbcd[-1]  #remove first element id
head(wbcd)
table(wbcd$diagnosis)  #frequency of a diagnosis 

wbcd$diagnosis <-factor(wbcd$diagnosis, levels=c("B","M"),labels=c("Benign","Maligant"))
#round(prop.table(table(wbcd$diagnosis))* 100,digits=1)

normalize<-function(x){
  return ((x-min(x))/(max(x)-min(x)))
}

wbcd_n<- as.data.frame(lapply(wbcd[2:9],normalize))
View(wbcd_n)
summary(wbcd_n)
summary(wbcd_n$radius)
#train data set is larger in size 
wbcd_train<- wbcd_n[1:65, ]
wbcd_test<-wbcd_n[66:100, ]

wbcd_train_labels<- wbcd[1:65,1]
wbcd_test_labels<-wbcd[66:100,1]
install.packages("class")
library(class)
wbcd_test_pred<- knn(train=wbcd_train,test=wbcd_test,c1=wbcd_train_labels,k=10)


install.packages("gmodels")
library(models)
CrossTable(x=wbcd_test_labels, y=wbcd_test_pred,prop.chisq=FALSE)

head(a_test_pred)


install.packages("caret")
library(caret)
wtl=as.factor(a_test_labels)
confusionMatrix




install.packages('sqldf')
library(sqldf)

df <- sqldf("Select * from iris")
df <- sqldf("Select [Sepal.Width] as SepalWidth, Species from iris")
df <- sqldf("Select [Sepal.Width] as SepalWidth, Species from iris limit 2")
df <- sqldf("Select [Sepal.Width] as SepalWidth, Species from iris order by SepalWidth")

df <- sqldf("Select [Sepal.Width] as SepalWidth, Species from iris order by SepalWidth asc")
df <- sqldf("Select [Sepal.Width] as SepalWidth, Species from iris order by SepalWidth desc")
df <- sqldf("Select max([Sepal.Width]) Maxas SepalWidth, Species from iris")
df <- sqldf("Select max([Sepal.Width]) as MinSepalWidth, Species from iris")
df <- sqldf("Select count(*) as count, Species from iris group by Species")
df <- sqldf("Select sum([Sepal.Width]) as SumSepalWidth, Species from iris group by Species")
df <- sqldf("Select avg([Sepal.Width]) as MeanSepalWidth, Species from iris group by Species")
d <- data.frame(a= c('a','b','c')
                , b= c(1 , 3, 1))
View(iris)
d
d <- sqldf(c("insert into d values('x',999)","select * from d"))
d <- data.frame(a= c('a','b','c')
                , b= c(1 , 3, 1))
d
d <- sqldf(c("update d set a = 'yyy',b=111 where a='b'", "select * from d"))
d
d <- sqldf(c("delete from d where a = 'yyy'", "select * from d"))
d