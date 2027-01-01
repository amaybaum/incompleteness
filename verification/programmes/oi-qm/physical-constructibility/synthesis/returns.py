"""Independent response calculation from local perturbations at the cut.
No projection to a prepared subspace and no use of the constraint sweep."""
from itertools import product
import json
from functools import reduce
from operator import xor

N=77
# Ring 0..11, request 12, then groups by distance, sign, function.
def addr(group,depth=1,sign=0):
    return 13+8*(depth-1)+4*sign+'ABCH'.index(group)

def graph(j):
    E=[]
    for i in range(12):
        E.append((i,(i+1)%12))
    x,y=addr('B',3),addr('B',2)
    driver={'A': [8], 'B':[9,addr('A')], 'C':[x,y],
            'H':[12]+[u for k,u in enumerate([x,y]) if j&(1<<k)]}
    for a,z in product(driver,[0,1]):
        E.extend((site,addr(a,1,z)) for site in driver[a])
        E.extend((addr(a,d,z),addr(a,d+1,z)) for d in range(1,8))
    assert len({tuple(sorted(e)) for e in E})==len(E)
    return E

def step(E,s):
    q,p=s
    y=p.copy()
    for a,b in E:
        y[a]^=q[b]
        y[b]^=q[a]
    return y,q

def back(E,s):
    a,b=step(E,s[::-1])
    return b,a

def prober(j):
    E=graph(j)
    # Encode each of 24 independent source variations. Equipment zero.
    s=([1<<i for i in range(12)]+[0]*65,[1<<(12+i) for i in range(12)]+[0]*65)
    for _ in range(6):
        s=step(E,s)
    x,y=addr('B',3),addr('B',2)
    sig=[s[0][12],s[0][x],s[0][y],step(E,s)[0][addr('C')],step(E,s)[0][addr('H')]]
    assert sig[0]==0 and sig[1]==1+(1<<23) and sig[2]==2+(1<<12)
    assert sig[3]==sig[1]^sig[2]
    assert sig[4]==(sig[1] if j&1 else 0)^(sig[2] if j&2 else 0)
    # Conjugate impulses to the five readouts, back at the cut.
    # Perturbing q^(t+1) conjugately means adding a unit q at t,
    # plus one old p at each of its neighbours.
    q,p=[0]*N,[0]*N
    for col,v in enumerate([12,x,y]):
        p[v]=1<<col
    for col,g in enumerate('CH',3):
        v=addr(g)
        q[v]=1<<col
        for a,b in E:
            if v==a or v==b:
                p[a+b-v]^=1<<col
    # Record all return rows, past and future. No claim of physical reversal.
    rows=[sum(((r>>i)&1)<<k for k,r in enumerate(sig)) for i in range(24)]
    h=(q,p)
    for _ in range(6):
        h=back(E,h)
        rows.extend(h[0][:12]+h[1][:12])
    v=q,p
    changes=[]
    for lag in range(2*N+1):
        rows.extend(v[0][:12]+v[1][:12])
        # Nullity by direct enumeration of all combinations of these few ports.
        ranks=[]
        for width in (1,3,4,5):
            null=sum(all((k&r).bit_count()%2==0 for r in rows) for k in range(1<<width))
            assert null&(null-1)==0
            ranks.append(width-(null.bit_length()-1))
        if not changes or changes[-1][1]!=ranks:
            changes.append([lag+6,ranks])
        v=step(E,v)
    return dict(menu=j,changes=changes)

if __name__=='__main__':
    assert __debug__
    print(json.dumps([prober(j) for j in range(4)],indent=2))
