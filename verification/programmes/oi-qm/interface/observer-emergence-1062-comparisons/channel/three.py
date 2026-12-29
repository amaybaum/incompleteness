"""Finite checks for the three-by-three tube. Python 3.9+, standard library only.
Run with assertions enabled. No sampled inputs, no external files.
"""
from itertools import product
from collections import Counter
from functools import reduce
from operator import xor
if not __debug__:
    raise RuntimeError("Enable assertions")

# The four squares in a slice have indices 2*y+z; site index is 3*y+z.
squares = [(17<<k,10<<k) for k in (0,1,3,4)]
def fire(a,b):
    return sum(1<<j for j,(d,e) in enumerate(squares)
               if (a&d==d and b&e==e) or (a&e==e and b&d==d))
def expand(mask):
    return reduce(xor,(d|e for j,(d,e) in enumerate(squares) if mask>>j&1),0)
def kind(mask):
    return fire(expand(mask),511)
M=range(16)
H=[0,7,11,13,14]
E=[0,1,2,4,8]
def tag(m):
    if m in (6,9): return 0
    return m if m in H[1:] else None
assert len(set(map(expand,M)))==16
assert Counter(map(kind,M))==Counter({0:6,1:1,2:1,4:1,8:1,15:6})
assert sum(fire(a,511)==0 for a in range(512))==119
for m,n in product(M, repeat=2):
    f=fire(expand(m),expand(n))
    assert (kind(m)==15)==(tag(m) is not None)
    if kind(m)==kind(n)==15:
        assert f==tag(m)^tag(n)
    else:
        assert f==kind(m)&kind(n)
for a,b,c in product(M, repeat=3):
    new=fire(expand(a),expand(b))^fire(expand(b),expand(c))
    assert (kind(new)&kind(b))==kind(new)
print("16 slice masks, 256 interfaces, 4096 triples. Dead raw slices: 119/512.")

# Check the interior two-step identity, even where the two symbols
# representing tag zero can differ physically.
count=0
for u,v,w in product(H, repeat=3):
    a,b=tag(u^v),tag(v^w)
    if a is not None and b is not None and tag(a^b) is not None:
        assert tag(a^b)==v
        count+=1
print("Interior label triples surviving the two-step test:",count,"of 125.")

# For every short block and every driven endpoint, follow each possible
# initial tag tuple until exit from H or repetition. Count initial states
# by eventual period, using 0 for exit. Include the drive phase in the state.
def step(v,left,right):
    edges=[left]+[a^b for a,b in zip(v,v[1:])]+[right]
    return tuple(tag(a^b) for a,b in zip(edges,edges[1:]))
def orbit(initial,left,right,drive=None):
    v=initial
    seen={}
    phase=0
    while (v,phase) not in seen:
        seen[v,phase]=len(seen)
        if drive is not None:
            right=v[-1]^drive[phase]
            phase=1-phase
        v=step(v,left,right)
        if None in v: return 0
    return len(seen)-seen[v,phase]
for k in range(1,5):
    counts=Counter(orbit(v,a,b) for a,b in product(E,repeat=2)
                   for v in product(H,repeat=k))
    assert all(not p or 6%p==0 for p in counts)
    print("Fixed boundaries, length",k,dict(sorted(counts.items())))
counts=Counter(orbit(v,a,None,(b,c)) for a in E for b,c in product(H,repeat=2)
               for v in product(H,repeat=2))
assert all(not p or 6%p==0 for p in counts)
print("Driven end, length 2, phase zero, ordered drives:",dict(sorted(counts.items())))

# Independent witness check in physical coordinates. No quotient, lookup
# for firing, or periodic boundaries are used in this section.
cube=list(product((0,1),repeat=3))
def evolve(s):
    anchors={tuple(a-b for a,b in zip(v,d)) for v in s for d in cube}
    out=set()
    for x,y,z in anchors:
        vertices=[(x+i,y+j,z+k) for i,j,k in cube]
        if any(all(v in s for v,d in zip(vertices,cube) if sum(d)%2==p)
               for p in (0,1)):
            out.symmetric_difference_update(vertices)
    return out
def make(masks):
    s=set()
    for x,m in enumerate(masks):
        for y,z in product((0,1),repeat=2):
            if m>>(2*y+z)&1:
                s.symmetric_difference_update((x,y+j,z+k) for j,k in product((0,1),repeat=2))
    return s
def period(s):
    path=[]
    for t in range(20):
        if s in path: return path.index(s),t-path.index(s)
        path.append(s)
        s=evolve(s)
    raise RuntimeError("No return")
p=make([6,7,14])
q=make([1,7,11,6,13,14,8])
both=p|{(x+4,y,z) for x,y,z in q}
print("Direct physical witnesses (transient, period):",period(p),period(q),period(both))
assert period(p)[1]==2 and period(q)[1]==3 and period(both)[1]==6
