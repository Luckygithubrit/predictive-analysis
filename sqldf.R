#Given a dataset mtcars buit-in in R, implement the following commands using sqldf:
  #(a)	Display the hp and wt values for cars having more than 6 cylinders.

#(b)	Select all cars where the mpg is greater than the average mpg of the dataset.

#(c)	Write an sqldf query to group the cars by the number of gears (gear) and find the maximum horsepower (hp) for each group.

#(d)	Display the mpg, wt, and gear for cars where the weight (wt) is less than 3 and horsepower (hp) is more than 100
data(mtcars)
str(mtcars)
install.packages("sqldf")
library(sqldf)
df<-sqldf("select hp,wt from mtcars where cyl>6")
View(df)
df<-sqldf("select * from mtcars where mpg>am")
View(df)
str(df)
df<-sqldf("select * from mtcars where wt<3 and hp>100")
View(df)
df<-sqldf("select gear,max(hp) as lucky from mtcars group by gear")
View(df)



b<-read.csv(file.choose())
str(b)
df<-sqldf("select ")


# Load the required library
library(caret)

# Load the dataset (loan data)
loan_data <- read.csv(file.choose())  # Make sure to provide the correct path
str(loan_data )
# Split the data into training and testing sets
set.seed(123)

train_data <- loan_data[trainIndex,1:6]
test_data <- loan_data[trainIndex,7:10]

# Implement the KNN algorithm
model_knn <- train(not.fully.paid ~ ., data = train_data, method = "knn")

# Make predictions on the test data
predictions <- predict(model_knn, newdata = test_data)

# Display the confusion matrix
conf_matrix <- confusionMatrix(predictions, test_data$not.fully.paid)
print(conf_matrix)

# Calculate the accuracy
accuracy <- conf_matrix$overall["Accuracy"]
print(paste("Accuracy:", accuracy))
