# Theorem C, finite orders: eigenvalue exp(2 pi i p/q) of V given as p/q mod 1; -1 (=1/2) always present
from fractions import Fraction as F
from itertools import combinations
from math import gcd,lcm
ev=sorted({F(p,q) for q in range(1,17) for p in range(q)}-{F(1,2)})
n=rev=0
for k in range(0,3):
  for c in combinations(ev,k):
    s=[F(1,2),*c]; N=lcm(*[x.denominator for x in s])
    pw=[[j*x%1 for x in s] for j in range(1,N+1)]
    good=any(0 in w and F(1,2) in w for w in pw)       # record and blank together
    allrev=any(set(w)=={F(1,2)} for w in pw)           # some power reverses everything
    assert good!=allrev; n+=1; rev+=allrev
print(n,"spectra; reversal cases",rev)
