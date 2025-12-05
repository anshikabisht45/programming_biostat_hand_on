#2B) Scatter Plots and Volcano Plots in R:
# Data
height <- c(150, 155, 160, 165, 170, 175)
weight <- c(50, 54, 59, 63, 68, 72)

#Change the color and symbol type in the scatter plot.
#Scatter plot
plot(height, weight,
     main = "Height vs Weight",
     xlab = "Height (cm)",
     ylab = "Weight (kg)",
     pch = 4,          # cross symbol(x)
     col = "purple") 

#Same data using ggplot library
library(ggplot2)

df <- data.frame(height, weight)

p1 <- ggplot(df, aes(x = height, y = weight)) +
  geom_point(color = "pink", size = 2.5) +
  labs(title = "Height vs Weight",
       x = "Height (cm)",
       y = "Weight (kg)") +
  theme_minimal()
ggsave("scatter1_height_weight.png", p1, width = 8, height = 6)
print(p1)

#Ques: Interpret this output
gene <- paste("Gene", 1:10)
control <- c(5.2, 4.8, 6.0, 3.1, 7.4, 6.8, 5.9, 4.1, 6.2, 7.0)
treated <- c(6.0, 5.5, 6.5, 4.0, 8.1, 7.2, 6.8, 4.3, 6.9, 8.0)

plot(control, treated, 
     main = "Gene Expression: Treated vs Control",
     xlab = "Control Expression (log2 CPM)", 
     ylab = "Treated Expression (log2 CPM)",
     col = "darkgreen", pch = 19)
abline(0, 1, col = "red", lty = 2)  # reference line
text(control, treated, labels = gene, pos = 3, cex = 0.7)

#Compare species abundances between Soil Sample 1 and Soil Sample 2
species <- paste("Sp", 1:10)
sample1 <- c(12, 25, 9, 34, 18, 45, 21, 30, 11, 40)
sample2 <- c(15, 28, 8, 38, 17, 47, 25, 35, 12, 42)

plot(sample1, sample2,
     main = "Species abundance comparision",
     xlab = "Sample1",
     ylab = "Sample2",
     col = "orange", pch = 18)
abline(0,1, col = "darkgreen", lty = 1)
text(sample1, sample2, labels = species, pos = 3, cex = 0.8)



# A volcano plot displays the relationship between:
# - Statistical significance (p-value) on Y-axis
# - Magnitude of change (fold change) on X-axis
# Used to identify which genes are significantly up/downregulated


# ============================================================================
# STEP 1: GENERATE SIMULATED GENE EXPRESSION DATA
# ============================================================================

# Set random seed for reproducibility
# set.seed(123) ensures we get the same "random" numbers every time we run
# This makes results consistent across different runs
set.seed(123)

# Create gene names: "Gene 1", "Gene 2", ... "Gene 100"
# paste() combines text strings
# "Gene" is combined with numbers 1 through 100
# Result: gene = c("Gene 1", "Gene 2", ... "Gene 100")
gene <- paste("Gene", 1:100)

# Generate random log2 fold changes (simulating gene expression changes)
# rnorm() generates random numbers from a normal (bell curve) distribution
# 100: generate 100 random numbers (one for each gene)
# mean = 0: center the distribution at 0 (no change on average)
# sd = 2: standard deviation of 2 (controls spread of values)

# log2FC values: negative = downregulated, positive = upregulated, 0 = no change
# Example values might be: -3.2, 1.5, 0.8, -1.2, 2.1, etc.

log2FC <- rnorm(100, mean = 0, sd = 2)       # Random log2 fold changes

# Generate random p-values (simulating statistical significance)

# runif() generates random numbers from a uniform distribution
# Shape: Every value equally likely (flat distribution)
# 100: generate 100 random numbers
# min = 0: minimum possible value
# max = 0.05: maximum possible value
# All p-values will be between 0 and 0.05 (all technically "significant")
# Example values: 0.001, 0.023, 0.048, 0.012, etc.
pval <- runif(100, min = 0, max = 0.05)      # Random p-values

# Combine all data into a data frame (like a spreadsheet)
# data.frame() creates a table with columns
# Each gene has: name, fold change value, and p-value
# Resulting table has 3 columns and 100 rows
data <- data.frame(gene, log2FC, pval)

