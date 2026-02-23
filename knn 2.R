a<-read.csv(file.choose())
a$lucky<-NULL
str(a)
#identify the rows of the missing data
a <- a[complete.cases(a), ]
srt(a)
#transform classes of 2 and 4  intp benign and malignant 
a$class<-factor(ifelse(a$class == 2,"benign","malignant"))
#build the model
#data splicing
traing set <- a[1:477,1:9]
test set<-a[478:682,1:9]
#split the diagnosis into training and test outcome sets
traingoutcomes <- a[1:477,10]
testoutcomes<-a[478:682,10]
library(class)
predictions<-knn()




