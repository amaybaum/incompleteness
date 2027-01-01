"""Deterministic, exhaustive checks. No network, external files or libraries."""
from fractions import Fraction as F
from collections import Counter
from itertools import product, permutations
from math import log2

bits = list(product(range(2), repeat=2))
zero = (0, 0)
def plus(a,b):
    return tuple(x ^ y for x,y in zip(a,b))
def step(field):
    # Disjoint edges (s_i,e_i). Each site stores (q,p).
    (s,u),(e,v) = field
    return (plus(e,u),s), (plus(s,v),e)
def entropy(c):
    d = sum(c.values())
    return -sum(v/d*log2(v/d) for v in c.values() if v)
def best(rows):
    # Bayes decoding each bit of an available exterior word.
    support = set(z for x,z,w in rows)
    return tuple(F(sum(max(sum(w for x,z,w in rows if z==a and x[j]==b) for b in (0,1))
                       for a in support),sum(w for x,z,w in rows)) for j in (0,1))
def show(t):
    return '/'.join(map(str,t)) if not t else ','.join(map(str,t))

def records(weights):
    num = [0,0]
    fix = [0,0]
    sel = [0,0]
    rows = []
    for x in bits:
        for e,w in zip(bits, weights):
            start = ((x,zero),(zero,e))
            a = step(start)
            b = step(a)
            assert a[0]==(zero,x) and a[1]==(plus(x,e),zero)
            assert b[1][0]==zero
            assert step(b)==(start[1],start[0])
            rows.append((x,a[1],w))
            for j in (0,1):
                num[j] += w*(a[1][0][j]==x[j])
                sel[j] += w*(a[1][0][j]==x[j] and e==zero)
                out = b[1][0][0] ^ j
                fix[j] += w*(out==x[j])
    den = 4*sum(weights)
    opt = best(rows)
    raw = tuple(F(v,den) for v in num)
    fixed = tuple(F(v,den) for v in fix)
    assert fixed==(F(1,2),)*2
    # Joint spectrum with four exterior positions, first and first three quarters.
    wts = sorted(list(weights)*4, reverse=True)
    bound = F(sum(wts[:4])+sum(wts[:12]),den)
    assert sum(opt)<=bound
    assert min(sel)==max(sel)==4*weights[0]
    print('weights',*weights,'raw', show(raw),'Bayes',show(opt),'capSum',bound,
          'fixed',show(fixed),'mask00 counted',show(tuple(F(v,den) for v in sel)),
          'cond 1,1')
    return raw,opt,bound

print('TWO EDGES. Per row: 16 joint starts, 2 requests. Conditional mask test is analytic selection.')
for w in sorted(set(permutations((8,5,5,2))))+[(5,5,5,5)]:
    r,o,u = records(w)
    if w==(8,5,5,2):
        assert r==o==(F(13,20),)*2 and sum(o)==u
    if w==(8,2,5,5):
        assert r==o==(F(1,2),F(13,20)) and sum(o)<u
print('common b for permutations',2-entropy(Counter({0:8,1:5,2:5,3:2})))

# The same full exterior at tick 1 can give different exteriors at tick 3.
for x in [(0,0),(1,0)]:
    a = step(((x,zero),(zero,x)))
    c = step(step(a))
    assert a[1]==(zero,zero) and c[1][0]==x
    print('history',x,'exterior ticks 1,3',a[1],c[1])

# Four uniform full source bits and four independent full exterior bits.
# Three reciprocal ticks exactly swap. Compare restoration of the law and pointwise.
ts = Counter()
ps = Counter()
same = 0
for x,u,e,v in product(bits,repeat=4):
    start = ((x,u),(e,v))
    c = step(step(step(start)))
    assert c==(start[1],start[0])
    ts[c[0]] += 1
    ps[(u,x)] += 1   # three isolated ticks
    same += c[0]==(u,x)
assert ts==ps and same==16
print('SWAP 256 starts, equal source marginals, pointwise match',same,'record bits 1,1')

# Transparent but originally correlated.
for f in [lambda x:x, lambda x:(x[1],x[0]^x[1])]:
    previous = [f(x) for x in bits]
    assert set(previous)==set(bits)
    rec = [(x,step(((x,zero),(zero,f(x))))[1],1) for x in bits]
    print('CORRELATED',previous,'Bayes',show(best(rec)))

# Reference is two additional isolated sites. It starts (q,p)=(0,e), then (e,0).
full,drop = [],[]
for x,e in product(bits,repeat=2):
    a = step(((x,zero),(zero,e)))
    full.append((x,(a[1],(e,zero)),1))
    drop.append((x,a[1],1))
assert best(full)==(1,1) and best(drop)==(F(1,2),)*2
print('REFERENCE: 16 launches, full',show(best(full)),'drop',show(best(drop)))

# Periodic 12-cube, row coordinates ordered x,y,z. Two offsets six cells apart.
L=12
def site(a,b,c):
    return ((a%L)*L+b%L)*L+c%L
shifts = [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
nb = [[site(a+i,b+j,c+k) for i,j,k in shifts]
      for a,b,c in product(range(L),repeat=3)]
sids = [site(i,0,0) for i in (0,6)]
eids = [site(i,0,0) for i in (1,7)]
def advance(q,p,M):
    if M==8:
        return [((sum(q[j] for j in ns)+1)//3 - v)%8 for ns,v in zip(nb,p)]
    return [(sum(q[j] for j in ns)-v)%2 for ns,v in zip(nb,p)]
for M in [2,8]:
    base = 3%M
    observations = []
    for x,e in product(bits,repeat=2):
        q=[base]*len(nb)
        p=q.copy()
        for i in range(2):
            q[sids[i]]=(base+x[i])%M
            p[eids[i]]=(base+e[i])%M
        u=advance(q,p,M)
        v=advance(u,q,M)
        assert all(u[i]==base for i in sids)
        if M==8:
            assert all(u[i]==(base-e[k])%M for k,i in enumerate(eids))
        else:
            assert all(u[i]==(base+x[k]+e[k])%M for k,i in enumerate(eids))
        for j in (0,1):
            out=(v[eids[0]]+j)%M
            assert out==(base+j)%M
            observations.append((x,e,j,out))
    assert len(observations)==32
    for weights in ((8,5,5,2),(8,2,5,5),(5,5,5,5)):
        got = [0,0]
        for x,e,j,out in observations:
            got[j]+=weights[bits.index(e)]*(out==(base+x[j])%M)
        assert got==[40,40]
        print('CUBE',M,'weights',weights,'tick2 hits',got,'of 80 each')
