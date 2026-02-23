ab <- read.csv(file.choose())  # Load the dataset
str(ab)  # Check the structure of the dataset
View(ab)  # View the dataset in a spreadsheet-like viewer
ab <- ab[, -1]  # Remove the first column (if needed)

# Rename the columns
names(ab) <- c("lucky", "chikku", "ram", "bheem", "don", "wife", "gone", "to", "homw")
str(ab)  # Check the structure of the dataset
ab$ram <- as.numeric(as.character(ab$ram))  # Convert 'ram' column to numeric
str(ab)  # Check the structure of the dataset
ab$lucky <- factor(ab$lucky, levels = c("B", "M"), labels = c("benign", "malignant"))  # Convert 'lucky' to a factor

# Divide the dataset into training and test sets
trainingset <- ab[1:63, 1:9]
testset <- ab[64:100, 1:9]
trainingoutcomes <- ab[1:63, 10]
testoutcomes <- ab[64:100, 10]

# KNN classification
library(class)
predictions <- knn(train = trainingset, cl = trainingoutcomes, k = 10, test = testset)

# Evaluate the predictions
conf_matrix <- table(actual = testoutcomes, predicted = predictions)  # Create confusion matrix
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)  # Calculate accuracy
print(conf_matrix)  # Display confusion matrix
print(accuracy)  # Display accuracy

