"""Exact tests of installed parity access and pre-cut error distributions."""
from fractions import Fraction as F
from itertools import product
from math import prod,comb
import numpy as np
import json
from bench import station,tick,ROWS,BIT
from frontier import scripts,sumto,tv

def geometry():
    r,u,v,b0,b1=np.array(ROWS,dtype=np.int16).T
    cases=0
    for y,individual in product(BIT,repeat=2):
        a=np.full((len(r),4,4,256),3,dtype=np.int16)
        b=a.copy()
        for t in range(-52,5):
            station(b,0,t+48,r,r,1)
            station(b,0,t,u,v,1)
            station(b,128,t,b0,b1,1-2*y)
            if t==0:
                # Reverse at (-1,1,2) or set all four stripe amplitudes to -1.
                for j,w in ([(1,2)] if individual else product(range(4),(-4,2))):
                    b[:,-j,j,w]=(b[:,-j,j,w]-2*(-1)**j)%8
            if t==4:
                assert np.array_equal(b[:,0,0,16],4-r)
                assert np.array_equal(b[:,0,0,128],4-(b0 if y==0 else b1))
                assert np.array_equal(b[:,0,0,0],5-u-v)
                cases+=len(u)
            a,b=b,tick(a,b)
    return cases

def counts():
    tot=0
    for n in range(1,25):
        for i,j,k in product(range(n+1),repeat=3):
            b=n-i-j-k
            if b<0:continue
            p=i+b
            q=j+b
            d=i+j
            assert p+q-d==2*b
            # Product version of H(AB) <= H(A)+H(B)
            assert prod(z**z for z in [i,j,k,b])*n**n>=prod(z**z for z in [p,n-p,q,n-q])
            tot+=1
    assert tot==comb(28,4)-1
    return tot

def witness():
    for n in range(9):
        t=F(n,8)
        dist,u,v=scripts(t)
        flag=[sum(p for (r,i,j,k,l),p in law.items() if i!=j) for law in dist]
        assert flag[1]-flag[0]==F(4,25)*t
        assert tv(*[sumto(row,lambda r,i,j,k,l:(r,i+j)) for row in dist])==F(4,25)*t
    p=F(17,20)
    assert 3*p*p-2*p**3-p==F(357,4000)
    return 9

if __name__=='__main__':
    print(json.dumps(dict(trit_cases=geometry(),profiles=counts(),tight_frontier=witness()),sort_keys=True))
