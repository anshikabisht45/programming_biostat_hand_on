#2B) Setting up Bioconductor in R

if (!requireNamespace('BiocManager', quietly = TRUE))
  install.packages("BiocManager")
BiocManager::install()
BiocManager::version()
BiocManager::install("Biostrings")

library(BiocGenerics)
library(Biobase)
library(Biostrings)

# Creating a DNA sequence
dna_seq = DNAString('ATGCATGCCATGCATGCA')
dna_seq
# Transcribing DNA to RNA
rna_seq = RNAString(dna_seq)
rna_seq
# Translating RNA to protein
protein_seq = translate(dna_seq)
protein_seq
# Get reverse complement of DNA
rev_comp = reverseComplement(dna_seq)
rev_comp