"""Bit-parallel full enumeration on the two-slice representation of K.
Construct the primitive -1 slice and evaluate each intervention forwards.
No grouping of affected sites or independence between affected events is needed.
"""
from itertools import product
from collections import Counter
from fractions import Fraction

O=0,0,0
I=1,0,0
J=0,1,0
K=0,0,1
P=2,0,0
axes=(I,J,K)
def scale(n,p): return tuple(n*x for x in p)
def around(p):
    return {tuple(x+s*y for x,y in zip(p,a)) for a in axes for s in (-1,1)}
def expand(X): return set(X).union(*(around(p) for p in X))
ball1=expand({O})
ball2=expand(ball1)
ball3=expand(ball2)
assert [len(b) for b in [ball1,ball2,ball3]]==[7,25,63]
region=set(product(range(-1,3),repeat=3))-{O}|{(3,0,0)}
assert len(region)==64
count=1<<17
M=(1<<count)-1
# Group of assignments for which input j=1, an alternating run mask.
def column(j):
    start=1<<j
    return M//((1<<start)+1) << start
vectors=[column(i) for i in range(17)]
def gate(inputs):
    # Gate on bits in parallel. Sort to determine which assignments have
    # at least two high neighbours and which have at least five.
    v=list(inputs)
    assert len(v)==6
    for k in range(6,1,-1):
        for i in range(k-1):
            v[i],v[i+1]=v[i]|v[i+1],v[i]&v[i+1]
    return v[1]&~v[4]
def step(prev,now,targets):
    return {p:prev[p]^gate(now[q] for q in around(p)) for p in targets}
def count1(x): return x.bit_count()
def flip(start,*ps): return {p:start[p]^(M if p in ps else 0) for p in start}

print('Trigger cases from full unfiltered two-layer cut, 256 possibilities')
c=Counter()
for r,*other,o,y in product(range(2),repeat=8):
    x=o^int(2<=r+sum(other)<=4)
    e="quiet" if not r else ("effective" if sum(other) in (1,4) else "ineffective")
    c[e,x,y]+=1
assert sorted(c.values())==[10]*4+[22]*4+[32]*4
print(sorted(c.items()))

for x,y in product(range(2),repeat=2):
    cur={scale(-1,a):M for a in axes}
    cur.update({O:x*M,I:y*M,J:M,K:0,P:M})
    cur.update({p:0 for p in around(I)-{O,P}})
    nxt={p:0 for p in around(O)}
    nxt.update({scale(2,a):(M if a==I else 0) for a in axes})
    nxt.update({p:M if sum(p)==-2 else 0 for p in ball2 if p.count(0)==1})
    assert len(cur)==12 and len(nxt)==21
    assert set(cur)-{O}<=region and set(nxt)<=region
    assert set(cur)|set(nxt)-{O}<=region|{O}
    free1=sorted(ball2-set(nxt))
    parents=set().union(*(around(p) for p in around(I)))
    free0=sorted(parents-set(cur))
    assert len(free0)==13 and len(free1)==4
    if x==y==0: print("0 free",free0,"1 free",free1)
    cur.update(dict(zip(free0,vectors[:13])))
    nxt.update(dict(zip(free1,vectors[13:])))
    # The remaining initial bits at 0 cannot affect which [1] nodes change.
    # Recheck both exterior choices while recomputing the inverse [-1].
    for fill in (M,0):
        z={p:cur.get(p,fill) for p in ball3}
        minus=step(nxt,z,ball2)
        assert minus[I]==x*M
        def rerun(m,z):
            a=step(m,z,ball2)
            b=step(z,a,ball1)
            c=step(a,b,{O})
            return a,b,c
        a,b,c=rerun(minus,z)
        assert a==nxt and b[O]==x*M and c[O]==y*M
        for alters in ((I,),(I,J)):
            a2,b2,c2=rerun(flip(minus,*alters),z)
            assert a2[I]==M and c2==c
            assert (b2[O]^b[O])==(M if len(alters)==2 else 0)
        a2,b2,c2=rerun(minus,flip(z,I))
        assert (a2[O]^a[O])==M and b2[O]==b[O]
        same1=M
        for p in ball2-{O}: same1 &= ~(a2[p]^a[p])
        same2=M
        for p in around(O): same2 &= ~(b2[p]^b[p])
        delta=c2[O]^c[O]
        assert not (same1&~same2 or same1&~delta)
        a3,b3,c3=rerun(flip(minus,O),flip(z,I))
        assert (c3[O]^c[O])&same1==same1 and a3[O]==a[O]
        assert all((b3[p]^b[p])&same1==(same1 if p==I else 0) for p in around(O))
        freq=(count-count1(delta),count1(delta&~same2),count1(delta&same2))
        print('word',x,y,'fill',int(bool(fill)), 'same [1] except O', Fraction(count1(same1),count),
              'Y unchanged, Y changes via changed/same [2]',freq,'Y change',Fraction(count1(delta),count))
        assert freq==[(73526,16974,40572),(58674,31826,40572)][y]
        assert count1(same1)==1253*16
# Per-word ledger, common x,y. Each trial enters one of four cases.
u,v=Fraction(1,2**12),Fraction(1,2**21)
h=Fraction(1,2)
cells=[u*v,u*(h-v),(h-u)*v,(h-u)*(h-v)]
assert sum(cells)==h*h
print("Unconditional per word, joint, A only, B only, neither",*cells)
print("Minimum A,B role rates versus one parity class",1/v,1/u)
