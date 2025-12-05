#2B) Using the Biopython library in python
#pip install biopython

#Checking version
import Bio
print(Bio.__version__)

#Reverse Compliment
from Bio.Seq import Seq

# Create a DNA sequence object
# Seq() wraps a string and adds biological sequence methods
# "ATGCTCGCTAGATCG" is a 15-base DNA sequence
my_seq = Seq("ATGCTCGCTAGATCG")
my_seq.reverse_complement()


# Transcription: DNA → RNA (T becomes U)
# Translation: RNA → Protein (using genetic code, 3 bases = 1 amino acid)

# Create a new DNA sequence
# Using same sequence for demonstration
my_seq= Seq("ATGCTCGCTAGATCG")

# TRANSCRIBE: Convert DNA to RNA
# transcribe() method replaces all T (thymine) with U (uracil)
# DNA: ATGCTCGCTAGATCG
# RNA: AUGCUCGCUAGAUCG (T → U)
transcribed_seq = my_seq.transcribe()
translated_seq = my_seq.translate()

# Display results
# print() outputs to console
# Strings in quotes, variables without quotes
print("Original sequence:", my_seq)      # Shows DNA: ATGCTCGCTAGATCG
print("Transcribed sequence:", transcribed_seq)  # Shows RNA: AUGCUCGCUAGAUCG
print("Translated sequence:", translated_seq)    # Shows protein: MLARS (amino acids)

#gc content calculation
# Import gc_fraction function from Bio.SeqUtils module
# gc_fraction returns GC content as a decimal (0.0 to 1.0)
from Bio.SeqUtils import gc_fraction

# Import Seq class again (redundant here, but shown for completeness)
from Bio.Seq import Seq

# Calculate and print GC content
# gc_fraction(my_seq) counts G and C bases, divides by total length
# Example: ATGCTCGCTAGATCG has 7 G/C out of 15 bases = 0.467 (46.7%)
# Result is a decimal fraction (not percentage)
print(gc_fraction(my_seq))

# ============================================================================
# CUSTOM FUNCTION - Calculate GC content as percentage
# ============================================================================
# Creating a reusable function to get GC% instead of fraction

# Import required modules again (for clarity in this section)
from Bio.SeqUtils import gc_fraction
from Bio.Seq import Seq

# Define a custom function called gc_percent
# def keyword creates a function
# Function name: gc_percent
# Parameters: seq (the DNA sequence), ambiguous (how to handle uncertain bases)
def gc_percent(seq, ambiguous="ignore"): 
    # ambiguous="ignore" controls gaps/uncertain bases (N's) in sequence
    # "ignore" = don't count N's in calculation
    # "weighted" = count N's as 50% GC
    
    """Return GC% for a sequence."""
    # Docstring (triple quotes) - describes what function does
    # Shows up when you call help(gc_percent)
    
    # Return statement: what the function gives back
    # 100.0 * gc_fraction(...) converts decimal to percentage
    # gc_fraction(seq, ambiguous=ambiguous) calculates GC content
    # Example: 0.467 * 100 = 46.7%
    # ambiguous=ambiguous passes the parameter through
    return 100.0 * gc_fraction(seq, ambiguous=ambiguous)

# ============================================================================
# TEST THE FUNCTION - Calculate GC% for multiple sequences
# ============================================================================

# Create a dictionary of example sequences
# Dictionary syntax: {"key": value, "key2": value2}
# Keys are sequence names (strings)
# Values are Seq objects (DNA sequences)
sequences = {
    "Seq1": Seq("ATGCGCAGTTA"),      # 6 G/C out of 11 = 54.5%
    "Seq2": Seq("GGGCCCAGGTTTAAA"),  # 9 G/C out of 15 = 60%
    "Seq3": Seq("ATATATATATAT"),     # 0 G/C out of 12 = 0%
    "Seq4": Seq("NNNNNNNNNN"),       # All uncertain bases = ignored
    "Seq5": Seq("GCGCGCGCGC"),       # All G/C = 100%
}

# Calculate and print GC% for each sequence
# for loop iterates through dictionary
# .items() returns both keys and values as pairs
for name, seq in sequences.items(): 
    # name = key (sequence name like "Seq1")
    # seq = value (Seq object)
    # Looping through key-value pairs
    
    # {gc_percent(seq):.2f} calls function and formats result
    print(f"{name}: {gc_percent(seq):.2f}% GC")

# ============================================================================
# ACCESSING SEQUENCES FROM NCBI DATABASE
# ============================================================================

# Entrez = NCBI's search and retrieval system (named after a scientist)
# Import Entrez module for NCBI database access
# Import SeqIO module for reading/writing sequence files
from Bio import Entrez, SeqIO

# Import gc_fraction again (for GC content of downloaded sequence)
from Bio.SeqUtils import gc_fraction

# ============================================================================
# REQUIRED: Set Your Email (NCBI Policy)
# ============================================================================
# NCBI requires email to track API usage and contact if issues
# Always include your real email when using Entrez
# NCBI can block your access if you don't provide email
Entrez.email = "anshikabisht45@gmail.com"  # Replace with your actual email!

# ============================================================================
# FETCH SEQUENCE FROM NCBI - Download as FASTA format
# ============================================================================

# Entrez.efetch() downloads data from NCBI database
# It's like a web browser request but for biological data
handle = Entrez.efetch(
    db="nucleotide",        # Database to search: "nucleotide" = DNA/RNA sequences
    id="NC_005816",         # Accession ID: unique identifier for this sequence
                            # NC_005816 = Yersinia pestis biovar Microtus plasmid pPCP1
    rettype="fasta",        # Return type: "fasta" = simple text format (>header\nsequence)
    retmode="text"          # Return mode: "text" = plain text (not XML)
)
# handle is like an open file - contains downloaded data

# Parse the FASTA record
# SeqIO.read() reads ONE sequence from the file
# handle = source of data (downloaded from NCBI)
# "fasta" = format of the data
# Returns a SeqRecord object containing sequence and metadata
record = SeqIO.read(handle, "fasta")

# Close the connection to NCBI
# Good practice to close file-like objects when done
# Frees up system resources
handle.close()


# record.id = accession number (NC_005816)
print("Sequence ID:", record.id)

# record.description = full description from FASTA header
# Includes organism name, plasmid name, etc.
print("Description:", record.description)

# len(record.seq) = number of bases in sequence
# record.seq is the actual DNA sequence
print("Length:", len(record.seq))

# ============================================================================
# DOWNLOAD IN GENBANK FORMAT - Richer annotation format
# ============================================================================
# GenBank (.gb) format includes:
# - Sequence data (like FASTA)
# - Gene annotations (where genes start/stop)
# - Features (promoters, coding regions, etc.)
# - References (publications)
# - Much more metadata than FASTA

# Fetch sequence again, but as GenBank format
handle = Entrez.efetch(
    db="nucleotide",        # Same database
    id="NC_005816",         # Same sequence
    rettype="gb",           # Return type: "gb" = GenBank format (not fasta)
    retmode="text"          # Text mode (not XML)
)

# Parse the GenBank record
# SeqIO.read() can read different formats
# "gb" tells it to expect GenBank format
# Returns SeqRecord with much more annotation data
record = SeqIO.read(handle, "gb")

# Close the connection
handle.close()

# Print the entire GenBank record
# \n adds blank line before output for readability
# record shows full GenBank file with all annotations
# Includes: LOCUS, DEFINITION, ACCESSION, FEATURES, ORIGIN (sequence)
print("\n", record)