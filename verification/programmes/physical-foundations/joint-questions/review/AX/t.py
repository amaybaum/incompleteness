from itertools import permutations,product,combinations
from fractions import Fraction as F
pats=list(product((1,-1),repeat=3))
ok=[];tot=0
for k in range(5):
  for S in combinations(pats,k):
    tot+=1
    if all(len({(p[i],p[j]) for p in S})==4 for i,j in((0,1),(0,2),(1,2))): ok.append({p[0]*p[1]*p[2] for p in S})
print('T2 sets',tot,'pair-full',len(ok),ok)
def par(p): return (-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
u=(F(9,10),F(2,5),F(1,5))
vals=[sum(u[i]*s[i]*u[p[i]] for i in range(3)) for p in permutations(range(3)) for s in pats if par(p)*s[0]*s[1]*s[2]==-1]
print('T4',len(vals),max(vals),sum(a*a for a in u))
