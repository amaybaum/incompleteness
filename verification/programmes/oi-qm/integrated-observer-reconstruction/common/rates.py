"""Finite checks for the block rate note. No apparatus synthesis assumed."""
from fractions import Fraction as F
from math import comb
import json

def excess(hist,n,K):
    threshold=F(K,4**n)
    return sum(count*max(0,q-threshold) for q,count in hist)

def histograms(n):
    # weight per mask and number of such masks
    p=F(3,20)
    return ([(p**k*(1-p)**(n-k),comb(n,k)) for k in range(n+1)],
            [(1-p,1),(p,1),(F(0),2**n-2)])

def checks():
    ncheck=nexact=0
    # Represent a tape by its two n-bit strings. A common mask flips both.
    for n in range(1,6):
        d=2**n
        weights=[F(3,20)**j.bit_count()*F(17,20)**(n-j.bit_count()) for j in range(d)]
        assert sum(weights)==1
        assert all(len({((x^m),(y^m)) for x in range(d) for y in range(d)})==d*d for m in range(d))
        for K in range(d*d+1):
            assert excess(histograms(n)[0],n,K)==sum(max(0,p-F(K,d*d)) for p in weights)
            ncheck+=1
        for K in [d,2*d,d*d]:
            # Independent uniform public masks. Select the first accepted
            # candidate, or index zero if all fail. The receiver has parity.
            M=K//d
            for scale in (1,F(d,2),d):
                clipped=[min(p,F(scale,d)) for p in weights]
                mass=sum(clipped)
                fail=(1-mass/scale)**M
                # Law of element 0 given failure, multiplied by failure probability.
                law=[(1-fail)*c/mass+(F(1,d)-c/scale)*(1-mass/scale)**(M-1)
                     for c in clipped]
                assert min(law)>=0 and sum(law)==1
                tv=sum(abs(p-q) for p,q in zip(weights,law))/2
                assert excess(histograms(n)[0],n,K)<=tv<=1-mass+fail
                nexact+=1
    table=[]
    for n in [1,2,10,20,50,100]:
        iid,reused=histograms(n)
        raw=[excess(h,n,2**n) for h in [iid,reused]]
        table.append([n]+[str(p) for p in raw])
        assert all(F(0)<=q<1 for q in raw)
        if n>=3:
            assert raw[1]==1-F(2,2**n)
    return dict(cap_tests=ncheck,proposal_laws=nexact,columns=['n','iid','one_global_flip'],cost=table)

if __name__=='__main__':
    print(json.dumps(checks(),sort_keys=True,indent=2))
