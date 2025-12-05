#2B) It was the last session. 
#ML in R

#Load dataset 
data(iris)
dataset = iris
dataset

### 1. Train-Test SPLIT

set.seed(123)
index = sample(1:nrow(dataset), 0.7 * nrow(dataset))
train = dataset[index, ]
test = dataset[-index, ]

### 2. Linear Regression (Predicting Sepal.Length)

lin_model = lm(Sepal.Length ~ Petal.Length + Petal.Width + Sepal.Width,
               data = train)
cat("---Linear Regression Model---")
print(summary(lin_model))

lin_pred = predict(lin_model, test)
head (lin_pred)

#plot: Actual vs Predicted
plot(test$Sepal.Length, lin_pred,
     xlab = "Actual Sepal Length",
     ylab = "Predicted Sepal Length",
     main = "Linear Regresssion: Actual vs Predicted")
abline(0,1, col = "blue", lwd = 2)


### 3. Logistic Regression (virginica = 1, others = 0)

dataset$Virginica = ifelse(dataset$Species == "virginica", 1, 0)

log_model = glm(Virginica ~ Sepal.Length + Sepal.Width +
                  Petal.Length + Petal.Width,
                data = dataset, family = binomial)

cat("\n---Logistic Regression Summary---")
print(summary(log_model))

log_pred_prob = predict(log_model, dataset, type = "response")
log_pred = ifelse(log_pred_prob > 0.5, 1, 0)

#---plot: Logistic Regression Probabilities---

plot(log_pred_prob,
     main = "Logistic Regression: Predicted Probabilities",
     ylab = "Probability (Virginica)",
     xlab = "Sample Index",
     pch = 19, col = "darkgreen")


### 4. Decision Tree

library(rpart)

tree_model = rpart(Species ~ ., data = train)

cat("---Decision Tree Model---\n")
print(tree_model)

#---PLOT: Decision Tree---
plot(tree_model, margin = 0.1)
text(tree_model, cex= 0.8)

### 5. Random FOrest

# install.packages("randomForest")  # Only run once, then comment out
library(randomForest)

rf_model = randomForest(Species ~., data = train, ntree = 100)

cat("---Random Forest Model---\n")
print(rf_model)
print(importance(rf_model))

rf_pred = predict(rf_model, test)

#---PLOT: Random FOrest Variable Importance---
varImp = importance(rf_model)
barplot(varImp[,1],
        main = "Random FOrest Variable Importance",
        ylab = "importance Score",
        las = 2, col = 'skyblue')

### 6. Confusion Matrix + Accuracy

library(randomForest)
rf <- randomForest(Species ~ ., data = train)

pred <- predict(rf, test)

cat("---Confusion Matrix---\n")
cm = table(Predicted = pred, Actual = test$Species)
print(cm)

accuracy = sum(diag(cm)) / sum(cm)
cat("\nAccuracy:", accuracy, "\n")

#---Plot: Confusion Matrix Heatmap---
cm <- table(Predicted = pred, Actual = test$Species)
cm_mat <- as.matrix(cm)
heatmap(cm_mat,
        Rowv = NA,
        Colv = NA,
        main = "Confusion Matrix Heatmap",
        col = heat.colors(7))


### 7. K-Means CLustering

km_data = dataset[,1:4]
k_model = kmeans(km_data, centers = 3)

cat("\n---K_Means Clustering---\n")
print(k_model$cluster[1:10]) #show first 10 cluster labels

#PLOT: K-Means Clustering

plot(km_data[,1], km_data[,2],
     col = k_model$cluster,
     pch = 19,
     xlab = "Sepal Lenght",
     ylab = "Sepal Width",
     main = "K-Means Clustering (k = 3)")
points(k_model$centers[,1], k_model$centers[,2],
       pch = 8, cex = 2, lwd = 2)


### 8. Principal Component Analysis (PCA)

pca_model <- prcomp(dataset[, 1:4], scale. = TRUE)

cat("\n---PCA Summary---\n")
print(summary(pca_model))

# PLOT: PCA Scatter Plot
plot(pca_model$x[, 1], pca_model$x[, 2],
     col = as.numeric(dataset$Species),
     pch = 19,
     xlab = "PC1",
     ylab = "PC2",
     main = "PCA Plot (Iris)")
legend("topright", legend = levels(dataset$Species),
       col = 1:length(levels(dataset$Species)), pch = 19)


### End of Code