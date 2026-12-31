from fractions import Fraction as F
from itertools import combinations
from math import lcm
# eigenvalue angles j/q of V (fractions of a turn); 1/2 always present (start r). Exact dichotomy check.
ang=sorted({F(j,q) for q in range(1,17) for j in range(q)})
bad=n=0
for m in (0,1,2):
    for c in combinations(ang,m):
        s=set(c)|{F(1,2)}; L=lcm(*(x.denominator for x in s))
        A=any(any(k*x%1==F(1,2) for x in s) and any(k*x%1==0 for x in s) for k in range(1,L+1))
        B=any(all(k*x%1==F(1,2) for x in s) for k in range(1,L+1,2))
        n+=1; bad+=(A==B)
print("cases",n,"violations of exactly-one",bad)
