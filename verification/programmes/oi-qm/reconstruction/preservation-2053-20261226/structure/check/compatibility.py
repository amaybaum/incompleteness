"""S2.2a. No search. Finite test of two specified sufficient certificates."""
from itertools import product
from collections import Counter
from functools import lru_cache
from contextlib import redirect_stdout
import io
with redirect_stdout(io.StringIO()):
    from transaction import I,R,D,S,A,nb,rule,past,past0
O=(0,0,0)
ALL=list(product(range(2),repeat=2))
def cone(outputs):
    return frozenset().union(*(past(p,t) for p,t in outputs))
writes=cone(product((I,),(9,10)))
keep=cone(product((R,D),(11,12)))
print("Minimal read targets, final returns, overlap",len(writes),len(keep),len(writes&keep))
assert writes<=keep<=past0
def layer(j):
    return {(-a,-b,a+b-j) for a in range(j+1) for b in range(j+1-a)}
def revcone(p,t):
    if t>=6:return {(p,t)}
    return revcone(p,t+2).union(*(revcone(q,t+1) for q in nb(p)))
source=revcone(O,2)|revcone(O,3)
assert revcone(O,3)<=past0
print("Combined support slots",len(source | keep), Counter(t for p,t in (source|keep)))
print("Free cut-6 layers",[(n,len(layer(n))) for n in (3,4)])
assert all((p,6) not in keep for p in layer(3)|layer(4))
J,K=(0,1,0),(0,0,1)
def archive(f,x,y):
    diag=set().union(*(nb(p) for p in nb(O)))-{O}
    expect=[(I,-1,x),(I,0,y),(J,0,1),(K,0,0)]
    expect.extend((q,0,1) for q in nb(O) if sum(q)==-1)
    expect.extend((q,0,int(q==D)) for q in nb(I) if q!=O)
    expect.extend((q,1,0) for q in nb(O))
    expect.extend((q,1,int(q==D or sum(q)==-2)) for q in diag if min(q)>-2)
    assert len(expect)==33
    return all(f(p,t)==v for p,t,v in expect)
def test(a,d,extra):
    @lru_cache(None)
    def f(p,t):
        if t in (6,7):
            if p==R:return a[t-6]
            if p==D:return d[t-6]
            return int(t==6 and p in extra)
        i=1 if t<6 else -1
        return rule(f(p,t+2*i),sum(f(q,t+i) for q in nb(p)))
    z=tuple(f(O,t) for t in (2,3))
    assert tuple(f(I,t) for t in (9,10))==tuple(u*v for u,v in zip(a,d))
    assert tuple(f(R,t) for t in (12,11))==a and tuple(f(D,t) for t in (12,11))==d
    return z,archive(f,*z)
outside={(-1,-1,-1),(-1,-1,1),(-1,0,-2),(0,-1,-2)}
assert all((p,6) not in keep for p in outside)
for a,d in product(ALL,repeat=2):
    assert test(a,d,outside)[0][1]==1 and test(a,d,set())[0][1]==0
print('Four-bit objection, all 16 passed')
seen=Counter()
for a,d,(x,y) in product(ALL,repeat=3):
    z,k=test(a,d,(layer(4) if x else set())|(layer(3) if y else set()))
    seen[((x,y),z,k)]+=1
print('Requested vs actual target, historical enclosing condition, counts',sorted(seen.items()))
assert all(q==z for (q,z,k) in seen)
print('PASS')
