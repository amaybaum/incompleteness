from fractions import Fraction as F
from itertools import combinations, product
def I(P,n): return sum((-1)**(n-r)*P(c) for r in range(n+1) for c in combinations(range(n),r))
# B: exp(-I3) for -ln cos(x+y), tangents t ; cos(A+B)=cAcB(1-tAtB) etc
def ratio(p,q,r): return (1-p*q-p*r-q*r)/((1-p*q)*(1-p*r)*(1-q*r))
print("B exp(-I3)=",ratio(F(1,2),F(1,3),F(1,4)),"(1 would mean no third order)")
# conservation: cos(x+y)/(1-tx ty) = cx cy, squared, rational points of the circle
def circ(m): return ((1-m*m)/(1+m*m),2*m/(1+m*m))
print("B conserved:",all((c*C-s*S)/(1-(s/c)*(S/C))==c*C for m in (F(1,5),F(1,7)) for n in (F(1,4),F(1,9)) for (c,s),(C,S) in [(circ(m),circ(n))]))
# C
P1=lambda a,b:(a*a-b*b)**2; P2=lambda a,b:2*a*a*b*b
print("C conserved:",all(P1(a,b)+P2(a,b)==a**4+b**4 for a in range(-9,10) for b in range(-9,10)),
 "I3 (3 unit sources in port a)=",I(lambda S:P1(len(S),0),3),"I3 (2 in a,1 in b)=",I(lambda S:P1(sum(i<2 for i in S),int(2 in S)),3))
# D three outcomes, |a|,|b|<=1
g1=lambda s:s*s*(1-s/2); g2=lambda s:s*s*(3-s/6); g3=lambda s:s*s*(1+s/6)
grid=[F(i,20) for i in range(-20,21)]
print("D conserved:",all(g1(a+b)+g2(a-b)+g3(a+2*b)==5*a*a+8*b*b-a**3/2+b**3 for a in grid for b in grid),
 "min",min(min(g1(a+b),g2(a-b),g3(a+2*b)) for a in grid for b in grid),
 "I3=",I(lambda S:g1(F(len(S),3)),3),"I4=",I(lambda S:g1(F(len(S),4)),4))
# E conditioning: amplitudes to (E,r) and (notE,r)
e=[1,1,1];f=[1,1,-1]
J=lambda S:F(sum(e[i] for i in S)**2); N=lambda S:F(sum(e[i] for i in S)**2+sum(f[i] for i in S)**2)
print("E joint I3=",I(J,3)," conditional I3=",I(lambda S:J(S)/N(S) if S else F(0),3))
# E2 hidden fact: marginal obeys pairs, joint with an unusable label doesn't
M=lambda S:F(len(S)**2,9); lab=lambda S:M(S) if len(S)==3 else F(0)
print("E2 marginal I3=",I(M,3)," with hidden label I3=",I(lab,3))
# grid check that misses
G=lambda n:n*n+n%2
print("Q3 even sources I3=",I(lambda S:G(2*len(S)),3)," unit sources I3=",I(lambda S:G(len(S)),3))