# ============================================================================
# STEP 2: CLASSIFY GENES BY SIGNIFICANCE
# ============================================================================
# We need to categorize genes into 3 groups:
# 1. Upregulated (high expression increase + statistically significant)
# 2. Downregulated (high expression decrease + statistically significant)
# 3. Not significant (small changes or not statistically significant)

# Create a new column called 'significance' in the data frame
# Initially, mark ALL genes as "Not significant"
# data$significance creates/accesses the 'significance' column
# This sets default value for all 100 genes
data$significance <- "Not significant"

# Identify UPREGULATED genes (significantly increased expression)
# Conditions that must BOTH be true (& means AND):
# 1. log2FC > 1: fold change greater than 1 (at least 2-fold increase)
# 2. pval < 0.05: p-value less than 0.05 (statistically significant)
# Only genes meeting both criteria get labeled "Upregulated"
# The square brackets [] filter specific rows where conditions are TRUE
data$significance[data$log2FC > 1 & data$pval < 0.05] <- "Upregulated"

# Identify DOWNREGULATED genes (significantly decreased expression)
# Conditions that must BOTH be true:
# 1. log2FC < -1: fold change less than -1 (at least 2-fold decrease)
# 2. pval < 0.05: p-value less than 0.05 (statistically significant)
# Only genes meeting both criteria get labeled "Downregulated"
data$significance[data$log2FC < -1 & data$pval < 0.05] <- "Downregulated"

# Final result: data frame has 3 categories in 'significance' column:
# - "Upregulated" (red in plot)
# - "Downregulated" (blue in plot)
# - "Not significant" (grey in plot)

# ============================================================================
# STEP 3: CREATE THE BASIC VOLCANO PLOT
# ============================================================================

# Start building the plot with ggplot()
# data: the data frame containing our gene information
# aes(): aesthetic mappings - defines what data goes where
volcano1 <- ggplot(data, aes(x = log2FC, y = -log10(pval), color = significance)) +
  
  # X-AXIS (horizontal): log2FC (log2 fold change)
  # - Negative values (left side): downregulated genes
  # - Zero (center): no change in expression
  # - Positive values (right side): upregulated genes
  # Example: log2FC = 2 means gene expression doubled (2^2 = 4-fold change)
  
  # Y-AXIS (vertical): -log10(pval) (negative log10 of p-value)
  # - We use -log10 transformation for better visualization
  # - Small p-values (very significant) become LARGE y-values (top of plot)
  # - Large p-values (not significant) become SMALL y-values (bottom of plot)
  # Example: p=0.001 becomes -log10(0.001)=3, p=0.00001 becomes 5
  # Higher points = more statistically significant
  
  # COLOR: significance category
  # - Points colored by their classification (up/down/not significant)
  
  # LAYER 1: Add points for each gene
  # geom_point() creates scatter plot points
  # size = 3: size of each point (larger number = bigger dots)
  # alpha = 0.7: transparency (0=invisible, 1=solid)
  # 0.7 allows overlapping points to be visible
  geom_point(size = 3, alpha = 0.7) +
  
  # LAYER 2: Manually set colors for each category
  # scale_color_manual() overrides default ggplot colors
  # values: named vector assigning colors to each significance level
  # "blue" = Downregulated genes (left side of plot)
  # "grey" = Not significant genes (scattered throughout)
  # "red" = Upregulated genes (right side of plot)
  # These colors make biological sense: blue=down, red=up
  scale_color_manual(values = c("blue", "grey", "red")) +
  
  # LAYER 3: Add vertical reference lines for fold change thresholds
  # geom_vline() adds vertical line(s)
  # xintercept = c(-1, 1): draw lines at x = -1 and x = 1
  # These represent 2-fold change thresholds (2^1 = 2-fold)
  # Left line (x=-1): 2-fold decrease threshold
  # Right line (x=1): 2-fold increase threshold
  # linetype = "dashed": makes lines dashed (not solid)
  # color = "black": line color
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "black") +
  
  # LAYER 4: Add horizontal reference line for p-value threshold
  # geom_hline() adds horizontal line
  # yintercept = -log10(0.05): draw line at significance cutoff
  # -log10(0.05) ≈ 1.3 on the y-axis
  # Points above this line have p < 0.05 (significant)
  # Points below this line have p > 0.05 (not significant)
  # linetype = "dashed": dashed line style
  # color = "black": line color
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "black") +
  
  # LAYER 5: Add plot labels and title
  # labs() sets labels for various plot elements
  # title: main heading at top of plot
  # x: label for x-axis (horizontal)
  # y: label for y-axis (vertical)
  labs(title = "Volcano Plot of Differentially Expressed Genes",
       x = "log2(Fold Change)",
       y = "-log10(p-value)") +
  
  # LAYER 6: Apply minimal theme for clean appearance
  # theme_minimal() removes gray background and gridlines
  # base_size = 14: sets default text size to 14 points
  # Makes all text (axis labels, title, legend) larger and easier to read
  theme_minimal(base_size = 14)

