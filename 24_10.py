#2b Scatter Plot for GO Classification
#their is a link of dataset u have to download it from there
#Scatter plot with mulitple datasets
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# ============================
# Step 1: Load your CSVs
# ============================
df_BP = pd.read_csv("BP.csv")
df_CC = pd.read_csv("CC.csv")
df_MF = pd.read_csv("MF.csv")

# Rename columns to standardize
df_BP.columns = ["Term", "Count"]
df_CC.columns = ["Term", "Count"]
df_MF.columns = ["Term", "Count"]

# Add GOType column
df_BP["GOType"] = "BP"
df_CC["GOType"] = "CC"
df_MF["GOType"] = "MF"

# ============================
# Step 2: Merge all
# ============================
df = pd.concat([df_BP, df_CC, df_MF], ignore_index=True)

# Drop rows with missing or 'Grand Total' if present
df = df.dropna()
df = df[~df["Term"].str.contains("Grand Total", case=False)]

# ============================
# Step 3: Sort terms by count
# ============================
df = df.sort_values("Count", ascending=True)

# ============================
# Step 4: Plot
# ============================
plt.figure(figsize=(10, 14))
sns.scatterplot(
    data=df,
    x="Count",
    y="Term",
    hue="GOType",
    style="GOType",
    s=120
)

plt.xlabel("Count", fontsize=12)
plt.ylabel("")
plt.title("Gene Ontology Classification", fontsize=14, weight="bold")
plt.legend(title="GO Type")
plt.tight_layout()
plt.show()