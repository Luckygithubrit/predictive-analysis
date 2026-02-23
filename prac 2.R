# Install necessary packages
install.packages("rpart")      # For Decision Trees
install.packages("nnet")       # For Neural Networks
install.packages("caret")      # For easy handling of models
install.packages("ggplot2")    # For Visualization

# Load necessary libraries 
library(rpart)
library(nnet)
library(caret)
library(ggplot2)

# Load your dataset
data <- read.csv(file.choose())
colnames(data) <- c("Position", "Level", "Salary")
# Fit a decision tree model
tree_model <- rpart(Salary ~ Level, data = data)

# Visualize the decision tree
plot(tree_model)
text(tree_model, use.n = TRUE)
# Fit a linear regression model
linear_model <- lm(Salary ~ Level, data = data)

# Summary of the linear regression
summary(linear_model)

# Visualizing the linear regression
ggplot(data, aes(x = Level, y = Salary)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE, color = "blue") +
  labs(title = "Linear Regression Model", x = "Level", y = "Salary")
# Create a binary outcome variable
data$Above_Average <- ifelse(data$Salary > mean(data$Salary), 1, 0)

# Fit a logistic regression model
logistic_model <- glm(Above_Average ~ Level, data = data, family = binomial)

# Summary of the logistic regression
summary(logistic_model)
# Fit a neural network model
set.seed(123)  # For reproducibility
nn_model <- neuralnet(Salary ~ Level, data = data, hidden = c(5, 5), linear.output = TRUE)

# Plotting the neural network
plot(nn_model)