#2b Grouped Barplot:
import matplotlib.pyplot as plt
import numpy as np

# Data
departments = ['ICU', 'Surgery', 'Pediatrics']
blaCTX_M = [60, 40, 30]
mecA = [50, 35, 20]
vanA = [40, 25, 15]
vfc = [30, 40, 50]

# X-axis positions
x = np.arange(len(departments))  # [0, 1, 2]
bar_width = 0.2  # Width of each bar

# ============================================================================
# PLOTTING GROUPED BARS - Each gene gets its own bar within each department
# ============================================================================
# Strategy: Position 4 bars side-by-side for each department
# We offset each bar left or right from the center position (x)
# 
# Visual layout for each department:
#   |bar1| |bar2| |bar3| |bar4|
#    -1.5x  -0.5x  +0.5x  +1.5x  (offsets from center)
#
# Math behind positioning:
# - Total space needed = 4 bars × 0.2 width = 0.8 units
# - Spread them evenly around center: -1.5, -0.5, +0.5, +1.5 (multiples of bar_width)

# FIRST BAR (Leftmost) - blaCTX-M gene
# Position: x - 1.5*bar_width
# For department ICU (x=0): 0 - 1.5*0.2 = 0 - 0.3 = -0.3
# For department Surgery (x=1): 1 - 1.5*0.2 = 1 - 0.3 = 0.7
# For department Pediatrics (x=2): 2 - 1.5*0.2 = 2 - 0.3 = 1.7
# blaCTX_M: heights are [60, 40, 30] for each department
# width=bar_width: makes bar 0.2 units wide
# label: name shown in legend
# color: visual appearance of bar
plt.bar(x - 1.5*bar_width, blaCTX_M, width=bar_width, label='blaCTX-M', color='skyblue')

# SECOND BAR (Left-center) - mecA gene
# Position: x - 0.5*bar_width
# For ICU (x=0): 0 - 0.5*0.2 = 0 - 0.1 = -0.1
# For Surgery (x=1): 1 - 0.1 = 0.9
# For Pediatrics (x=2): 2 - 0.1 = 1.9
# mecA: heights are [50, 35, 20]
# This bar sits just left of center, next to blaCTX-M
plt.bar(x - 0.5*bar_width, mecA, width=bar_width, label='mecA', color='pink')

# THIRD BAR (Right-center) - vanA gene
# Position: x + 0.5*bar_width
# For ICU (x=0): 0 + 0.5*0.2 = 0 + 0.1 = 0.1
# For Surgery (x=1): 1 + 0.1 = 1.1
# For Pediatrics (x=2): 2 + 0.1 = 2.1
# vanA: heights are [40, 25, 15]
# This bar sits just right of center
plt.bar(x + 0.5*bar_width, vanA, width=bar_width, label='vanA', color='purple')

# FOURTH BAR (Rightmost) - vfc gene
# Position: x + 1.5*bar_width
# For ICU (x=0): 0 + 1.5*0.2 = 0 + 0.3 = 0.3
# For Surgery (x=1): 1 + 0.3 = 1.3
# For Pediatrics (x=2): 2 + 0.3 = 2.3
# vfc: heights are [30, 40, 50]
# This is the rightmost bar in each group
plt.bar(x + 1.5*bar_width, vfc, width=bar_width, label='vfc', color='green')

# ============================================================================
# FINAL RESULT OF BAR POSITIONS:
# ============================================================================
# ICU (x=0):        bars at -0.3, -0.1, 0.1, 0.3
# Surgery (x=1):    bars at 0.7, 0.9, 1.1, 1.3
# Pediatrics (x=2): bars at 1.7, 1.9, 2.1, 2.3
#
# This creates 3 groups of 4 bars each, evenly spaced and centered

# ============================================================================
# CUSTOMIZE THE PLOT - Add labels, title, and formatting
# ============================================================================

# Set x-axis tick positions and labels
# plt.xticks(positions, labels) places department names at center positions
# x: center positions [0, 1, 2]
# departments: the actual names ['ICU', 'Surgery', 'Pediatrics']
# This ensures department names appear centered under each group of 4 bars
plt.xticks(x, departments)
plt.ylabel('Gene Count')
plt.title('Grouped Bar Plot of Gene Distribution by Department')
plt.legend()
plt.tight_layout()
plt.show()