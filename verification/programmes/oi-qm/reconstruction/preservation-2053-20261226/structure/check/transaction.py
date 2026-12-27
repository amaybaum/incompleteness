"""Independent of the Lean definitions. Exact counts and full-lattice finite-past test."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
assert __debug__
I,R,D,S=(1,0,0),(1,1,0),(2,0,0),(2,1,0)
A=(I,R,D,S)
@lru_cache(None)
def nb(p):
    return tuple(tuple(a+(d if j==k else 0) for j,a in enumerate(p))
                 for k in range(3) for d in (1,-1))
def rule(prev,total):
    return ((total+1)//3-prev)%2
@lru_cache(None)
def past(p,t):
    if t<8:return frozenset(((p,t),))
    return past(p,t-2).union(*(past(q,t-1) for q in nb(p)))
past0=frozenset().union(*(past(p,t) for p,t in product(A,range(6,13))))
print('Full sufficient cut for cert',len(past0),sorted(Counter(t for p,t in past0).items()))
print('Unpinned input bits',4,'all covered',all((p,t) in past0 for p,t in product((R,D),(6,7))))
print('2^-k for context only',len(past0)-4)
W=list(product(range(2),repeat=2))
div={}
for a in W:
    vals=[]
    for d in W:
        @lru_cache(None)
        def h(p,t):
            if t<=7:
                assert (p,t) in past0
                return a[t-6] if p==R else d[t-6] if p==D else 0
            return rule(h(p,t-2),sum(h(q,t-1) for q in nb(p)))
        T=[tuple(h(p,t) for p in A) for t in range(6,13)]
        z=(a[0]*d[0],a[1]*d[1])
        assert tuple(h(I,t) for t in (9,10))==z==tuple(h(S,t) for t in (9,10))
        assert tuple(h(R,t) for t in (12,11))==a
        assert tuple(h(D,t) for t in (12,11))==d
        assert h(I,8)==z[1] and h(I,10)==h(I,8)
        assert not (h(R,9) and h(D,9))
        assert h(R,9)==(a[1]^z[1]) and h(D,9)==(d[1]^z[1])
        print('control',''.join(map(str,a)),'payload',''.join(map(str,d)),'IRDS t6..12',' '.join(''.join(map(str,w)) for w in T))
        vals.append(z)
    div[a]=len(set(vals))
print('Reachable I words per control',div)
assert tuple(div.values())==(1,2,2,4)
print('--- unfiltered staggered cuts ---')
assert R in nb(I) and D in nb(I) and I in nb(R)
def row(c,quiet=False,blank=False):
    out=Counter()
    for p,*bits in product(range(2),repeat=10):
        if blank and p: continue
        if quiet and (p or any(bits)): continue
        r=rule(c,p+sum(bits[:5]))
        v=tuple(rule(p,r+sum(bits[5:])+t) for t in range(2))
        for t in range(2):
            out["all"]+=1
            out["write"]+=int(v==(0,1) and t and not p)
            out["direct"]+=int(v==(0,1))
            out["inverted"]+=int(v==(1,0))
            out["high"]+=v[t]
            out["fresh"]+=int(not p and v[t])
            out["passed"]+=int(v[t]==t)
            out["high-payload-high"]+=int(v[t] and t)
    return out
for mode in ['all','blank','quiet']:
    xx=[row(c,mode=='quiet',mode=='blank') for c in range(2)]
    print(mode,'counts',list(map(dict,xx)))
    for k in ('write','direct','inverted','high','fresh','passed','high-payload-high'):
        a,b=(F(x[k],x['all']) for x in xx)
        u,v=(a*a+b*b)/2,a*b
        print(k,'per-record',a,b,'pair even',u,'pair odd',v,'gap',u-v)
print('PASS')