# Save the plot as a PNG image file
# ggsave() exports the plot to a file
# "volcano_plot_basic.png": filename in current directory
# volcano1: the plot object to save
# width = 10: width in inches
# height = 8: height in inches
# Creates high-quality image for publications/presentations
ggsave("volcano_plot_basic.png", volcano1, width = 10, height = 8)

# Display the plot (when running interactively)
# print() shows the plot in R graphics window
# In Rscript mode, this doesn't display but helps with rendering
print(volcano1)

# ============================================================================
# INTERPRETATION OF THE VOLCANO PLOT:
# ============================================================================
# TOP-RIGHT quadrant: Upregulated & significant (RED) - genes of interest!
# TOP-LEFT quadrant: Downregulated & significant (BLUE) - genes of interest!
# BOTTOM area: Not significant (GREY) - ignore these
# CENTER vertical: No change in expression
# Far LEFT/RIGHT: Large fold changes (may or may not be significant)

# ============================================================================
# STEP 4: CREATE ENHANCED VOLCANO PLOT WITH GENE LABELS
# ============================================================================

# Extract the top 5 most significant genes to label on the plot
# data[order(data$pval), ]: sort entire data frame by p-value (ascending)
# order(data$pval) returns indices that would sort p-values from smallest to largest
# [1:5, ] selects first 5 rows (genes with smallest p-values)
# Result: data frame with 5 genes that have lowest p-values (most significant)
top_genes <- data[order(data$pval), ][1:5, ]

# Create second volcano plot (same as first, but with gene labels added)
volcano2 <- ggplot(data, aes(x = log2FC, y = -log10(pval), color = significance)) +
  
  # LAYER 1: Plot all genes as points (same as before)
  geom_point(size = 3, alpha = 0.7) +
  
  # LAYER 2: ADD TEXT LABELS for top 5 genes
  # geom_text() adds text labels to the plot
  # data = top_genes: only label these 5 specific genes (not all 100)
  # aes(label = gene): use gene names as the text to display
  # vjust = -1: vertical adjustment - moves text ABOVE the points
  # vjust = -1 means "move up by 1 line height"
  # This prevents text from overlapping with the points
  # size = 3.5: size of text (slightly smaller than default for readability)
  geom_text(data = top_genes, aes(label = gene), vjust = -1, size = 3.5) +
  
  # LAYER 3-7: Same as volcano1 (colors, lines, labels, theme)
  scale_color_manual(values = c("blue", "grey", "red")) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "black") +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "black") +
  labs(title = "Volcano Plot with Top 5 Labeled Genes",
       x = "log2(Fold Change)",
       y = "-log10(p-value)") +
  theme_minimal(base_size = 14)

# Save the enhanced plot with labels
# Different filename so both plots are preserved
ggsave("volcano_plot_with_labels.png", volcano2, width = 10, height = 8)

# Display the enhanced plot
print(volcano2)

# ============================================================================
# BIOLOGICAL INTERPRETATION:
# ============================================================================
# UPREGULATED genes (RED, top-right): 
# - Significantly increased in treated/diseased condition
# - Potential biomarkers or therapeutic targets
# 
# DOWNREGULATED genes (BLUE, top-left):
# - Significantly decreased in treated/diseased condition
# - May indicate suppressed pathways
#
# NOT SIGNIFICANT genes (GREY):
# - Either small fold changes or high p-values (unreliable)
# - Usually ignored in downstream analysis
#
# LABELED genes (top 5):
# - Most statistically significant genes (lowest p-values)
# - Highest confidence for further validation/study