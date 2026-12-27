# (1) is 7 minimal for a settled rate imbalance with reversal intact and even visible classes? all maps on 6 states, 3 classes: exhaustive in structure
import itertools
from fractions import Fraction as Fr
# E carries a permutation p with involution Th, Th p Th = p^-1, vis(Th x)=vis(x). Count failures for |X|<=6 over all maps, all involutions compatible.
def late(f,n):
    S=set(range(n));
    while True:
        T={f[s] for s in S}
        if len(T)==len(S):break
        S=T
    a={}
    root={}
    for x in range(n):
        t=x
        for _ in range(n):t=f[t]
        root[x]=t
    for s in S:
        if s in a:continue
        c=[s];t=f[s]
        while t!=s:c.append(t);t=f[t]
        b=sum(root[x] in c for x in range(n))
        for x in c:a[x]=Fr(b,len(c))
    return S,a
def invs(L):
    if not L: yield {};return
    x=L[0]
    for r in invs(L[1:]): yield {**r,x:x}
    for i in range(1,len(L)):
        for r in invs(L[1:i]+L[i+1:]): yield {**r,x:L[i],L[i]:x}
import sys
def test(n,limitvis):
    bad=0;cnt=0
    for f in itertools.combinations_with_replacement(range(n),0) or [()]: pass
    seen=set()
    for f in itertools.product(range(n),repeat=n):
        S,a=late(f,n)
        if len(set(a.values()))<2: continue      # equal weights + reversal -> balanced
        if max((sum(1 for _ in orb(f,s)) for s in S))<3: continue  # cycles shorter than 3 carry no circulation
        cnt+=1
        for Th in invs(sorted(S)):
            if any(f[Th[f[x]]]!=Th[x] for x in S):continue
            for v in itertools.product(range(3),repeat=len(S)):
                V=dict(zip(sorted(S),v))
                if any(V[Th[x]]!=V[x] for x in S):continue
                for i,j in((0,1),(0,2),(1,2)):
                    d=sum((a[x] if (V[x],V[f[x]])==(i,j) else 0)-(a[x] if (V[x],V[f[x]])==(j,i) else 0) for x in S)
                    if d: bad+=1
    return cnt,bad
def orb(f,s):
    yield s
    t=f[s]
    while t!=s: yield t;t=f[t]
for n in(3,4,5): print("n",n,"maps with uneven weights and a cycle>=3, failures with reversal:",test(n,3))
