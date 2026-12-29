# Can every simple state of n two-valued cells be a graph with at most g links per cell, plus one of 24 single-cell turns each?
from math import comb,log2,sqrt
def S(n):
    s=2**n
    for j in range(1,n+1): s*=2**j+1
    return s
for g in (3,6,12):
    n=2
    while True:
        E=n*(n-1)//2; G=sum(comb(E,m) for m in range(0,min(E,g*n//2)+1))
        if G*24**n<S(n): break
        n+=1
    print("links per cell",g,": impossible from n =",n)
# control: with no limit on links the count always suffices
print("control unlimited:",all(2**(n*(n-1)//2)*24**n>=S(n) for n in range(2,200)))
eps=2*1.616e-35
print("wave-carrying edges: length limit sqrt(1/(density*eps)):")
for name,d in (("1e30 pairs per m^3 (matter)",1e30),("0.25 per m^3 (cosmic baryons)",0.25)): print(name,f"{sqrt(1/(d*eps)):.3g} m")
R=((6/eps**2*1.4427)/(0.5*1e60))**.25; print("cube of matter, 1e30 cells per m^3, all pairs exceed surface count above",round(R),"m")
