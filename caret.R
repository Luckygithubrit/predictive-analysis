
install.packages("rpart")
install.packages("caTools")
install.packages("caret")

# Load the required libraries
library(rpart)
library(caTools)
library(caret)


data <- read.csv(file.choose())

# Step 2: Data Preprocessing
# Ensure the output variable 'diagnosis_result' is a factor (categorical variable)
data$diagnosis_result <- as.factor(data$diagnosis_result)

# Step 3: Split the dataset into training (80%) and testing (20%)
set.seed(42)  # For reproducibility
split <- sample.split(data$diagnosis_result, SplitRatio = 0.8)
train_data <- subset(data, split == TRUE)
test_data <- subset(data, split == FALSE)

# Step 4: Train the decision tree classifier
model <- rpart(diagnosis_result ~ ., data = train_data, method = "class")

# Step 5: Make predictions on the test set
predictions <- predict(model, test_data, type = "class")

# Step 6: Evaluate the model - Confusion Matrix and Accuracy
conf_matrix <- confusionMatrix(predictions, test_data$diagnosis_result)

print(conf_matrix)
print(paste("Accuracy:", round(conf_matrix$overall['Accuracy'], 4)))


