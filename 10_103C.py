#25_3C_100004

# Import necessary libraries
import pandas as pd
from sklearn.linear_model import LinearRegression

# ---------------------------
# Step 1: Create the dataset
# ---------------------------
data = {
    'TF_Expression': [2, 3, 5, 7, 9],      # X1
    'Protein_Conc': [4, 5, 8, 10, 13],     # X2
    'Gene_Expression': [5, 7, 10, 12, 15]  # Y
}

# Create a DataFrame
df = pd.DataFrame(data)
print("Dataset:\n", df, "\n")

# ---------------------------
# Step 2: Define variables
# ---------------------------
X = df[['TF_Expression', 'Protein_Conc']]  # Independent variables
y = df['Gene_Expression']                  # Dependent variable
#sklearn's LinearRegression() expects:

#X (independent variables) to be a 2D array/DataFrame
#y (dependent variable) can be a 1D Series
# ---------------------------
# Step 3: Fit the model
# ---------------------------
# Step 1: Create the object
model = LinearRegression()  # Empty model object created

# Step 2: Train it (object learns from data)
model.fit(X, y)  # Now the object has learned β₀, β₁, β₂

# ---------------------------
# Step 4: Print results
# ---------------------------
print("Intercept (β₀):", model.intercept_)   # Stores β₀ (intercept value)
print("Coefficients (β₁, β₂):", model.coef_)  # Stores β₁, β₂ (coefficient values)
#β₁	Impact of TF_Expression on Gene_Expression
#β₂	Impact of Protein_Conc on Gene_Expression

# ---------------------------
# Step 5: Predict and evaluate
# ---------------------------
# Use it (object makes predictions)
predictions = model.predict(X)  # Object applies what it learned
df['Predicted_Y'] = predictions

print("\nPredicted vs Actual:")
print(df)