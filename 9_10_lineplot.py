#2b---Line plot - python 
import matplotlib.pyplot as plt

# Data1: Time points and protein concentrations
time_points = [0, 1, 2, 3, 4, 5]
protein_A = [0.5, 1.2, 1.8, 2.5, 3.0, 3.5]
protein_B = [0.7, 1.5, 2.0, 2.8, 3.3, 3.7]

plt.plot(time_points, protein_A, label= 'Protein A', marker= "*", color="purple", linestyle= '-')
plt.plot(time_points, protein_B, label= 'Protein B', marker= "+", color="maroon", linestyle= '--')
plt.xlabel('Time')
plt.ylabel('Protein Concentration')
plt.title('Protein Concentration Over Time')
plt.legend()
plt.grid(True)
plt.show()

# Data2: Chromosome numbers and SNP frequencies
chromosomes = ['Chr1', 'Chr2', 'Chr3', 'Chr4', 'Chr5']
snp_frequencies = [0.12, 0.15, 0.18, 0.22, 0.19]

plt.plot(chromosomes, snp_frequencies, marker= "D", color="brown")
plt.xlabel('chromosomes')
plt.ylabel('snp_frequencies')
plt.title('Chromosome numbers and SNP frequencies')
plt.grid(True)
plt.show()

#Question 1
#A line plot shows gene expression levels (arbitrary units)
#  under three treatments (Control, Drug A, Drug B).

#1- How would you compare trends between Drug A and Drug B?
#A- The trend comparison between Drug A and Drug B shows that
#  Drug A induces a gradual and steady increase in gene expression over time,
#while Drug B causes a rapid and sharp spike in gene expression that peaks at
#  3 hours and then declines.

#2- f Drug A shows a gradual increase but Drug B shows a sharp spike, what 
# could that suggest about their biological effects?
#A- Drug A makes the gene activity slowly rise, showing a steady effect.
#Drug B causes the gene to suddenly spike up, but this strong effect doesn’t
#last long and starts to go down soon after.
#This means Drug B has is fast but has short lived effects, while Drug A gives a slower
#  but longer-lasting effect.

import matplotlib.pyplot as plt

Time = [0,1,2,3,4]
Control= [5,6,7,7.5,8]
Drug1 = [5,8,12,15,18]
Drug2 = [5,12,25,40,20]

plt.plot(Time, Control, label ="Control", marker = "^", color= "yellow")
plt.plot(Time, Drug1, label ="Drug1", marker = ".", color= "orange")
plt.plot(Time, Drug2, label ="Drug2", marker = "x", color= "red")
plt.xlabel('Time(hrs)')
plt.ylabel('Treatments')
plt.title('Drug trial in different frequencies')
plt.legend()
plt.grid(True)
plt.show()