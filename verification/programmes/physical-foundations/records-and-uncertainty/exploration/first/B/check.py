"""Exact small controls, one Python process and no third-party packages."""
from collections import Counter
from itertools import product, permutations
from math import factorial
from fractions import Fraction

B = (0,1)
pairs = list(product(B,repeat=2))

def pair(i,j,rule):
    r,h = i
    s,g = j
    return (i,(s^(r if rule==0 else h^g),g))

for rule in B:
    images = set()
    for i,j in product(pairs,repeat=2):
        k,l = pair(i,j,rule)
        images.add((k,l))
        assert k==i and pair(k,l,rule)==(i,j)
    assert len(images)==16
obs = {}
for hs in product(B,repeat=3):
    word = tuple(pair((0,hs[i]),(0,hs[j]),1)[1][0]
                 for i,j in permutations(range(3),2))
    obs[hs] = word
assert sorted(Counter(obs.values()).values())==[2]*4
assert len(set((w,h[0]) for h,w in obs.items()))==8
print("four-value ordered pairs tested 1, remaining",factorial(16)**2-1)
print("three-carrier hidden classes",sorted(Counter(obs.values()).values()))
for mask in B:
    hist = [Counter(a^(m*mask) for m in B) for a in B]
    assert (hist[0]==hist[1])==bool(mask)
    print("masked" if mask else "direct",*[sorted(d.items()) for d in hist])

def probe(first,second,q):
    r,x,z = first
    s,u,v = second
    a,b = (x,z) if q==0 else (z,x)
    return ((r^a,a,u) if q==0 else (r^a,u,a)),(s,v,v^b)

A = list(product(B,repeat=3))
for q in B:
    image = {probe(i,j,q) for i,j in product(A,repeat=2)}
    assert len(image)==64

laws = [frozenset(pairs)]+[frozenset(p for p in pairs if (p[0],p[1],p[0]^p[1])[k]==b)
                           for k in range(3) for b in B]
def stats(law):
    return tuple(Fraction(sum(p[q] for p in law),len(law)) for q in B)
assert len(set(map(stats,laws)))==5 and stats(laws[0])==stats(laws[5])==stats(laws[6])
score = lambda law: sum(max(p,1-p) for p in stats(law))/2
assert max(map(score,laws))==Fraction(3,4)
assert max(Fraction(1,len(law)) for law in laws)==Fraction(1,2)

positive = 0
for law,q in product(laws,B):
    for bit in B:
        counts = Counter()
        for h,uv in product(law,pairs):
            f,s = probe((0,*h),(0,*uv),q)
            if f[0]==bit:
                counts[(f[1:],s[1:])]+=1
        if not counts:
            continue
        positive+=1
        left = frozenset(i for i,j in counts)
        right = frozenset(j for i,j in counts)
        assert left in laws and right in laws
        assert len(counts)==len(left)*len(right) and len(set(counts.values()))==1
        assert all(i[q]==bit for i in left)
print("probe permutations 2 of 2, images 64 each, positive branches",positive,"of 28")
print("point ceiling 1/2, uniform challenge 3/4, one-step observable laws 5")

# If yesterday's X target can act as today's meter, u=0 can be arranged by a flip.
out = set()
for b,v in pairs:
    out.add(probe((0,0,b),(0,0,v),0)[0][1:])
assert out=={(0,0)}
print("recycled X-known target and meter yield",sorted(out))

for perm in permutations(pairs):
    table = dict(zip(pairs,perm))
    assert all(frozenset(table[item] for item in law) in laws for law in laws)
print("one-site permutations preserve seven laws: 168 of 168")

def coupling(i,j):
    x,z = i
    y,t = j
    return (x,z^t),(y^x,t)

assert len({coupling(i,j) for i,j in product(pairs,repeat=2)})==16
for d,e,g,h in product(B,repeat=4):
    i,j = coupling((d,0),(0,e))
    # Third target had z=0. Project away both fresh u bits and its old x.
    _,diag = probe((0,0,0),(0,0,g),0)
    old,waste = probe((0,*j),(0,0,h),0)
    w,dg = coupling(waste[1:],diag[1:])
    # Reported bits do not depend on the new entering coordinates.
    read1,_ = probe((0,*dg),(0,0,0),0)
    read2,_ = probe((0,*w),(0,0,0),1)
    assert i==(old[0],read1[0]^read2[0])
print("added active coupling reconstructs retained target: 16 of 16 projections")
