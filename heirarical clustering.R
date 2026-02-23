# Sample data
data <- data.frame(
  x = rnorm(10),  # 10 random numbers from a normal distribution
  y = rnorm(10)
)

# View the data
print(data)
# Compute the distance matrix
distance_matrix <- dist(data)
# Perform hierarchical clustering using the complete linkage method
hc <- hclust(distance_matrix, method = "complete")
# Plot the dendrogram
plot(hc, main = "Dendrogram of Hierarchical Clustering", xlab = "", sub = "")
# Cut the dendrogram into 3 clusters
clusters <- cutree(hc, k = 3)

# View cluster assignments
print(clusters)
# Load necessary libraries (optional)
# library(ggplot2)

# Step 1: Prepare your data
set.seed(123)  # for reproducibility
data <- data.frame(
  x = rnorm(10),
  y = rnorm(10)
)

# Step 2: Compute the distance matrix
distance_matrix <- dist(data)

# Step 3: Perform hierarchical clustering
hc <- hclust(distance_matrix, method = "complete")

# Step 4: Plot the dendrogram
plot(hc, main = "Dendrogram of Hierarchical Clustering", xlab = "", sub = "")

# Step 5: Cut the dendrogram into clusters
clusters <- cutree(hc, k = 3)

# Print cluster assignments
print(clusters)
