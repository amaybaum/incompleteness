"""The residue condition for an independent decision."""
from itertools import product
import numpy as np
from material import stationary, val, K, expected, dirs
from packet import nbr
from action import allowed

entries=np.array([(4,)+v for v in product(range(8),repeat=5)],dtype=np.int16)


def data(base,t,n):
    # old n at t-1, controlled parents at t
    sites=[K]+[nbr(n,d) for d in dirs if nbr(n,d)!=K]
    controls=[(val(base[t],p)+v[:,None])%8 for p,v in zip(sites,entries.T)]
    def site(q):
        if q in sites:
            return controls[sites.index(q)]
        return val(base[t],q)
    def next_digit(r):
        operands=[nbr(r,d) for d in dirs]
        subtotal=1+sum(site(q) for q in operands if q!=K)
        numerator=subtotal-3*val(base[t-1],r)
        d1=(numerator//3)%8
        d0=((numerator+(7 if K in operands else 0))//3)%8
        return np.stack([d0,d1],axis=-1)
    m=next_digit(n)
    y,z=np.bitwise_or.reduce(1<<m,axis=1).astype(np.int64).T
    if t==29:
        y,z=z,y
    ok=(y&z)==0
    gap=np.zeros(len(entries),dtype=np.int16)
    for label in np.unique(y[ok]*256+z[ok]):
        yes,no=divmod(int(label),256)
        mask=(y==yes)&(z==no)
        gap[mask]=max([0]+[int(s.sum()) for _,s in allowed(yes,no)])
    def onward(r):
        peers=[nbr(r,d) for d in dirs if nbr(r,d)!=n]
        values=[np.broadcast_to(next_digit(q),m.shape) for q in peers]
        other=np.stack(values,axis=1)
        current=site(r)
        delta=(1+other.sum(axis=1)-3*current[:,:,None])%24
        return peers,other,current,delta
    return sites,m,y,z,gap,onward


def scan(base,t,n):
    sites,m,y,z,gap,onward=data(base,t,n)
    info=[]
    for j,p in enumerate(sites[1:]):
        _,_,_,delta=onward(p)
        # Maximal gap bound is exact here when the allowable residues form an arc.
        width=8
        for r in range(8):
            width=np.minimum(width,1+((delta+r)%8).max(axis=(1,2)))
        w=width-gap
        info.append((int(w.min()),int((w<=0).sum())))
    print(t,n,info)


if __name__=='__main__':
    h=stationary()
    for d in (dirs[1],dirs[0],dirs[4],dirs[5]):
        n=nbr(K,d)
        for t in expected:
            scan(h,t,n)
