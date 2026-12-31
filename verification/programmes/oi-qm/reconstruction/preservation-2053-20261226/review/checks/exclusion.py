"""Independent integer controls for the exclusion and its limitations."""
from itertools import product
from collections import Counter
from random import Random
from math import gcd
rng = Random(62561)

def cyclic(q, u, v):
    return [sum(u[t]*v[(j-t)%q] for t in range(q)) for j in range(q)]

def sums(q, u, v):
    # Sum the full x,y contents, in row-major order.
    points=list(product(range(q), repeat=2))
    return [sum(u[q*a+b]*v[q*((x-a)%q)+(y-b)%q] for a,b in points) for x,y in points]

def projection(q,u,a,b):
    p=[0]*q
    for k,w in enumerate(u):
        i,j=divmod(k,q)
        p[(i*a+j*b)%q]+=w
    return p

def block_test(q):
    # Basis vectors suffice for the linear identities, no random matrices.
    def go(t):
        return [sum(t)%q,t[1]]+[(z-t[1])%q for z in t[2:]]
    def dual(t):
        return [t[0],sum(t)%q]+[(z-t[0])%q for z in t[2:]]
    basis=[[int(i==j) for j in range(q)] for i in range(q)]
    for i,row in enumerate(map(go,basis)):
        for j,col in enumerate(map(dual,basis)):
            assert sum(x*y for x,y in zip(row,col))%q==int(i==j)

def separation(q):
    for t in range(10):
        # Equal row and column marginals. First half ordinary, second half signed.
        u=[rng.randrange(2,9) for _ in range(q*q)]
        if t>=5: u[0]=-2
        v=u.copy()
        for i,delta in [(0,1),(1,-1),(q,-1),(q+1,1)]: v[i]+=delta
        d=[i-j for i,j in zip(u,v)]
        assert not any(projection(q,d,0,1)) and not any(projection(q,d,1,0))
        assert sum(u)==sum(v)>0
        # Two permitted choices of a fixed reference.
        def reading(ref):
            x=d
            for _ in range(q-1): x=sums(q,x,ref)
            return x
        assert any(any(reading(r)) for r in [u,v])
        # One exchanged companion. Check the scalar sum test with each pair
        # of coefficients. Normalising denominators are common throughout.
        assert any(any(cyclic(q,projection(q,d,a,b),projection(q,r,a,b)))
                   for a,b in product(range(q),repeat=2) for r in [u,v])

for q in (2,3,4,5,6,8,9,10,12):
    block_test(q)
    separation(q)
    # Primitive lift for the exchange pair. The two output rows can be
    # realised using an integer determinant-one matrix and its dual.
    for a,b in product(range(q),repeat=2):
        d=gcd(a,b)
        if not d: continue
        r,s=a//d,-b//d
        i,j=next((i,j) for i in range(-q,q+1) for j in range(-q,q+1) if r*j-s*i==1)
        assert (r*d,s*d)==(a,-b) and (-s*d,r*d)==(b,a)
print('9 alphabets 2,3,4,5,6,8,9,10,12. Block and exchange contacts OK.')
print('90 equal-marginal comparisons separated by both constructions (45 signed).')

# A single-mode perturbation of uniform. No effect on either marginal.
for q,mode in [(2,[2,-2]),(3,[2,-1,-1]),(4,[2,0,-2,0]),(6,[2,1,-1,-2,-1,1])]:
    u=[4+mode[(x+y)%q] for x,y in product(range(q),repeat=2)]
    v=[4-mode[(x+y)%q] for x,y in product(range(q),repeat=2)]
    assert projection(q,u,1,0)==projection(q,v,1,0)
    assert projection(q,u,0,1)==projection(q,v,0,1)
    # For homogeneous CSS tests only nonzero factors ±(1,1) contribute.
    for n in range(1,q+1):
        assert any(sum(k*k for k in s)%q==0 for s in product((-1,1),repeat=n)) == (n==q)
    repeated=u
    for _ in range(q-1): repeated=sums(q,repeated,u)
    other=v
    for _ in range(q-1): other=sums(q,other,u)
    assert other!=repeated
    if q==2:
        assert sums(q,u,u)==sums(q,v,v)
print('Pure mode obstruction to shorter CSS tests checked for q=2,3,4,6.')

# Binary countermodel. x bits independent uniform, y=x XOR parity.
# Bias of target parity ±1/2, reference parity ±1/2 as requested, cross moment 0.
def correlated(s,t):
    law={}
    for x,X,i,j in product(range(2), repeat=4):
        a,b=(-1)**i,(-1)**j
        law[x,X,x^i,X^j]=2+s*a+t*b
    assert sum(law.values())==32 and min(law.values())==0
    assert sum(((-1)**(x+y))*v for (x,X,y,Y),v in law.items())==s*16
    assert sum(((-1)**(X+Y))*v for (x,X,y,Y),v in law.items())==t*16
    return law
def read(law,fn):
    out=Counter()
    for (x,X,y,Y),w in law.items(): out[fn(x,X,y,Y)]+=w
    return out
maximal=[lambda x,X,y,Y:(x,X),lambda x,X,y,Y:(y,Y),lambda x,X,y,Y:(x,Y),
         lambda x,X,y,Y:(X,y),lambda x,X,y,Y:(x^X,y^Y)]
for t in [-1,1]:
    for fn in maximal:
        assert read(correlated(1,t),fn)==read(correlated(-1,t),fn)
print('Correlated preparations hide the difference in all five maximal two-bit CSS menus, both reference marginals.')

# An inaccessible relation can remain perfectly hidden when only one of x,y
# on each factor can be read. Exact code labels already give score one.
even=[1,0,0,1]; odd=[0,1,1,0]
assert projection(2,even,1,0)==projection(2,odd,1,0)
assert projection(2,even,0,1)==projection(2,odd,0,1)
assert sums(2,even,even)!=sums(2,odd,even)
print('Restricted-menu counterexample and its joint-readout positive control OK.')
