"""Exact controls for storage, flags, and composition. Python standard library."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
from math import log2, sqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

signs = (-1,1)
settings = tuple(product(range(2),repeat=2))

def tokens(lose, x, y, g, q=F(0)):
    """Local sign recipe losing only on 'lose', plus optional PR weight q."""
    a = g*(-1 if lose==2 and x else 1)
    b = g*(-1 if lose==1 and y else 1)
    yield a,b,1-q
    for s in signs:
        yield s,(-1)**(x*y)*s,q/2

def table(rows):
    probs = {}
    for x,y in settings:
        d = defaultdict(F)
        for a,b,w in rows(x,y):
            assert w>=0
            d[a,b]+=w
        assert sum(d.values())==1
        probs[x,y]=d
    for i in range(2):
        for r in signs:
            assert sum(probs[i,0][r,s] for s in signs)==sum(probs[i,1][r,s] for s in signs)
            assert sum(probs[0,i][s,r] for s in signs)==sum(probs[1,i][s,r] for s in signs)
    return probs

def correlations(P):
    return [sum(a*b*w for (a,b),w in P[z].items()) for z in settings]

def best(P):
    return max(sum(u*v for u,v in zip(s,correlations(P)))
               for s in product(signs,repeat=4) if s[0]*s[1]*s[2]*s[3]==-1)

def calendar(active, size):
    # Slot labels drawn once by a uniform phase. Each position has the same law.
    rows = [(1,F(0))]*(size//8) + [(2,F(0))]*(size//8)
    return rows + [(3,F(0))]*(size-len(rows)-active[0]) + [(3,active[1])]*active[0]

def average(rows,x,y):
    for lose,q in rows:
        for g in signs:
            for a,b,w in tokens(lose,x,y,g,q):
                yield a,b,w/(2*len(rows))

target = [F(1),F(3,4),F(3,4),F(3,8)]
for design,size,cap in [((1,F(1)),16,F(4)),((5,F(2,5)),32,F(14,5))]:
    rows = calendar(design,size)
    mean = table(lambda x,y: average(rows,x,y))
    for z,e in zip(settings,target):
        for a,b in product(signs,repeat=2):
            assert mean[z][a,b]==(1+a*b*e)/4
    assert best(mean)==F(17,8)
    peak,risk=F(0),F(0)
    for lose,q in rows:
        for g in signs:
            P=table(lambda x,y: tokens(lose,x,y,g,q))
            peak=max(peak,best(P))
            risk+=min(P[0,0][1,1],P[0,0][-1,-1])/(2*size)
    assert peak==cap and risk==F(1,32)
    print(size,"slots, entire table correct, peak",peak,"revealed-calendar risk",risk)

def two(x,y):
    for (a,b,w),(c,d,v) in product(tokens(3,x,y,1,F(2,5)),repeat=2):
        yield a*c,b*d,w*v

P=table(two)
assert best(P)==F(74,25) and best(P)**2>8
# Construct the randomized parity code explicitly. Bob sees both raw outputs
# and the classical message, not just the product. The flag g is public.
for g,y in product(signs,range(2)):
    laws=[defaultdict(F),defaultdict(F)]
    success=F(0)
    for u,v in product(signs,repeat=2):
        x=int(u!=v)
        for (a,b,w),(c,d,z) in product(tokens(3,x,y,g,F(2,5)),repeat=2):
            msg=u*a*c
            laws[x][msg,b,d]+=w*z/2
            if msg*b*d==(u,v)[y]:
                success+=w*z/4
    assert laws[0]==laws[1]
    assert success==(1 if y==0 else F(37,50))
print("two active slots, CHSH",best(P),"conditional handoff score",F(1,2)+best(P)/8)

# Reusing a PR sign makes two Bob readings expose a remote bit.
for r,x in product(signs,range(2)):
    assert r*(r*(-1)**x)==(-1)**x

def h(p):
    return -p*log2(p)-(1-p)*log2(1-p)

print("q-cap rates",*(round(h(q/2)/(16*q),9) for q in (1,sqrt(2)-1,.4)))
