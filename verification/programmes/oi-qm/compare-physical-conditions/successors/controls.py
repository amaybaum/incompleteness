"""Additional independent arithmetic and finite-field checks. Python 3.11, stdlib."""
from fractions import Fraction as F
from itertools import product,combinations

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

# Enumerate positive record tables on the denominator-20 grid.
count = ties = 0
for i,j,k in combinations(range(1,20),3):
    a,b,c,d = (F(x,20) for x in (i,j-i,k-j,20-k))
    count += 1
    ties += a*d == b*c
    if a*d < b*c:
        a,b,c,d = b,a,d,c
    h = b*c/a
    m = a+b+c+h
    p,r = (c+h)/m,(b+h)/m
    assert 0<h<=d and 0<m<=1
    assert (a,b,c,h)==tuple(m*u*v for u,v in product([1-p,p],[1-r,r]))
    assert m*m*p*(1-p)*r*(1-r)==b*c
assert (count,ties)==(969,33)
print('Rank-one subtable checks',count,'ties',ties)

# Independent periodic array implementation. At most one active neighbor
# outside the tile when periodic copies and the idle spectators are spaced.
def periodic(side,q,b,a,t,markers):
    coords = list(product(range(side),repeat=3))
    index = {s:i for i,s in enumerate(coords)}
    neighbors = [[index[tuple((x+sign*(i==axis))%side for i,x in enumerate(s))]
                  for axis in range(3) for sign in (-1,1)] for s in coords]
    def encode(t):
        h = 2*t-1
        old,now = [b]*len(coords),[b]*len(coords)
        for y,row in enumerate([[h,0,-1],[0,1-2*a,0],[-1,0,-h]]):
            for x,v in enumerate(row):
                old[index[x,y,0]] += v
        for y,row in enumerate([[0,h,0],[-a,0,-a],[0,-h,0]]):
            for x,v in enumerate(row):
                now[index[x,y,0]] += v
        for pos in markers:
            old[index[pos]]=now[index[pos]]=b+1
        return old,now
    prev,cur=encode(t)
    checks=[]
    for tick in range(1,25):
        # No half ties for integers divided by three.
        prev,cur=cur,[(round(sum(cur[i] for i in nb)/3)-x)%q
                      for x,nb in zip(prev,neighbors)]
        if tick%12==0:
            checks.append((prev,cur)==encode(t^a if tick==12 else t))
    return checks

qbs=[(q,b) for q in range(3,8) for b in range(1,q-1)]
assert len(qbs)==15
for (q,b),side,a,t in product(qbs,(5,9),range(2),range(2)):
    markers=[] if side==5 else [(5,1,0),(1,5,0),(1,1,4)]
    assert periodic(side,q,b,a,t,markers)==[True,True]
assert not periodic(9,8,3,1,0,[(4,1,0)])[0]
print('120 periodic histories checked at both ticks, distance-two failure reproduced')

# The matched code, generated as whole sparse slices rather than register algebra.
words=list(product(range(2),repeat=3))
def encode(s,t):
    z,x,r=s
    u,v,w=t
    return ({(1,3*i,0) for i,b in enumerate((u,x,v,w)) if b},
            {(0,3*i,0) for i,b in enumerate((z,1-r,r)) if b} |
            {(2,3*i,0) for i in range(3)})
def step(pair):
    prev,cur=pair
    hits={}
    for s in cur:
        for axis,sign in product(range(3),(-1,1)):
            v=tuple(x+sign*(i==axis) for i,x in enumerate(s))
            hits[v]=hits.get(v,0)+1
    return cur,prev^{v for v,n in hits.items() if round(n/3)%2}
def update(s,t):
    z,x,r=s
    u,v,w=t
    return (z,int(x==r),r),(u^z,v^r,w)

for s,t in product(words,repeat=2):
    u=update(s,t)
    assert step(step(encode(s,t)))==encode(*u) and update(*u)==(s,t)
rows=[]
for yes in (lambda z,x,r:True, lambda z,x,r:z, lambda z,x,r:z^x, lambda z,x,r:x):
    trials=[(s[0],s[0]^s[1],s[1],a[1],b[1],a[1]*b[1],s[0]*b[1],a[1]*b[0])
            for s in words if yes(*s) for a,b in (update(s,(0,0,0)),)]
    row=tuple(F(sum(c),len(trials)) for c in zip(*trials))
    p,l,n,e,f,j,pf,eq=row
    assert e==f==F(1,2) and pf==eq==p/2 and j==n/2
    rows.append((p,l,j))
delta=[[x-y for x,y in zip(row,rows[0])] for row in rows[1:]]
assert delta==[[F(1,2),0,0],[0,F(1,2),0],[0,0,F(1,4)]]
print('64 matched word pairs, 4 preparations, square determinant 1/16')
