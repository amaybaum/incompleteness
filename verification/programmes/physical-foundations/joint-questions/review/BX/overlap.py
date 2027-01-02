"""T1: exact checks of the rebuilt statements and of the far-answer corollary."""
from fractions import Fraction as Q
from itertools import product
import random
# 1. correlated pasts: each body alone looks the same for all three preparations, yet an odd contact makes no error
P=[{(( r+i)%3,(r-i)%3):Q(1,3) for r in range(3)} for i in range(3)]
Om=sum(min(p.get(c,0) for p in P) for c in product(range(3),repeat=2))
mar=[[sum(v for c,v in p.items() if c[k]==l) for l in range(3)] for p in P for k in(0,1)]
print('shared past: single-body overlaps 1 and 1:',all(m==[Q(1,3)]*3 for m in mar),'; joint overlap =',Om,'= best total error')
# 2. ordinary bits, unlike bodies: odd sign, no error, one body keeps overlap 1/2
C=list(product((1,-1),repeat=3)); K={s:[c for c in C if c[0]*c[1]*c[2]==s] for s in(1,-1)}
ov=lambda s,w=(1,1,1):sum(min(Q(c[a]==w[a],2) for a in range(3)) for c in K[s])
print('unlike ordinary bodies (xyz=+1, xyz=-1): odd in every run; overlaps of X+,Y+,Z+:',ov(1),ov(-1),
      '; like bodies, even, with one opposite preparation:',ov(1),ov(1,(1,1,-1)))
# 3. best total error = Omega: all 4 odd deterministic answers per content pair, random exact laws
random.seed(1); odd=[c for c in C if c[0]*c[1]*c[2]==-1]; ok=True
for _ in range(200):
    L=[[random.randrange(9) for _ in range(6)] for _ in range(3)]
    ok&= sum(min(sum(L[i][l] for i in range(3) if o[i]<0) for o in odd) for l in range(6))==sum(min(L[i][l] for i in range(3)) for l in range(6))
print('best odd contact reaches the joint overlap exactly in 200 random laws:',ok)
# 4. far answers from settled instructions f,f' of two independent LIKE pairs: fewest wrong comparisons (XX against f f')
w={(f,g):min(sum(o[i]!=f[i]*g[i] for i in range(3)) for o in odd) for f in C for g in C}
s=lambda f:f[0]*f[1]*f[2]
print('wrong comparisons at least 1 whenever both instructions have the same product:',all(w[f,g]==(s(f)==s(g)) for f in C for g in C))
print('like sources, chance q of product +1: total error >= q^2+(1-q)^2 >= 1/2; unlike sources can reach 0')
