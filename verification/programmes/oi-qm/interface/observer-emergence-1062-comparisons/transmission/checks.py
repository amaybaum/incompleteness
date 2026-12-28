"""Exact checks for the observation and transmission note. Python 3.10+, no packages."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product, combinations, permutations
from math import comb
import random

def words(k,q=2):
    return product(range(q),repeat=k)

def B(x):
    a,b,c=x
    return (int(a+b+c>=2),int(a+b+1-c>=2),int(a+1-b+c>=2))

def gate(w):
    v,h=w[:2]
    r,b,c=B(w[2:5])
    s,e,f=B(w[5:])
    y,u,z=B((v,h,r^s))
    return (y,1-u,z^s,b,c,s,e,f)

def unstep(o):
    y,h,w,b,c,s,e,f=o
    v,j,x=B((y,1-h,w^s))
    return (v,j)+B((x^s,b,c))+B((s,e,f))

def gatecheck():
    assert all(B(B(x))==x for x in words(3))
    W=list(words(8))
    assert all(unstep(gate(w))==w for w in W)
    print("Bijective gate: all 256 cases")
    # Sensitivity fraction over complete input words for each input-output pair.
    hist=Counter()
    for i in range(8):
        for j in range(8):
            n=sum(gate(w)[j]!=gate(w[:i]+(1-w[i],)+w[i+1:])[j] for w in W)
            hist[Fraction(n,256)]+=1
    assert hist=={Fraction(0):25,Fraction(1,4):18,Fraction(1,2):21}, hist
    print("Sensitivities (of 64 input-output pairs):",sorted(hist.items()))
    for v,h in words(2):
        for u in words(6):
            y,k,*_=gate((v,h)+u)
            x=B(u[:3])[0]^B(u[3:])[0]
            assert (y,k)==((v,1-v) if v==h else (x,x))
    for triple in words(3):
        for v in (0,1):
            for first in (True,False):
                sub=[gate((v,1-v)+(triple+u if first else u+triple))[0] for u in words(3)]
                assert sum(sub)==4
    print("All half-inputs exactly balanced on capture")
    # All error patterns with one upset per repetition triple
    for a,b in words(2):
        for u in words(6):
            if sum(t!=a for t in u[:3])<=1 and sum(t!=b for t in u[3:])<=1:
                assert gate((1,0)+u)[0]==a^b

def linecheck():
    # Enumerate a whole two-site periodic line, including both stationary memories.
    W=list(words(8))
    outputs=set()
    for a,b in product(W,repeat=2):
        u,v=gate(a),gate(b)
        outputs.add((u[:2]+v[2:],v[:2]+u[2:]))
    assert len(outputs)==65536
    print("Two-site full tick: 65536 distinct images")
    # Two successive arrivals from the two-site upstream triangle
    seq=Counter()
    for a,b in product(W,repeat=2):
        u,v=gate(a),gate(b)
        seq[(v[2:],gate(v[:2]+u[2:])[2:])]+=1
    assert len(seq)==4096 and set(seq.values())=={16}
    print("Freshness: 4096 equally likely 2-arrival words, 16 preimages each")
    hist=Counter()
    for a in W:
        for u in words(6):
            b=gate(a)
            hist[(a[0],b[0],gate(b[:2]+u)[0])]+=1
    assert hist[0,1,0]==0 and Fraction(hist[1,1,0],hist[1,1,0]+hist[1,1,1])==Fraction(1,3)
    print("Visible triples, exact counts:",sorted(hist.items()))

q=5
def F(z):
    t=[(z[i]+z[i+1])%q for i in (0,2,4)]
    for b in t:
        if b and t.count(b)>=2:
            return b
    return sum(z)%q

def rotations():
    for axes in permutations(range(3)):
        for flips in words(3):
            yield tuple(2*axes[i]+(j^flips[i]) for i in range(3) for j in (0,1))

def cubecheck():
    G=list(rotations())
    assert len(set(G))==48
    assert F((0,)*6)==0 and F((1,0,0,0,0,0))==1
    assert F((1,0,1,0,0,0))==1
    for w in words(6,q):
        m=F(w)
        assert all(F(tuple(w[i] for i in perm))==m for perm in G)
    print("Cubic gate: all 15625 neighbourhoods, all 48 signed axis symmetries")
    tests=0
    # Two possible symbols for each adjacent layer. All one-site corruptions.
    for a,b in product((1,2),repeat=2):
        w=(a,b)*3
        for j in range(6):
            for u in range(q):
                if w[j]==u: continue
                assert F(w[:j]+(u,)+w[j+1:])==a+b
                tests+=1
    print("Single-neighbour replacements masked:",tests)
    # Direct command with all other neighbours arbitrary and frame fixed
    for k in range(1,5):
        successful=0
        for S in combinations(range(6),k):
            if k<=3:
                assert any(set(S).isdisjoint({p[i] for i in S}) for p in G)
            sets=defaultdict(set)
            for w in words(6,q): sets[tuple(w[i] for i in S)].add(F(w))
            distinct=set(map(frozenset,sets.values()))
            ok=any(A.isdisjoint(B) for A,B in combinations(distinct,2))
            successful+=int(ok)
        print("Controlling",k,"sites: winning shapes",successful,"of",comb(6,k))
        if k<=3: assert not successful
        else: assert successful==3
    for m in range(1,5):
        assert {F((m,0,m,0,x,y)) for x,y in words(2,q)}=={m}

def tubecheck():
    # Coordinates are layer n and transverse label r modulo 7.
    # Every signed step has the indicated displacement in both coordinates.
    rng=random.Random(28122026)
    N=101
    s=[rng.choice((1,2)) for i in range(N)]
    def wave(t):return [[s[(n-t)%N] for r in range(7)] for n in range(N)]
    def nbrs(z,n,r):
        return tuple(z[(n+sg)%N][(r+sg*d)%7] for d in (1,2,3) for sg in (1,-1))
    def step(a,b):
        return [[(F(nbrs(b,n,r))-a[n][r])%q for r in range(7)] for n in range(N)]
    for mode in ('autonomous','overwritten'):
        a,b=wave(-1),wave(0)
        for n in range(N):
            a[n][0]=rng.randrange(q)
            b[n][0]=rng.randrange(q)
        for t in range(1,121):
            y=step(a,b)
            assert step(y,b)==a
            if mode=='overwritten':
                for row in y:row[0]=rng.randrange(q)
            assert all(row[1:]==[s[(n-t)%N]]*6 for n,row in enumerate(y))
            a,b=b,y
        print("Tube with",mode,"faults: 120 steps, 606 healthy symbols each, inverse checked before overwrites")
    # Two bad values affect different opposite pairs at a receiver
    assert F((2,1,2,1,1,1))==3 and F((1,)*6)==2

def channels():
    rows=[]
    for t in range(5):
        full=Counter(F((t,0)+w) for w in words(4,5))
        row=tuple(full[j]//25 for j in range(5))
        assert all(full[j]==25*row[j] for j in range(5))
        rows.append(row)
    assert rows==[(5,5,5,5,5),(2,12,3,5,3),(2,5,12,3,3),
                  (2,3,3,12,5),(2,3,5,3,12)]
    print("Opposite controlled pair, counts out of 25:",rows)
    def success(a,b):return Fraction(sum(max(x,y) for x,y in zip(a,b)),50)
    best=max(success(a,b) for a,b in combinations(rows,2))
    assert best==success(rows[1],rows[4])==Fraction(18,25)
    print("Best one-shot success:",best)
    for a in range(5):
        assert Counter(F((a,)+w) for w in words(5,5))==Counter(F((0,)+w) for w in words(5,5))
        for b in range(5):
            assert Counter(F((a,w[0],b)+w[1:]) for w in words(4,5))==Counter(F((0,w[0],0)+w[1:]) for w in words(4,5))
    counts=Counter(F(w) for w in words(6,5))
    assert [counts[i] for i in range(5)]==[125*13]+[125*28]*4
    print("Independent uniform neighbours, counts out of 15625:",sorted(counts.items()))
    # For inputs 1 and 4, symbols 1/4 add +/- log(4), 3/2 add +/- log(5/3).
    # Under the two hypotheses the signed counts are reflected.
    d={(0,0):1}
    for n in range(1,26):
        new=Counter()
        for (i,j),m in d.items():
            for (u,v),c in zip([(0,0),(1,0),(0,-1),(0,1),(-1,0)],rows[1]):
                new[(i+u,j+v)]+=c*m
        d=new
        assert sum(d.values())==25**n
        z=Fraction(sum(max(v,d[-i,-j]) for (i,j),v in d.items()),2*25**n)
        if n<=5:
            import math
            assert z==Fraction(sum(max(math.prod(rows[t][x] for x in w) for t in (1,4)) for w in words(n,5)),2*25**n)
        if n in (1,3,5,10,25):print("Repeated opposite pair 1/4",n,"success",z,float(z))

def fourcheck():
    def G(w):return (2*sum(v//2 for v in w)+int(sum(v%2 for v in w)==1))%4
    assert G((0,)*6)==0 and G((1,)+(0,)*5)==1
    assert G((1,1,0,0,0,0))==G((1,1,1,0,0,0))==0
    cnt=Counter()
    for w in words(6,4):
        u=G(w)
        for i in range(6):
            def delta(k):
                return (G(w[:i]+((w[i]+k)%4,)+w[i+1:])-u)%4
            cnt[delta(1)]+=1
            assert delta(2)==2
        for p in range(4):
            y=(u-p)%4
            assert (u-y)%4==p
            g=int(sum(v%2 for v in w)==1)
            assert y%2==((p%2)^g)
            assert y//2==((sum(v//2 for v in w)+p//2+(p%2>g))%2)
    print("Four-symbol rule, unit increment response:",sorted(cnt.items()))
    assert cnt[0]>0
    assert sum(G(w)%2 for w in words(6))==6
    # Store odd path counts as coefficient supports over F2, from time 0.
    prev=set()
    cur={(0,0,0)}
    for t in range(1,21):
        nxt=prev.copy()
        for x in cur:
            for d in range(3):
                for a in (-1,1):
                    y=x[:d]+(x[d]+a,)+x[d+1:]
                    nxt.symmetric_difference_update({y})
        assert (t,0,0) in nxt
        assert all(sum(map(abs,x))<=t for x in nxt)
        prev,cur=cur,nxt
    print("High-bit advancing coefficient present through tick 20")

if __name__=='__main__':
    assert __debug__, "Run with assertions enabled"
    gatecheck()
    linecheck()
    cubecheck()
    tubecheck()
    channels()
    fourcheck()
    print("All checks passed.")
