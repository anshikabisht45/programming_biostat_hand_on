#Line Plots in R:
library (ggplot2)

# Q1) Example Data
data <- data.frame(
  x = 1:10,
  y1 = c(2, 4, 6, 8, 10, 12, 14, 16, 18, 20),
  y2 = c(3, 5, 7, 9, 11, 13, 15, 17, 19, 21)
)

# Line Plot
ggplot(data, aes(x = x)) +
  geom_line (aes(y = y1, color = "Line 1"), linewidth = 1.2) +
  geom_line (aes(y = y2, color = "Line 2"), linewidth = 1.2) +
  labs (title = "Line Plot using ggplot2",
  x= "X-Axis Label", y = "Y-Axis Label") +
  scale_color_manual(values = c("Line 1" = "blue", "Line 2" = "red")) +
  theme_minimal()
  #Removes or minimizes visual clutter:

#No background color - white/transparent background
#Minimal gridlines - light gray grid for reference
#No border - removes the box around the plot
#Clean axes - simple axis lines and labels
#Simple legend - unobtrusive legend styling

# Q2) With iris dataset, plot a line of the mean of sepal lengths by species
  
iris
# Calculate Mean Sepal.Length for Each Species
mean_sepal <- aggregate(Sepal.Length ~ Species, data = iris, mean)
#https://chatgpt.com/s/t_691d82f7f3a88191bfb4921aa58c9baa

# Line Plot of Mean Sepal.Length by Species
ggplot(mean_sepal, aes(x = Species, y = Sepal.Length, group=1)) +
  geom_line(color = "green", linewidth = 2.5) +
  geom_point(color = "darkgreen", size = 3.5) +
  labs(title = "Mean Sepal Length by Species",
       x = "Species", y = "Mean Sepal Length") +
  theme_minimal()
#https://chatgpt.com/s/t_691d866bdfd881919f044e2baf0448f2

#Q3) With mtcars dataset, plot a line plot for mean mpg for each cylinder group of mtcars data
mtcars

# Calculate mean mpg for each cylinder group
mean_mpg <- aggregate(mpg ~ cyl, data = mtcars, mean)

# Create line plot
ggplot(mean_mpg, aes(x = factor(cyl), y = mpg, group = 1)) +
  geom_line(color = "yellow", linewidth = 1.5) +
  geom_point(color = "purple", size = 3) +
  labs(title = "Mean MPG by Cylinder Group",
       x = "Number of Cylinders", y = "Mean MPG") +
  theme_minimal()
  #https://chatgpt.com/s/t_691d88d774d081918913745b7ddb2027
  