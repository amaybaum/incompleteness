"""Exact reach from two adjacent slices by L1 cross-sections.
A row has fixed layer,z,y,x parity. Store merged x intervals on each row.
This counts formal dependency sets, allowing cancellations in reachable states.
"""
from collections import defaultdict
from itertools import product
from math import comb

O=(0,0,0)
I=(1,0,0)
P=(2,0,0)
R=(1,1,0)
S=(2,1,0)
def plus(p,q): return tuple(x+y for x,y in zip(p,q))
def times(a,p): return tuple(a*i for i in p)
dirs=[tuple(s*(i==k) for i in range(3)) for k in range(3) for s in (-1,1)]
def diamond(p,t,d,full=False):
    # A signed nearest-neighbour walk of prescribed length d, allowing
    # two-step waits. Slice x at each y,z and split into its two parities.
    x,y,z=p
    for u in range(-d,d+1):
        for v in range(abs(u)-d,d-abs(u)+1):
            r=d-abs(u)-abs(v)
            yield ((t,y+u,z+v,(x-r)%2),x-r,x+r)
            if full and r: yield ((t,y+u,z+v,(x-r+1)%2),x-r+1,x+r-1)

def walk(w):
    p,t=w
    if t>7:
        yield from diamond(p,7,t-7)
        yield from diamond(p,6,t-8)
    elif t<6:
        yield from diamond(p,6,6-t)
        yield from diamond(p,7,5-t)
    else:
        yield from diamond(p,t,0)

def footprint(raw):
    lines=defaultdict(list)
    for grp,a,b in raw:
        lines[grp].append((a,b))
    merged={}
    for grp,spans in lines.items():
        out=[]
        for a,b in sorted(spans):
            if out and a<=out[-1][1]+2:
                out[-1]=(out[-1][0],max(b,out[-1][1]))
            else:
                out.append((a,b))
        merged[grp]=out
    return merged
def trace(targets):
    return footprint(i for t in targets for i in walk(t))
def counts(A):
    n=[0,0]
    for (t,*_),spans in A.items():
        n[t-6]+=sum((b-a)//2+1 for a,b in spans)
    return n+[sum(n)]
def covered(A,B): # A included in B?
    return all(any(c<=a<=b<=d for c,d in B.get(grp,[])) for grp in A for a,b in A[grp])
def union(A,B): return footprint((g,a,b) for M in (A,B) for g,v in M.items() for a,b in v)
def ball(pts,r,s):
    return footprint(row for p in pts for t,d in ((6,r),(7,s)) for row in diamond(p,t,d,True))
def volume(d): return sum((2**i)*comb(3,i)*comb(d,i) for i in range(4))
for d in range(7): assert counts(ball([O],d,d))[2]==2*volume(d)

controls=list(product((R,P),(6,7)))
writes=list(product((I,), (9,10)))
reads=list(product((R,P), (11,12)))
y=trace([(O,3)])
x=trace([(O,2)])
archive={(O,0),(P,0)}|{(q,0) for q in dirs}|{(plus(I,d),0) for d in dirs}
archive|={(q,1) for q in dirs}|{(times(2,d),1) for d in dirs[1::2]}
archive|={(plus(e,f),1) for e in dirs for f in dirs if e!=f and plus(e,f)!=O}
assert len(archive)==33
print("Raw dependency counts, ticks 6,7,total")
for label,T in (("O3",[(O,3)]),("O2",[(O,2)]),("I9,10",writes),("R,P11,12",reads),("archive",archive)):
    print(label, counts(trace(T)))
everything=trace(writes+reads)
assert counts(everything)==counts(ball([R,P],4,5)) and covered(everything,ball([R,P],4,5))
print("For candidate supported cut certificates: counts, covers X,Y, covers readout, extended with Y, implied archive nodes")
for label,A in (
 ("I9,10 only", trace(writes)),
 ("writes,R and P11,12", everything),
 ("writes,R and P11,12, and O3", union(everything,y)),
 ("I9-12", trace(writes+[(I,11),(I,12)])),
 ("all I,R,P9-12", trace(list(product((I,R,P), (9,10,11,12))))),
 ("all I,R,P,S9-12", trace(list(product((I,R,P,S), (9,10,11,12))))),
 ("I(5,6)",ball([I],5,6)),
 ("I(6,6)",ball([I],6,6)),
 ("I(6,7)",ball([I],6,7)),
 ("R and P(5,5)",ball([R,P],5,5)),
 ("R and P(5,6)",ball([R,P],5,6)),
 ):
    print(label,counts(A),covered(x,A),covered(y,A),covered(everything,A),counts(union(A,y)),
          sorted(w for w in archive if covered(trace([w]),A)))
print("For all writes, recovery and Y: which cuts admit all archived requirements via direct coverage?")
print("Each mandatory additional cut for a fixed archive layer appears in union")
print(counts(union(everything,trace(archive))))
