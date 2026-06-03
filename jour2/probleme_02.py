from math import *

#Donnees 
N=200  #total
K=120  #emploi dans 3
n=3    #tirages

#1- Probabilité les 3 ont trouvé emploi
p1=comb(120,3)/comb(200,3)
print("1. P(x=3) = ",round(p1,4))

#2- Exactement 1 n'a pas trouvé
#30 sans emploi
#170 avec emploi
p2=(comb(30,1)*comb(170,2))/comb(200,3)
print("2. Pr = ",round(p2,4))

#3-Experance et variance
E=n*K/N
V=n*(K/N)*(1-K/N)*((N-n)/(N-1))
print("3. Esperance E(X) = ",round(E,4))
print("   Variance V(X) = ",round(V,4))

#4- P(X>=2)
px2=(comb(120,2)*comb(80,1))/comb(200,3)
px3=comb(120,3)/comb(200,3)
p4=px2+px3
print("4. P(X>=2) = ",round(p4,4))

