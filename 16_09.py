# Pandas Data Analysis: Loading, Filtering, Grouping, and Pivot Operations on Gene Expression Data
import pandas as pd
import numpy as np

#Loading a dataset
df = pd.read_csv(r"C:\Users\Hp\Downloads\DATA FOR EXPERIMENT\data_2B.csv")
print(df) 

#Structure of data
df.info()

#Statistics of Data
df.describe()

#Summing null values 
df.isnull().sum()

#Filtering Significant Genes (P_value < 0.05)
filtered_df = df[df["P_Value"] < 0.05]
print(filtered_df)
'''It’s written as `df[df["P_Value"] < 0.05]` because the second `df[...]` 
creates a True/False mask based on your condition, and the first `df[...]`
 uses that mask to keep only the matching rows.
'''
#Adding log2 fold change column
df["Log2_Fold_Change"] = np.log2(df["Fold_Change"].replace(0, np.nan)) #Replace 0 to avoid errors
print(df)
#link of log2 fold change: https://chatgpt.com/s/t_6917fd9660008191bf6905c8f73cd19f

#Normalize Expression Levels
df["Normalized_Expression"] = (df["Expression_Level"] - df["Expression_Level"].min()) / (df["Expression_Level"].max() - df["Expression_Level"].min())
print(df)
#link of normalization: https://chatgpt.com/s/t_6917ff0a313c819189a35175d03d7ce4

#Group by Tissue and condition
grouped_df = df.groupby(["Tissue", "Condition"])["Expression_Level"].mean().reset_index()
print(grouped_df)
#link of group by: https://chatgpt.com/s/t_6917ffc1c1d48191a644ee3f4a6cdfce
#link of why mean,not median: https://chatgpt.com/s/t_69180052537081918aa37bb38e950b93

#Pivot data for visualization
pivoted_df = df.pivot(index="Gene_ID", columns="Condition", values="Expression_Level")
print(pivoted_df)
#link for pivot function: https://chatgpt.com/s/t_691829fe4b788191a5789a2b7a18846c
#Save the Transformed Data
filtered_df.to_csv("filtered_data.csv", index=False)
pivoted_df.to_csv("pivoted_data.csv")
#link for saving data: https://chatgpt.com/s/t_69182a64443081919699e99f8a750865
#why keep index in pivoted data: https://chatgpt.com/s/t_69182fd5099c81919ad9b530f521e920

#Pivot Table
#Example dataframe
data = {
    'Sample': ['S1', 'S1', 'S2', 'S2', 'S3', 'S3'],
    'Gene': ['GeneA', 'GeneB', 'GeneA', 'GeneB', 'GeneA', 'GeneB'],
    'Expression': [10, 12, 15, 18, 20, 22]
}
df = pd.DataFrame(data)

#Creating a pivot table
pivot_table = df.pivot_table(index='Sample', columns='Gene', values='Expression', aggfunc='mean')
print(pivot_table)
#pivot vs pivot_table and where aggfunc fits: https://chatgpt.com/s/t_6918306059148191b943ff92cce75b62

#Cross Tablation
#Example dataframe
data = {
    'Gene': ['GeneA', 'GeneB', 'GeneA', 'GeneC', 'GeneB', 'GeneC'],
    'Condition': ['Healthy', 'Sick', 'Sick', 'Healthy', 'Sick', 'Healthy']
}
df = pd.DataFrame(data)

#Creating a cross tabulation
cross_tab = pd.crosstab(df['Gene'], df['Condition'])
print(cross_tab)
#link for cross tabulation: https://chatgpt.com/s/t_691831302560819196866bed73636cd1
