"""Exact smaller POVM for mean score only and a conditional TV control."""
from time import process_time
begin=process_time()
from fractions import Fraction
from itertools import product, combinations
from collections import Counter
C=((0,1,1,1),(1,0,-1,1),(1,1,0,-1),(1,-1,1,0))
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
assert all(dot(a,b)==(3 if i==j else 0)
           for i,a in enumerate(C) for j,b in enumerate(C))
cases=0
for x in product((-1,1),repeat=4):
    weights=[dot(c,x)**2 for c in C]
    assert sorted(weights)==[1,1,1,9]
    for s in range(1,4):
        counts=Counter()
        for c,p in zip(C,weights):
            ij,=[(i,j) for i,j in combinations(range(4),2) if i^j==s and c[i]*c[j]]
            i,j=ij
            counts[ij,c[i]*c[j]*x[i]*x[j]]+=p
        assert sorted(counts.values())==[1,1,1,9]
        assert sum(v*b for (_,b),v in counts.items())==8
        dist=sum(abs(v-(6 if b==1 else 0)) for (_,b),v in counts.items())
        assert Fraction(dist,24)==Fraction(5,12)
        cases+=1
print("4-effect projective signed-triangle POVM,",cases,"input/shift tests")
print("per-case correct masses = (9,1)/12, incorrect (1,1)/12")
print("mean signed 2/3, TV at each input and shift 5/12")
print("process CPU seconds",process_time()-begin)
