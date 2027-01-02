"""Local step of the resting-media theorem, checked without its proof: is there a pair A,B on a 7x7x7 block, light/dark (n in {0,1} or {5,6}) at every inner cell in both, such that the centre changes class and no lexicographically larger (z,x,y) cell of the inner block does? Expected: impossible. Control: without the demand on larger cells -> found (or say so). Then: a cell being lone 1 of a light cell in A and lone 0 of a dark cell in B with no class change anywhere."""
import sys,itertools as I
sys.path.insert(0,'py')
from pysat.solvers import Solver
R=3; P=list(I.product(range(-R,R+1),repeat=3)); inn=[p for p in P if max(map(abs,p))<R]
def nb(p): return [tuple(p[i]+(d if i==j else 0) for i in range(3)) for j in range(3) for d in (1,-1)]
def base():
    s=Solver(name='cadical195'); v={}; k=0
    for c in 'AB':
        for p in P: k+=1; v[c,p]=k
        for p in inn: k+=1; v[c,'d',p]=k
    for c in 'AB':
        for p in inn:
            d=v[c,'d',p]; q=[v[c,x] for x in nb(p)]
            for a,b in I.combinations(q,2): s.add_clause([d,-a,-b]); s.add_clause([-d,a,b])   # light: at most one 1; dark: at most one 0
    return s,v,k
key=lambda p:(p[2],p[0],p[1]); O=(0,0,0)
for lab,on in (('larger cells keep class',1),('control: no demand',0)):
    s,v,k=base(); s.add_clause([-v['A','d',O]]); s.add_clause([v['B','d',O]])
    if on:
        for p in inn:
            if key(p)>key(O): a,b=v['A','d',p],v['B','d',p]; s.add_clause([-a,b]); s.add_clause([a,-b])
    print('class change at centre,',lab,'->','found' if s.solve() else 'impossible')
for lab,on in (('no class change',1),('control: classes free',0)):
    s,v,k=base()
    if on:
        for p in inn: a,b=v['A','d',p],v['B','d',p]; s.add_clause([-a,b]); s.add_clause([a,-b])
    L=[];
    # centre q: 1 in A next to light p ; 0 in B next to dark p'
    s.add_clause([v['A',O]]); s.add_clause([-v['B',O]])
    s.add_clause([-v['A','d',p] for p in nb(O)]); s.add_clause([v['B','d',p] for p in nb(O)])
    print('centre is lone 1 (light, A) and lone 0 (dark, B),',lab,'->','found' if s.solve() else 'impossible')
