#https://chatgpt.com/s/t_691d992fda948191bd0500df54baa04f
#R 2b
#2B) All plots in R:
library(ggplot2)

# Example dataset
data <- data.frame(
  Sample = c("S1", "S1", "S2", "S2"),
  Taxa = c("PhylumA", "PhylumB", "PhylumA", "PhylumB") ,
  Abundance = c(0.25, 0.75, 0.40, 0.60)
  
)

# Bar plot
p1 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
  geom_bar (stat = "identity", position = "stack") + # Stacked bar
  labs(title = "Relative Abundance of Taxa",
       X = "Sample",
       y = "Abundance") +
  theme_minimal()
ggsave("plot1_stacked_bar.png", p1, width = 8, height = 6)
print(p1)

#GROUPED BAR CHART
library(ggplot2)

# Example dataset
data <- data.frame(
  Sample = c("S1", "S1", "S2", "S2"),
  Taxa = c("PhylumA", "PhylumB", "PhylumA", "PhylumB") ,
  Abundance = c(0.25, 0.75, 0.40, 0.60)
)
  
#position = "dodge" to create a grouped bar plot.
# Grouped bar plot
  p2 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "dodge") + # Grouped bars
    labs(title = "Grouped Bar Plot: Relative Abundance of Taxa",
         x = "Sample",
         y = "Abundance") +
    theme_minimal()
  ggsave("plot2_grouped_bar.png", p2, width = 8, height = 6)
  print(p2)
  
#coord_flip() to make the bars horizontal.
#Horizontal bar plot
  p3 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "stack") + # Stacked bars
    coord_flip() + # Flip the coordinates
    labs(title = "Horizontal Bar Plot: Relative Abundance of Taxa",
         x = "Sample",
         y = "Abundance") +
    theme_minimal()
  ggsave("plot3_horizontal_bar.png", p3, width = 8, height = 6)
  print(p3)
  
#scale_fill_manual() to set custom colors for the bars.
# Customized colors for bar plot
  p4 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "stack") + # Stacked bars
    scale_fill_manual(values = c("PhylumA" = "#EEA2AD", "PhylumB" = "#8EE5EE")) +
    labs(title = "Bar Plot with Custom Colors",
         x = "Sample",
         y = "Abundance",
         fill = "Taxa") +
    theme_minimal()
  ggsave("plot4_custom_colors.png", p4, width = 8, height = 6)
  print(p4)
  
# Grouped horizontal bar plot with custom colors
  p5 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "dodge") + # Grouped bars
    coord_flip() + # Horizontal bars
    scale_fill_manual(values =c("PhylumA"="#1f77b4", "PhylumB"="#996131")) +
    labs (title = "Grouped Horizontal Bar Plot with Custom Colors",
          x = "Sample",
          y = "Abundance",
          fill = "Taxa") +
    theme_minimal()
  ggsave("plot5_grouped_horizontal.png", p5, width = 8, height = 6)
  print(p5)
  
#Add Data Labels on Bars
#Use geom_text() to add labels.
  p6 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "stack") +
    geom_text(aes(label = round(Abundance, 2)), position = position_stack(vjust = 0.5)) +
    labs (title = "Bar Plot with Data Labels") +
    theme_minimal()
  ggsave("plot6_data_labels.png", p6, width = 8, height = 6)
  print(p6)
  
#Adjust Bar Width
#Use the width parameter in geom_bar()
  
  p7 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "stack", width = 0.5) +
    labs (title = "Adjusted Bar Width") +
    theme_minimal()
  ggsave("plot7_adjusted_width.png", p7, width = 8, height = 6)
  print(p7)
  
#Dynamic Colors for Many Categories
#Use RColorBrewer for palettes.
  library (RColorBrewer)
  p8 <- ggplot(data, aes(x = Sample, y = Abundance, fill = Taxa)) +
    geom_bar (stat = "identity", position = "stack") +
    scale_fill_brewer (palette = "Set2") +
    labs (title = "Dynamic Colors")
  ggsave("plot8_dynamic_colors.png", p8, width = 8, height = 6)
  print(p8)