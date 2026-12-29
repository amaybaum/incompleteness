#!/usr/bin/env python3
"""Non-author finite controls on E. Exact checks, decimal output for reading."""
from itertools import product, combinations
from fractions import Fraction as F
from math import gcd, comb, ceil
from collections import Counter


def partitions(n,atleast=1):
    if n==0:
        yield ()
    for first in range(atleast,n+1):
        for tail in partitions(n-first,first):
            yield (first,)+tail

def game():
    # Encode truth tables on 8 inputs as 256-bit masks. Full optimization
    # over all smaller groups, then best response pointwise for largest.
    n=8
    inputs=list(product([0,1],repeat=n))
    neg=0
    for i,x in enumerate(inputs):
        parity=sum(a*b for a,b in combinations(x,2))%2
        neg |= parity<<i
        w=sum(x)
        assert parity==(w//2)%2
        # Inner product of (1+i)/sqrt(2) with i^w after product X/Y action.
        real,imag=((1,0),(0,1),(-1,0),(0,-1))[w%4]
        assert real+imag==1-2*parity
    def fibers(start,l):
        res=[0]*(1<<l)
        for i in range(256):
            res[(i>>start)%len(res)] |= 1<<i
        return res
    wins=[]
    for sizes in partitions(n):
        start=0
        masks={0}
        for size in sizes[:-1]:
            # All subsets of this group's setting fibers form its response mask.
            for f in fibers(start,size):
                masks |= {m^f for m in masks}
            start+=size
        last=fibers(start,sizes[-1])
        count=last[0].bit_count()
        best=max(sum(max((d&f).bit_count(),count-(d&f).bit_count()) for f in last)
                 for d in (neg^m for m in masks))
        assert best==128+(128>>(len(sizes)//2))
        wins.append(best)
        print("group sizes",sizes,"unrestricted wins",best)
    assert len(wins)==22
    # A setting-independent marginal flag can still select losses.
    # The uniform latent CHSH loss location gives a loss rate of 1/4 for
    # every parity pair. Flag 8/100 of those losses, repair exactly those.
    for setting in range(4):
        outcomes=[(bad!=setting, bad==setting and toss<8)
                  for bad,toss in product(range(4),range(100))]
        assert F(sum(f for w,f in outcomes),400)==F(2,100)
        assert F(sum(w or f for w,f in outcomes),400)==F(77,100)
    # Visibility threshold eta^8 = 1/sqrt(2).
    assert F(9576,10000)**16 < F(1,2) < F(95761,100000)**16
    assert 299792458*54 < 162*10**8 < 28*10**9

def address():
    # Optimize over every encoder; the best deterministic decoder guesses
    # one label in each occupied cell. Use a nonuniform law as a stress test.
    weights=[7,4,3,2,1]
    best=0
    for enc in product(range(3),repeat=5):
        score=sum(max([weights[j] for j in range(5) if enc[j]==m]+[0])
                  for m in range(3))
        best=max(best,score)
    assert best==14 and F(best,sum(weights))<=3*F(max(weights),sum(weights))
    # Optimize a random-access encoder over separately optimal decoding of
    # the two questions. Different enumeration from fixing two codewords.
    words=list(product([0,1],repeat=2))
    def rac(enc):
        return sum(max(sum(enc[j]==m and x[q]==a for j,x in enumerate(words))
                       for a in [0,1]) for q in [0,1] for m in [0,1])
    assert max(rac(v) for v in product([0,1],repeat=4))==6
    # D=2 Bell pairs dense coding, unnormalized real amplitude vectors.
    states=[(1,0,0,1),(1,0,0,-1),(0,1,1,0),(0,1,-1,0)]
    assert all(sum(a*b for a,b in zip(u,v))==2*(u==v) for u,v in product(states,repeat=2))
    print("Address optimum nonuniform 14/17, random access 6/8, dense pair count 4")

def recovery():
    # With flags, cyclic translated coordinate subspaces use d/gcd(d,D)
    # flags. Count coherently preserved ordered pairs, including diagonal.
    d=16
    for D in range(1,d+1):
        g=gcd(d,D)
        blocks=[{(i+j)%d for j in range(D)} for i in range(0,d,g)]
        frequency=[sum(i in s for s in blocks) for i in range(d)]
        assert set(frequency)=={D//g}
        total=sum(F(sum(i in T and j in T for T in blocks),frequency[0])
                  for i,j in product(range(d),repeat=2))
        with_flag=total/(d*d)
        assert with_flag==F(D,d)
        # Bare realization: use a channel that transmits the first D levels
        # and replaces the rest with |0>. Evaluate Bell overlap by accepted
        # matrix units |i><j| appearing unchanged at the output.
        direct=sum((i<D and j<D) for i,j in product(range(d),repeat=2))
        assert F(direct,d*d)==F(D,d)**2
        if D in (14,15):
            assert len(blocks)==ceil(F(d,d-D))
            print("D",D,"bare",F(direct,d*d),"flagged",with_flag,"using",len(blocks),"flags")
    # Bell pinching via fourfold tensor of the one-qubit sign Gram.
    one=[[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]]
    dot=[[sum(x*y for x,y in zip(a,b)) for b in one] for a in one]
    labels=list(product(range(4),repeat=4))
    for a,b in product(labels,repeat=2):
        value=1
        for i,j in zip(a,b):
            value*=dot[i][j]
        assert value==256*(a==b)
    # Contrasting unpinched 0.25% population error and 5% coherent distance.
    assert F(1,20)**2==F(25,10000)
    print("Bell diagonalization, 65536 tensor Gram pairs OK")

def composition():
    I=((1,0),(0,1))
    X=((0,1),(1,0))
    Z=((1,0),(0,-1))
    def mm(A,B):
        return tuple(tuple(sum(a*b for a,b in zip(row,col)) for col in zip(*B)) for row in A)
    def matplus(A,B,sgn):
        return tuple(tuple(a+sgn*b for a,b in zip(u,v)) for u,v in zip(A,B))
    xz=mm(X,Z)
    for b,(P,Q) in enumerate([(I,xz),(X,Z)]):
        a,c=mm(Q,P),mm(P,Q)
        assert c==xz and a==tuple(tuple((-1)**b*t for t in row) for row in xz)
        for label in [0,1]:
            amp=matplus(a,c,(-1)**label)
            target=tuple(tuple(4*(b==label)*t for t in row) for row in I)
            assert mm(tuple(zip(*amp)),amp)==target
    print("Composition control probability operators 0 and I on all target states")

def precision():
    # Fourier code orthogonality by locating one orthogonal single-qubit
    # factor via the dyadic valuation of label difference.
    for b in range(1,8):
        for x,y in combinations(range(1<<b),2):
            difference=y-x
            low=difference&-difference
            repeat=(1<<(b-1))//low
            assert repeat in [2**j for j in range(b)]
            assert difference*repeat%(1<<b)==1<<(b-1)
    # A channel with no disjoint-support pair can still transmit almost
    # perfectly if "distinguishable" is mistaken for zero-error capacity.
    mat=[[F(95,100)*(j==i)+F(5,1600) for j in range(16)] for i in range(16)]
    assert all(sum(r)==1 and min(r)>0 for r in mat)
    p=sum(mat[j][j] for j in range(16))/16
    assert p>F(95,100)
    print("Dyadic Fourier check to 128 labels. Full-support example success",p)

def sink():
    # Optimize the reset rank bound exactly by brute assignment of the
    # success subspace for three bits and a two-level sink.
    weights=[F(7,80)]*8+[F(3,80)]*8
    optimum=max(sum(weights[i] for i in s) for s in combinations(range(16),2))
    assert optimum==F(2,8)*F(7,10)
    assert F(64,256)==F(1,4)
    print("Mixed sink optimal spectral mass",optimum)

def budget():
    N=25000
    specs={
        "G": (F(3,4),[5,5],19500,F(1707,2000),[5,5,10,8*25//10,5]),
        "M": (F(128,256),[5,15],18750,F(1),[5,24,20]),
        "B": (max(F(225,256),F(14,16)),[5,3,4,4,4],23125,F(1),[20,8*3,5]),
        "C": (F(1,2),[5,10,15],18750,F(1),[5,5,10,10,10,10]),
        "P": (F(8,16),[5,15],18750,F(1),[4,15,10,4,5,10]),
        "R": (F(64,256),[5,5,10,10],15000,F(1),[5,5,10,10,16]),
    }
    assert 2*(2*F(1707,2000)-1)**2<1
    for arm,(clean,extras,cut,perfect,power) in specs.items():
        upper=clean+F(sum(extras),1000)
        lower=perfect-F(sum(power),1000)
        tail_gap=min(F(cut,N)-upper,lower-F(cut,N))
        assert 2*N*tail_gap**2>=20
        print("primary",arm,"ceiling",float(upper),"threshold",cut/N,"floor",float(lower),"exponent >=",float(2*N*tail_gap**2))
    # Alternative upper bound on e^{-x} by splitting into 512 pieces
    # and retaining only cubic terms of the positive series per piece.
    def upper(x):
        h=F(x,512)
        return (1+h+h*h/2+h**3/6)**(-512)
    g=2*100000*(F(1,64)-F(3,1000))**2
    assert upper(g)<F(15,10**15)
    assert upper(20)<F(21,10**10)
    assert 257*upper(36)<F(597,10**16)
    assert 2**256*upper(250)<F(1,10**30)
    risk=15*upper(20)+F(comb(771,5),10**25)+257*upper(36)+2*upper(32)+2**256*upper(250)
    assert risk<F(316,10**10)
    print("Grid exponent",float(g),"grid tail <",float(upper(g)),"family <",float(risk))
    pairs=comb(771-128+1,2)
    miss=pairs*comb(128,8)*F(55,100)**120
    sharp=pairs*sum(comb(128,i)*F(45,100)**i*F(55,100)**(128-i) for i in range(9))
    assert sharp<miss<F(207,10**16)
    print("Autonomous miss upper",float(miss),"conditional binomial alternative",float(sharp))
    # Slot costs rebuilt from individual intervention types.
    series={"G":(8,8),"M":(8,8),"blocked":(8,8),"B":(24,8),"omit":(24,8),
            "dephase":(28,8),"bypass":(16,8),"C":(1,1),"path":(1,1),
            "P":(4,4),"masked":(4,4),"R":(8,8)}
    settings=sum(s for s,r in series.values())*N
    other=sum(r for s,r in series.values())*N
    slots=len(series)*N
    assert (settings,other,slots)==(3350000,1850000,300000)
    slots+=771+257*12000+2*3200000
    other+=771+8*257*12000+2*3200000
    microsec=20*slots+20000000
    slots+=20000000
    settings+=20000000*8
    assert (slots,settings,other,microsec,64*slots)==(29784771,163350000,32922771,215695420,1906225344)
    print("Campaign records",slots,"used settings/masks",settings,"readouts",other,"us",microsec,"bytes",64*slots,"J nominal",microsec*9/1000)

if __name__=="__main__":
    for f in (game,address,recovery,composition,precision,sink,budget):
        f()
