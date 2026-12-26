# box L x L, link flux in -K..K (boundary links free), out - in = e >= 0.
import sys
from math import log
from collections import Counter
from itertools import product
K=1; F=range(-K,K+1)
def run(L,elist,distinct):
    # frontier: L vertical links (down from row above) + current horizontal; flux positive = right/down
    # outflow at x = right - left + down - up = e
    if not distinct:
        cur=Counter()
        for up in product(F,repeat=L): cur[up]+=1
        for r in range(L):
            c2=Counter()
            for up,n in cur.items():
                for l in F: c2[(l,)+up]+=n
            for c in range(L):
                c3=Counter()
                for s,n in c2.items():
                    l=s[0]; u=s[1+c]
                    for rr in F:
                        for e in elist:
                            d=e-rr+l+u
                            if -K<=d<=K: c3[(rr,)+s[1:1+c]+(d,)+s[2+c:]]+=n
                c2=c3
            cur=Counter()
            for s,n in c2.items(): cur[s[1:]]+=n
        return sum(cur.values())
    cur=Counter({frozenset(product(F,repeat=L)):1})
    for r in range(L):
        c2=Counter()
        for S,n in cur.items(): c2[frozenset((l,)+s for s in S for l in F)]+=n
        for c in range(L):
            c3=Counter()
            for S,n in c2.items():
                for e in elist:
                    T=set()
                    for s in S:
                        for rr in F:
                            d=e-rr+s[0]+s[1+c]
                            if -K<=d<=K: T.add((rr,)+s[1:1+c]+(d,)+s[2+c:])
                    if T: c3[frozenset(T)]+=n
            c2=c3
        cur=Counter()
        for S,n in c2.items(): cur[frozenset(s[1:] for s in S)]+=n
    return sum(cur.values())
def cut(L):  # e in {0,1,2,3,4}: compare with max-flow/min-cut condition by brute force
    cells=[(i,j) for i in range(L) for j in range(L)]
    subs=[]
    for m in range(1,1<<len(cells)):
        U=[k for k in range(len(cells)) if m>>k&1]; Us=set(cells[k] for k in U)
        b=sum(1 for (i,j) in Us for q in((i+1,j),(i-1,j),(i,j+1),(i,j-1)) if q not in Us)
        subs.append((U,K*b))
    return sum(all(sum(e[k] for k in U)<=b for U,b in subs) for e in product(range(5),repeat=len(cells)))
print("L  vacuum(e=0) micro   log/V | micro e in 0..4 log/V | matter e in 0..4, log/(L log(L+1)) , lower (L+1)^L")
for L in range(1,6):
    v=run(L,[0],0); m=run(L,range(5),0)
    t=run(L,range(5),1) if L<=2 else None
    print(L,v,round(log(v)/L**2,3),m,round(log(m)/L**2,3),t, t and round(log(t)/(L*log(L+1)),3),(L+1)**L)
print("cut condition count L=1,2:",cut(1),cut(2))
t=run(3,[0,1],1); print("L=3 matter e in 0..1:",t,"of 512")
print("signed charge -1,0,1, L=3, distinct:",run(3,[-1,0,1],1),"of",3**9)
