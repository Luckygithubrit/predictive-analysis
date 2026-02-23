
library(ggplot2)


data <- read.csv(file.choose())
str(data)


names(data) <- c("age", "gender", "bmi", "children", "smoker", "charges")

summary(data)

data <- na.omit(data)
data$gender <- as.factor(data$gender)  
data$smoker <- as.factor(data$smoker)  
model <- lm(charges ~ bmi, data = data)

summary(model)


library(ggplot2)
ggplot(data, aes(x = bmi, y = charges)) +
  geom_point() +                         
  geom_smooth(method = "lm", color = "blue") + 
  labs(title = "linera reg",
       x = "BMI",
       y = "Charges") +
  theme_minimal()
