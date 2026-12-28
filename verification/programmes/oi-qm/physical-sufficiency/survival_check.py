"""Law of the time until formation. Full table products, then finite words."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product

# Four input side-pairs. An output component plus two side offsets.
def letters():
    for c,g,h in product(range(2),repeat=3):
        for mask in range(256):
            a=tuple(4*c+2*((v//2%2)^(g if v<4 else h))+((mask>>v)&1) for v in range(8))
            if len(set(a))==3:
                yield a

def pair(a,b):
    return tuple(a[i] for i in b)

def triple(a):
    return next(i for i in range(4) if set([2*i,2*i+1])<=set(a))

def accepts(a):
    return frozenset(i for i in range(4) if a[2*i]!=a[2*i+1])

X=list(letters())
assert len(set(X))==len(X)==448
joint=Counter((triple(a),accepts(a)) for a in X)
for a,b in product(X,repeat=2):
    assert (len(set(pair(a,b)))==3)==(triple(b) in accepts(a))
for (i,w),n in joint.items():
    assert all(joint[k,w]==n for k in range(4))
    assert all(k^1 not in w for k in w)

# Derive all needed adjacency constraints without trailing-one formula.
for t in range(1,13):
    row=[tuple([j]) for j in range(t+1)]
    while len(row)>1:
        row=[a+b for a,b in zip(row,row[1:])]
    w=row[0]
    assert set(zip(w,w[1:]))=={(j,k) for j in range(t) for k in range(1,j+2)}
    # Sum over distinct retained sets of output types and the last letter's acceptance.
    paths=Counter((frozenset(),accepts(a)) for a in X)
    for _ in range(t):
        following=defaultdict(int)
        for (seen,allowed),count in paths.items():
            for (y,available),n in joint.items():
                if seen|{y}<=allowed:
                    following[seen|{y},available]+=count*n
        paths=following
    survival=Q(sum(paths.values()),448**(t+1))
    assert survival==8*(Q(1,14**t)-Q(1,28**t))
    print(t,survival)
