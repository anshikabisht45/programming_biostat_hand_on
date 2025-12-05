
# ============================================================================
# 2B) STACKED BAR PLOT - Visualizing Gene Expression Across Conditions
# ============================================================================
# This script creates a stacked bar plot to show how multiple genes express
# under different experimental conditions. Each bar is divided into segments
# representing different genes stacked on top of each other.

# Import the matplotlib.pyplot library for creating plots and visualizations
# 'plt' is a common alias (shorthand name) used for matplotlib.pyplot
import matplotlib.pyplot as plt
import numpy as np

conditions = ['Condition1', 'Condition2', 'Condition3']

# Expression levels for Gene A under each condition
# Index 0 = Condition1, Index 1 = Condition2, Index 2 = Condition3
gene_a_exp = [50, 60, 55]  # Gene A values: 50, 60, 55

# Expression levels for Gene B under each condition
gene_b_exp = [40, 55, 45]  # Gene B values: 40, 55, 45

# Expression levels for Gene C under each condition
gene_c_exp = [30, 45, 35]  # Gene C values: 30, 45, 35

# Expression levels for Gene D under each condition
gene_d_exp = [45, 36, 78]  # Gene D values: 45, 36, 78


# ============================================================================
# CREATE X-AXIS POSITIONS
# ============================================================================

# Create numerical positions for the x-axis bars
# np.arange(len(conditions)) creates array [0, 1, 2] for 3 conditions
# len(conditions) returns 3 (number of items in conditions list)
# This gives us evenly spaced positions: 0, 1, 2
x = np.arange(len(conditions))
#https://chatgpt.com/s/t_691d8d5884448191b2eac0948fac548b

# ============================================================================
# PLOTTING - Create stacked bars layer by layer
# ============================================================================
# Each plt.bar() call adds one layer to the stack
# The 'bottom' parameter tells where each bar segment starts vertically

# FIRST LAYER (Bottom) - Gene A
# plt.bar() creates a bar chart
# x: positions on x-axis [0, 1, 2]
# gene_a_exp: heights of bars [50, 60, 55]
# label: name for legend
# color: visual color of bars
plt.bar(x, gene_a_exp, label='Gene A', color='skyblue')

# SECOND LAYER - Gene B stacked on top of Gene A
# bottom parameter: starts Gene B bars where Gene A bars end
# np.array(gene_a_exp) converts list to numpy array for mathematical operations
# So Gene B starts at heights [50, 60, 55] and adds [40, 55, 45] on top
plt.bar(x, gene_b_exp, bottom=np.array(gene_a_exp), label='Gene B', color='yellow')

# THIRD LAYER - Gene C stacked on top of Gene A + Gene B
# bottom parameter: gene_a_exp + gene_b_exp = [50+40, 60+55, 55+45] = [90, 115, 100]
# Gene C starts at these heights and adds [30, 45, 35] on top
plt.bar(x, gene_c_exp, bottom=np.array(gene_a_exp) + np.array(gene_b_exp), label='Gene C',color='red')

# FOURTH LAYER (Top) - Gene D stacked on top of all previous genes
# bottom parameter: sum of all three previous genes
# gene_a_exp + gene_b_exp + gene_c_exp = [120, 160, 135]
# Gene D starts at these heights and adds [45, 36, 78] on top
# Final total heights: [165, 196, 213]
plt.bar(x, gene_d_exp, bottom=np.array(gene_a_exp) + np.array(gene_b_exp) + np.array(gene_c_exp), label='Gene D', color='green')

# ============================================================================
# CUSTOMIZING THE PLOT - Add labels, title, and styling
# ============================================================================

# Set x-axis tick positions and labels
# plt.xticks(positions, labels) replaces numbers [0,1,2] with condition names
# x: positions [0, 1, 2]
# conditions: labels ['Condition1', 'Condition2', 'Condition3']
plt.xticks(x, conditions)

# Add label to y-axis (vertical axis)
# This describes what the height of bars represents
plt.ylabel('Expression Level')

# Add title to the plot
# This appears at the top of the graph
plt.title('Stacked Barplot of Gene Expression')

# Add legend to the plot
# Shows which color represents which gene
# Uses the 'label' parameters from plt.bar() calls
plt.legend()

# ============================================================================
# DISPLAY THE PLOT
# ============================================================================

# Automatically adjust subplot parameters to fit everything nicely
# Prevents labels from being cut off at edges
plt.tight_layout()

# Display the final plot in a window
# This opens a GUI window showing your visualization
plt.show()