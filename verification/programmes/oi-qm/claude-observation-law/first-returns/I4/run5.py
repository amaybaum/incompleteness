from ent import *
q=3
for L in (4,5):
    nb=[((i+1)%L,(i-1)%L) for i in range(L)]; half={i:(range(q),(0,)) for i in range(1,L)}
    Rs=[[0],[1],[2],[0,1],[0,2],[1,2]]
    for e in (0,1):
        F=lambda c,e=e: tuple((sum(c[j] for j in nb[i])+e*c[i]**2)%q for i in range(L))
        run(F,q,L,[0],half,[1,2,3,4,5,6],Rs,'ring%d on-site c^2 coefficient %d'%(L,e))
from sympy.combinatorics import Permutation, PermutationGroup
pts=list(itertools.product(range(q),repeat=4)); ix={z:i for i,z in enumerate(pts)}   # p1,c1,p2,c2
P=lambda f: Permutation([ix[tuple(v%q for v in f(*z))] for z in pts])
g=[P(lambda a,b,c,d:(b,-a,c,d)),P(lambda a,b,c,d:(a,b,d,-c)),P(lambda a,b,c,d:(a+d,b,c+b,d)),P(lambda a,b,c,d:(a+b*b,b,c,d)),P(lambda a,b,c,d:(a+1,b,c,d))]
G=PermutationGroup(g); print('linear only: is_alt_sym',PermutationGroup(g[:3]).is_alt_sym(),' with c^2 and shift: transitive',G.is_transitive(),'is_alt_sym',G.is_alt_sym())
