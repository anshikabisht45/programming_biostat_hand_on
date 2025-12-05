#2B) RStudio 
#To get the G and C count 
library(Biostrings)
dna_seq <- DNAString("ATGCGTACGTA") 
gc_count = letterFrequency(dna_seq, letters = "GC") 
gc_count

#Look if the motif of ATG is present in the DNA sequence

motif = "ATG" # Define the motif
matches = matchPattern(motif, dna_seq) # Find all matches of the motif
matches


#Global and local alignment
# BiocManager::install("pwalign")  # Commented out - only need to install once

library(pwalign)
library(Biostrings)

seq1 <- DNAString("ATGCTAGCTAG")
seq2 <- DNAString("ATGCGAGCTTG")

#Local alignment
local_alignment = pairwiseAlignment(seq1, seq2,  type= "local")
local_alignment

#Global alignment
global_alignment = pairwiseAlignment(seq1, seq2, type= "global")
global_alignment