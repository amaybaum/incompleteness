"""Signs on closed networks: what renaming Y as -Y at single bodies can change.  Exact.  Last line: one link thinned with two unlinked pairs."""
import itertools as I
from fractions import Fraction as F
for n in (3,4,5):
    P=list(I.combinations(range(n),2)); T=list(I.combinations(range(n),3)); cl={}
    for s in I.product((1,-1),repeat=len(P)):
        d=dict(zip(P,s)); tri=tuple(d[a,b]*d[a,c]*d[b,c] for a,b,c in T)
        orbit=frozenset(tuple(d[a,b]*r[a]*r[b] for a,b in P) for r in I.product((1,-1),repeat=n)); cl.setdefault(tri,set()).add(orbit)
    four=all(t[T.index((a,b,c))]*t[T.index((a,b,d))]*t[T.index((a,c,d))]*t[T.index((b,c,d))]==1 for t in cl for a,b,c,d in I.combinations(range(n),4))
    print(f'{n} bodies: {2**len(P)} choices of pair signs, {sum(len(x) for x in cl.values())} up to renaming, told apart by the triangles alone: {all(len(x)==1 for x in cl.values())}; the four triangles of any four bodies multiply to +1: {four}; all triangles odd = all pairs odd up to renaming: {frozenset([(-1,)*len(P)]) <= next(iter(cl[(-1,)*len(T)]))}')
def table(M,w=1): return [[w if a==b==0 else w*M.get((a,b),0) for b in range(4)] for a in range(4)]
add=lambda *t:[[sum(x[a][b] for x in t) for b in range(4)] for a in range(4)]
print('1 link (x,y,z) + 2 unlinked fair pairs = mixture of "agree in X", "agree in Y", "agree in Z" (each made of unlinked bodies), all signs:',
  all(add(table({(1,1):x,(2,2):y,(3,3):z}),table({},2))==add(table({(1,1):x}),table({(2,2):y}),table({(3,3):z})) for x,y,z in I.product((1,-1),repeat=3)))
def prod(a,s,b,t): return table({(a,0):s,(0,b):t,(a,b):s*t},F(1,2))
print('"agree in A with sign s" is made of settled unlinked bodies:',all(add(prod(a,1,a,s),prod(a,-1,a,-s))==table({(a,a):s}) for a in (1,2,3) for s in (1,-1)))
