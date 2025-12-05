#First dataset provided
gene_expr <- data.frame(
  Gene = c("GeneA", "GeneB", "GeneC", "GeneD"),
  Sample1 = c(50, 120, 80, 200),
  Sample2 = c(90, 60, 300, 40)
)
#Visualize the dataframe
gene_expr

#Loading the required library
library (dplyr)

print("How can I filter genes that have expression > 100 in at least one sample?")
#Filter genes with expression > 100 in at least one sample
filtered_data <- filter(gene_expr, Sample1 > 100 | Sample2 > 100)
filtered_data

print("How can I keep only Gene and Sample1 columns?")
#Keep only Gene and Sample1 columns
selected_sample <- select(gene_expr, Gene, Sample1)
selected_sample

print("Calculate the mean expression for each gene?")
avg_gene_expr <- rowMeans(gene_expr[, c("Sample1", "Sample2")])
avg_gene_expr

print("Sort genes by total expression across samples")
gene_expr %>%
  mutate(Total_Expression = rowSums(across(where(is.numeric)))) %>%
  arrange(desc(Total_Expression))

print("Second dataframe provided")
gene_pathway <- data.frame(
Gene = c("GeneA", "GeneB", "GeneC", "GeneD"),
Pathway = c("Metabolism", "Signaling", "Metabolism", "Stress"),
Expression = c(50, 120, 80, 200)
)

print("Group by pathway and summarize")
#Group by pathway and summarize
gene_pathway %>%
  group_by(Pathway) %>%
  summarise(Avg_Expr = mean(Expression))