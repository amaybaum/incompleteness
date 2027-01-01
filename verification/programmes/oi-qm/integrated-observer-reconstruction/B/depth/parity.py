"""Binary nonsignalling probability tables with fixed denominator.
Intervals use actual couplings obtained by ranging the joint ++ cell."""
from itertools import product
import json

def interval(n,a,c,b,u,v):
    # a,c local positive counts. b positive remote count.
    # u,v counts jointly positive for first/second local and remote.
    def sector(size,x,y):
        return [size-x-y+2*t for t in range(max(0,x+y-size),min(x,y)+1)]
    parity={i+j for i,j in product(sector(b,u,v),sector(n-b,a-u,c-v))}
    s=2*n-2*(a+c+2*b)+4*(u+v)
    d=2*(c-a)+4*(u-v)
    assert 2*min(parity)==max(abs(2*(a+c-n)),abs(s))
    assert 2*(n-max(parity))==max(abs(2*(a-c)),abs(d))
    return min(parity),max(parity),abs(s),abs(d)

def grid(n):
    tot=non=sharp=0
    for a,c in product(range(n+1),repeat=2):
        tab=[interval(n,a,c,b,u,v) for b in range(n+1)
            for u in range(max(0,a+b-n),min(a,b)+1)
            for v in range(max(0,c+b-n),min(c,b)+1)]
        for (l,h,s,d),(L,H,S,D) in product(tab,repeat=2):
            diff=max(0,l-H,L-h)
            # continuous interval distance, not minimum over integer couplings
            assert 2*diff==max(0,s+D-2*n,S+d-2*n)
            tot+=1
            non+=int(diff>0)
            sharp+=int(diff==n)
    return dict(denominator=n,tables=tot,positive_gap=non,unit_gap=sharp)
if __name__=='__main__':
    print(json.dumps([grid(n) for n in (2,3,4,5,6,8)],sort_keys=True))
