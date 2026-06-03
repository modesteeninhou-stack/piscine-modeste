from sympy import *
from math import *

z=symbols("z")
#Equation
eq=z**3-(4-11*I)*z**2 -(22+30*I)*z+68+54*I

#1- Vérification de solution
ro=2+I
ver=simplify(eq.subs(z,ro))==0
print("1. z=2+i est solution :",ver)

#2-Resolution 
sol=solve(eq,z)
print(f"2. Les solutions sont :\n{sol[0]} \n{sol[1]} \n{sol[2]} ")

#3-Identification des solutions
sol_tri=sorted(sol, key=lambda x:im(x))
zC,zB,zA=sol_tri
print("\n3-Les affiches ordonnees sont: ")
print("zA = ",zA)
print("zB = ",zB)
print("zC = ",zC)

#4-Calcul de l'affixe de D
zD=2*zC-zB
print("\n4. zD = ",zD)

#5- Calcul des distances
AB=abs(zB-zA)
BC=abs(zC-zB)
AC=abs(zC-zA)
print("\nLes distances sont :")
print("AB = ",pretty(AB))
print("BC = ",pretty(BC))
print("AC = ",pretty(AC))

#Verification triangle rectantangle
t_rect=isclose(abs(AB**2+BC**2-AC**2),0)
print("\n5-Triangle ABC rectangle :",t_rect)

#6-Calcule de l'aire
#Trouvons les coordonnees des points
A=(re(zA),im(zA))
B=(re(zB),im(zB))
C=(re(zC),im(zC))
D=(re(zD),im(zD))

som=[A , B , C , D]
aire=0
for i in range(len(som)):
    x1,y1=som[i]
    x2,y2=som[(i+1)%len(som)]
    aire +=x1*y2-x2*y1
    
aire=abs(aire)/2

print("L'aire du quadrilatere ABCD est :", round(aire,2))# Revise le jour3
