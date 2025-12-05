#3C) #RBD - python 
import numpy as np
from scipy import stats
import matplotlib.pyplot as plt
import seaborn as sns

#Sample data: yield values for three treatments across 4 blocks
# Each list represents the yield data for one treatment across blocks

treatment_a = [50, 55, 52, 53]
treatment_b = [60, 62, 61, 59]
treatment_c = [65, 66, 67, 68]

#Perform one-way ANOVA
f_stat, p_value = stats.f_oneway(treatment_a, treatment_b, treatment_c)

#Print the results
print(f'F-statistic: {f_stat:.2f}')
print(f'P-value: {p_value:.4f}')

if p_value < 0.05:
    print("There is a significant difference between the treatments.")
else:
    print("There is no significant difference between the treatments.")

#Box plot
sns.boxplot(data = [treatment_a, treatment_b, treatment_c], palette="Set2")
plt.xticks([0, 1, 2], ['Treatment A', 'Treatment B', 'Treatment C'])
plt.xlabel('Treatments')
plt.ylabel('Yield')
plt.title('Yield Comparison')
plt.show()