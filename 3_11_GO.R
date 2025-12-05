#LINK OF DATA DOWNLOAD FROM WHATSAPP 
#2B)Gene Ontology - R Studio
setwd("C:/Users/Hp/Downloads/DATA FOR EXPERIMENT/programming_class_work")
getwd()
# Step 1: Load your CSVs
# ============================
df_bp <- read.csv("3_11/BP.csv", stringsAsFactors = FALSE)
df_cc <- read.csv("3_11/CC.csv", stringsAsFactors = FALSE)
df_mf <- read.csv("3_11/MF.csv", stringsAsFactors = FALSE)

# Rename columns to standardize
colnames(df_bp) <- c("Term", "Count")
colnames(df_cc) <- c("Term", "Count")
colnames(df_mf) <- c("Term", "Count")

# Add GOType column
df_bp$GOType <- "BP"
df_cc$GOType <- "CC"
df_mf$GOType <- "MF"

# ============================
# Step 2: Merge all
# ============================
df <- rbind(df_bp, df_cc, df_mf)
#rbind() stands for "row bind" - it combines data by 
#stacking rows on top of each other

# Drop rows with missing or 'GrandTotal'
df <- na.omit(df)
df <- subset(df, !grepl("Grand Total", Term, ignore.case = TRUE))

# ============================
# Step 3: Sort terms by count
# ============================
df <- df[order(df$Count, decreasing = FALSE), ]
df$Term <- factor(df$Term, levels = df$Term)

# ============================
# Step 4: Plot using ggplot2
# ============================
library(ggplot2)

p <- ggplot(df, aes(x = Count, y = Term, color = GOType, shape = GOType)) +
  geom_point(size = 2) +
  labs(
    x = "Count",
    y = "",
    title = "Gene Ontology Classification",
    color = "GO Type",
    shape = "GO Type"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text.y = element_text(size = 5)
  )

ggsave("GO_classification_plot.png", p, width = 10, height = 12)
print(p)