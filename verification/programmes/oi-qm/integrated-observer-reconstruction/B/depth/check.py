"""Exact integer tests of clipped entropy, pooled scores, profiles and inverse.
Python 3. No random sampling. Held scope is explicit in control()."""
from itertools import product, permutations
from math import prod, comb
import json

def factor(N,h):
    if 2*h<=N: return N**N
    return (2*h)**h*(2*(N-h))**(N-h)

def verify(weights,n,run,slots):
    m=2*n
    Q=2**n
    C=(2**m)*Q
    N=sum(weights)*C
    hits=[0]*m
    asked=[0]*m
    seen=set()
    counts=[0]*(n+1)
    for d,r,s in product(product(range(2),repeat=m),product(range(2),repeat=n),range(len(weights))):
        t,values=run(d,r,s)
        assert 0<=t<slots and len(values)==m
        code=(t,r,tuple(x^(v or 0) for x,v in zip(d,values)))
        assert code not in seen
        seen.add(code)
        k=0
        for a,(x,v) in enumerate(zip(d,values)):
            if v==x:
                hits[a]+=weights[s]
                if r[a//2]==a%2:
                    asked[a]+=weights[s]
                    k+=1
        counts[k]+=weights[s]
    assert [2*u for u in asked]==hits
    left=sum(weights)**N*prod(factor(N,h) for h in hits)
    right=(N**m*slots)**N*prod(w**w for w in weights)**C
    assert left<=right
    h=sum(hits)//m
    assert sum(weights)**N*factor(N,h)**m<=right
    # Strong tail with stock selected before the apparatus receives trial data.
    for k in range(n+1):
        # integer number of top joint launches
        t=slots*Q*2**n*sum(comb(n,j) for j in range(n-k+1))
        assert sum(counts[k:])<=sum(w*max(0,min(C,t-i*C))
            for i,w in enumerate(sorted(weights,reverse=True)))
    return left==right,counts

def control():
    # 2-state machines, all 16 data toggles and four conditional keep maps.
    # Eight reply conventions intentionally include missing codes.
    replies=[(0,1),(1,0),(0,0),(1,1),(None,0),(1,None),(None,None),(None,1)]
    tally=tight=0
    for ac,kp,out,weights in product(product(range(2),repeat=4),
            product(range(2),repeat=2),replies,[[1,1],[1,3],[4,1]]):
        def small(d,r,s):
            v=[]
            for i,q in enumerate(r):
                s^=ac[2*d[2*i]+d[2*i+1]]
                v.extend([out[s],out[s^1]])
                s^=kp[q]
            return s,v
        eq,_=verify(weights,2,small,2)
        tally+=1
        tight+=int(eq)
    masks=[]
    def tape(d,r,s):
        t=s
        v=[]
        for i,a in enumerate(d):
            t^=a<<i
            v.append((t>>i)&1)
        return t,v
    for w in [[1]*16,[1],[prod(3 if ((s>>i)&1)==0 else 1 for i in range(4)) for s in range(16)]]:
        eq,counts=verify(w,2,tape,16)
        assert eq
        masks.append(counts)
    assert masks[0]==[256,512,256] and masks[1]==[0,0,64]
    assert masks[2]==[1024,6144,9216]
    # The actual output is perfect but uncomputed on a second access.
    def reread(d,r,s):
        return s,d
    try:
        verify([1],1,reread,1)
    except AssertionError:
        assert len({(0,r,(0,0)) for d,r in product(range(4),range(2))})==2
    else:
        raise AssertionError("source replay missing")
    return dict(two_round_cases=tally,tight=tight,mask_actual_histograms=masks,
                reread_distinct_codes=2,reread_launches=8)

if __name__=='__main__':
    print(json.dumps(control(),sort_keys=True))
