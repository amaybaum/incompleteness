"""Bounded two-row discovery search. Not a universal classification."""
assert __debug__
from collections import defaultdict,Counter

def cands(L):
    for i in range(L+1):
        for j in range(L-i+1):
            for k in range(L-i-j+1):
                r=(i,j,k,L-i-j-k)
                for x in range(-min(r[0],r[3]),min(r[1],r[2])+1):
                    if not x:
                        continue
                    t=(i+x,j-x,k-x,r[3]+x)
                    d=Counter(t)
                    d.subtract(r)
                    if all(v==0 for v in d.values()):
                        continue
                    sig=tuple(sorted((a,b) for a,b in d.items() if b))
                    yield sig,r,t

def J(t,m):
    a=max((20-m)*t[j]+m*t[3-j] for j in range(4))
    return max(6*a,40*sum(t))-60*sum(t)

def scan(cap):
    db=defaultdict(list)
    count = restricted = witnesses = both = 0
    found=False
    for L in range(1,cap+1):
        for sig,r,t in cands(L):
            opp=tuple((i,-d) for i,d in sig)
            for r2,t2 in db[opp]:
                count+=1
                # Pair two row changes that cancel their multiset differences.
                if J(r,0)+J(r2,0)>0 or J(t,0)+J(t2,0)<=0:
                    continue
                witnesses+=1
                if L<=17 and r[0]+r2[0]==t[0]+t2[0]:
                    restricted+=1
                if J(t,3)+J(t2,3)>0:
                    both+=1
                if (r,r2,t,t2)==((1,4,4,0),(3,1,1,0),(4,1,1,3),(4,0,0,1)):
                    found=True
            db[sig].append((r,t))
    assert found and count==755500 and restricted==0
    print("up to",cap,"per row, multiset matches",count,"separations",witnesses,
          "also positive after masking",both)
    print("also preserving aggregate in restricted search through 17",restricted)
scan(22)
