"""Verification for OI-emergence. Python 3.10+, NumPy, assertions enabled."""
from itertools import product,permutations,combinations
from fractions import Fraction as Fr
from collections import Counter
import numpy as np

# word = x + 2*q, q codes D (0), R (1), written zero (2), written one (3)
def g(a,ns):
    x=a%2
    q=a//2
    y=x^(q==3)
    for b in ns: y^=b%2
    if any(b>=2 for b in ns): return y
    if q==0: r=int(x and not any(ns))
    elif q==1: r=2+x
    else: r=1
    return int(y)+2*r

def vec(a,nx,clear):
    x=a&1
    q=a>>1
    outx=x^(q==3)^np.bitwise_xor.reduce(nx,axis=0)
    m=np.where(q==0,x&~np.any(nx,axis=0),np.where(q==1,2+x,1))
    return (outx+2*clear*m).astype(np.uint8)

def inputs(a):
    return np.stack([np.roll(a,s,axis=k) for k in range(3) for s in (-1,1)])
def G(a):
    n=inputs(a)
    return vec(a,n&1,(n<2).all(axis=0))

def basic():
    # All local inputs. Compare scalar and vectorized code.
    n=8**6
    v=np.arange(n)
    N=np.array([v//8**i%8 for i in range(6)],np.uint8)
    for u in range(8):
        y=vec(np.full(n,u,np.uint8),N&1,(N<2).all(axis=0))
        z=np.fromiter((g(u,w) for w in product(range(8),repeat=6)),np.uint8)
        assert np.array_equal(z,y)
        assert np.all(y[np.any(N>=2,axis=0)]<2)
        # If a neighbor has nonzero q, output is D. New actives from
        # D require all neighbors' field bits zero and own bit one.
        if u<2: assert np.array_equal(y>=2,(u==1)&(N==0).all(axis=0))
    for x in (0,1):
        for w in product(range(2),repeat=6):
            assert g(x+2,w)//2==2+x
            assert g(x+4,w)^g(x+6,w)==1
    print('Local cases:',8*n,'and 128 matched feedback comparisons')
    for k in (3,7):
        for a in range(8):
            for f in combinations(range(k),k//2):
                for faults in product(range(8),repeat=k//2):
                    w=[a]*k
                    for p,b in zip(f,faults):w[p]=b
                    assert sum((sum((x>>j)&1 for x in w)>k//2)<<j for j in range(3))==a
    print('All substitutions on 3 of 7 copies and 1 of 3 copies preserve triple')
    # Critical failure for four changes
    assert sum([0]*3+[1]*4)>3

def times():
    M=np.zeros((2,2),int)
    for i in (0,1):
        for s in product(range(2),repeat=6):
            u=g(i,s)
            if u<2: M[i,u]+=1
    assert M.tolist()==[[32,32],[32,31]]
    assert np.array_equal((64*np.eye(2,dtype=int)-M) @ np.array([130,128]),[64,64])
    print('Substochastic counts /64:',M.tolist(),'E time upper bounds 130,128')
    # exact enumeration for first two transitions when starting dormant.
    # 1 centre + 6 neighbours + 18 distance-two sites. Six axial bits
    # fill the six next neighbor values bijectively given the 12 diagonal bits.
    born=covered=0
    for x in (0,1):
        for w in product(range(2),repeat=6):
            a=g(x,w)
            for diag in range(1<<12):
                mask=0
                for k,(i,j) in enumerate(( (i,j) for i,j in combinations(range(6),2) if i//2!=j//2 )):
                    if (diag>>k)&1:mask|=1<<i|1<<j
                blocked=sum(b and x==0 and not (mask>>k)&1 for k,b in enumerate(w))
                # If x=0, each eligible neighbor activates when its outer bit is zero.
                covered+=64 if a>=2 else 64-(1<<(6-blocked))
                # x=1 or w parity odd: centre x at tick 1 must be one.
                # Only axial word forcing all next neighbors low contributes.
                # neighbor with w_i=1, x=0 and no incident set diagonal
                # then needs its axial bit 1, hence cannot activate.
                if a==1: born+=1
    print('All 2^25 initial field patches. Served by tick 1:',Fr(covered,2**25),'centre born at tick 2:',Fr(born,2**25))
    assert Fr(born,2**25)==Fr(63,8192)

def sims():
    r=np.random.default_rng(20261228)
    for mode in ['dormant','full']:
        a=r.integers(0,2 if mode=='dormant' else 8,(48,48,48),dtype=np.uint8)
        print('48^3 periodic',mode,'tick, active, served, total sites',a.size)
        for t in range(513):
            b=a>=2
            nb=inputs(b).any(axis=0)
            if t>0:
                assert not (b&nb).any()
                if t>1: assert not (old&~b).any()
            if t in [0,1,2,16,64,128,256,512]:
                print(t,int(b.sum()),int((b|nb).sum()))
            old=b
            a=G(a)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions required')
    basic()
    times()
    sims()
