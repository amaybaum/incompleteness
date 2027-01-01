"""Exact finite controls for schedule packing, convex caps and source-assisted recovery."""
from fractions import Fraction as F
from itertools import product
from math import comb
import json

def partial(w,k):
    # Sum of k greatest masses, linear interpolation.
    v=sorted(w,reverse=True)+[0]
    i=int(k)
    return F(sum(v[:i])+(k-i)*v[i],sum(w))

def masks(n,alpha):
    m=2*n
    M=1<<m
    N=M*alpha
    order=sorted(range(M),key=int.bit_count)
    results=[]
    for name,dens in [('flat',[1]*N),('seed',[1]+[0]*(N-1)),('slope',list(range(N,0,-1)))]:
        bound=[partial(dens,sum(comb(m,i) for i in range(h+1))) for h in range(m)]
        for reverse in [False,True]:
            w=dens[::-1] if reverse else dens
            hist=[0]*(m+1)
            for d in range(M):
                for i,mass in enumerate(w):
                    # E consists of sector and a tape of masks. Acquire by XOR on each pair.
                    # A reversible readout can swap the literal reply slot with
                    # the requested coded projection, then undo it before the next load.
                    z=d^order[i%M]
                    good=i<M
                    hits=sum(good and ((z>>k)&1)==((d>>k)&1) for k in range(m))
                    hist[m-hits]+=mass
            rates=[F(sum(hist[:h+1]),sum(hist)) for h in range(m)]
            assert sum(rates)<=sum(bound)
            if not reverse:assert rates==bound
            results.append([n,alpha,name,reverse,str(sum(rates)/m),str(sum(bound)/m)])
    return results
def witness():
    # q=8, uniformly distributed stock. Responses to independent questions
    # are the first or second independent uniform digit. Actual choice can be a SWAP.
    total=one=both=0
    for a,b,x,y in product(range(8),range(8),range(2),range(2)):
        one+=int(a==x or b==y)
        both+=int(a==x and b==y)
        total+=1
    assert F(one,total)==F(15,64)>F(3,16) and F(one+both,total)==F(1,4)
    return [one,both,total]
def recovery():
    # Bit-packed reciprocal edges, actual state ordered source0,ext0,source1,ext1.
    def advance(word):
        u=word&15
        return 16*u+(((u&5)*2+(u&10)//2)^(word>>4))
    success=[0,0]
    reset=[0,0]
    for x,y,j in product(range(2),repeat=3):
        w=x+4*y
        for k in range(1,13):
            w=advance(w)
            if k==1:w^=j*2
            if k==7:
                assert w//16==x+4*y and w%16==2*(x^j)+8*y
                success[j]+=int(((w>>1)&1)==(x,y)[j])
                alt=w
                w^=2*j
            elif k>7:alt=advance(alt)
        for i,out in enumerate([alt,w]):reset[i]+=int(out==x+4*y)
    assert success==[4,2] and reset==[4,8]
    return [success,reset]
if __name__=='__main__':
    print(json.dumps(dict(records=[row for n,q in product(range(1,4),(1,4)) for row in masks(n,q)],
                          layers=witness(),recovery=recovery()),indent=1))
