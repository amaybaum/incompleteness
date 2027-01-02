"""Exact finite controls using finite-support sets on Z^3. Python 3 stdlib."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

def step(pair):
    old, now = pair
    counts = Counter()
    for x,y,z in now:
        for d in (1,-1):
            counts[x+d,y,z] += 1
            counts[x,y+d,z] += 1
            counts[x,y,z+d] += 1
    return now, old ^ {t for t,n in counts.items() if ((n+1)//3)%2}

def encode(src,tgt,gap=3,marker=1):
    now = {(0,gap*i,0) for i,v in enumerate(src) if v}
    if marker:
        now |= {(2,gap*i,0) for i in range(len(src))}
    old = {(1,gap*i,0) for i,v in enumerate(tgt) if v}
    return old,now

def extract(pair,n):
    old, now = pair
    return (tuple(int((0,3*i,0) in now) for i in range(n)),
            tuple(int((1,3*i,0) in old) for i in range(n)))

def half(pair):
    return step(step(pair))

bits = list(product((0,1), repeat=3))
for a,b in product(bits, repeat=2):
    start = encode(a,b)
    after = half(start)
    assert after == encode(a,tuple(x^y for x,y in zip(a,b)))
    assert half(after) == start
print('All 64 three-lane inputs pass whole-field half-step and restoration.')

# A central gap of 2 admits a new excited site between markers.
assert (2,1,0) in step(encode((0,0),(0,0),2))[1]
assert half(encode((1,),(0,),marker=0)) == encode((1,),(0,),marker=0)
assert half(encode((1,),(1,))) == encode((1,),(0,))
print('Gap 2 produces spill. Missing marker suppresses copying. Wrong blank flips answer.')

blank = (0,0,0)
def scores(a):
    (p,l,e),(q,t,u) = extract(half(encode(a,blank)),3)
    assert (p,l,e) == a
    f = int(t==u)
    return p,l,p^l,e*f,q,e,f,p^q,p*f,q*e

rows = []
for accept in [lambda z,x,r: True, lambda z,x,r:z, lambda z,x,r:x, lambda z,x,r:z^x]:
    prepared = [scores(a) for a in bits if accept(*a)]
    rows.append(tuple(F(sum(c), len(c)) for c in zip(*prepared)))
print('p L N j q E F mismatch pF qE')
for row in rows:
    print(*row)
    p,l,n,j,q,e,f,m,pf,qe = row
    assert p == q and m == 0 and e == f == F(1,2) and pf == qe == p/2
delta = [tuple(v-w for v,w in zip(row,rows[0])) for row in rows[1:]]
assert [r[:3] for r in delta] == [tuple(F(i==k,2) for i in range(3)) for k in range(3)]
det = delta[0][0]*delta[1][3] - delta[1][0]*delta[0][3]
assert det == F(1,8)
print('Direct determinant 1/8, contact minor', det)

# A single incoming bit may interact with an arbitrary fixed ancilla.
# All 2^8 deterministic events with two independent ancillary bits.
weights = (0,1,2,4)
rows = set()
for f in product((0,1),repeat=8):
    lo,hi = sum(f[:4]),sum(f[4:])
    rows.add(tuple((4-t)*lo+t*hi for t in weights))
for p,j in product(rows,repeat=2):
    for i,k in ((1,2),(1,3),(2,3)):
        assert (p[i]-p[0])*(j[k]-j[0]) == (p[k]-p[0])*(j[i]-j[0])
print(len(rows),'binary response vectors from 256 events. All paired minors vanish.')
# If a purportedly fresh bit r is correlated with z, r can have identical
# unconditional law and nonetheless leak whether the preparation was linked.
same = [(0,0),(1,1)]
opp = [(0,1),(1,0)]
assert [sum(c) for c in zip(*same)] == [sum(c) for c in zip(*opp)]
assert all(z==r for z,r in same) and all(z!=r for z,r in opp)
print('Equal individual marginals, perfectly distinct retained parity.')
