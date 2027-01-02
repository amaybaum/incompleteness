"""Diagnostic scan on exact backwards cones with open cutouts."""
from itertools import product
from collections import Counter
import numpy as np
from field import val, launch, controls, step, menu

N=8
R=2*N+4
spots=list(product((0,1,-1,2),(0,1,-1,2),range(-N,N+1)))
locations=[p for p in spots if 0 < sum(map(abs,p)) <= N]


def crop(h,p,t):
    i,j,w = p
    return np.roll(h[t][:4],(-i,-j),(1,2))[:,:,:,np.arange(w-R,w+R+1)%128]


def swap(b,c):
    y=b.copy()
    y[:,0,0,R]=c
    return y


def test(h,p,t,wait):
    local=lambda s:crop(h,p,s)
    candidates=[(i,j,w,s) for i,j,w in locations
                if sum(map(abs,(i,j,w))) in (wait,wait+2)
                for s in [1,-1,2,-2,3,-3,4]]
    # Passive control at the first lag.
    candidates+= [(0,0,0,0)] if wait==0 else []
    def expand(s):
        return np.repeat(local(s)[None,...],len(candidates),axis=0)
    a,b=expand(t-wait-1),expand(t-wait)
    for r,(i,j,w,s) in enumerate(candidates):
        b[r,:,i,j,w+R]=(b[r,:,i,j,w+R]+s)%8
    good=(b[:,:,0,0,R]==local(t-wait)[:,0,0,R]).all(axis=1)
    for s in range(t-wait+1,t+1):
        a,b=b,step(a,b)
        good&=(b[:,:,0,0,R]==local(s)[:,0,0,R]).all(axis=1)
    ca=[c for ok,c in zip(good,candidates) if ok]
    out=[]
    alpha=np.unique(local(t)[:,0,0,R])
    assert list(alpha) in ([3,4],[2,3],[2,3,4])
    # Axis order is natural or clamped, substitute, intervention, load, i, j, w.
    shape=(2,len(alpha),len(ca),4,4,4,2*R+1)
    a,b=(np.broadcast_to(x[good],shape).copy() for x in [a,b])
    b[:,:,:,:,0,0,R]=alpha[None,:,None,None]
    for d in range(1,N+1):
        a,b=b,step(a,b)
        b[1,:,:,:,0,0,R]=3
        sites=[q for q in locations if
               (dist:=sum(map(abs,q)))<=d and dist%2==d%2]
        ii,jj,ww=np.array(sites).T
        words=b[...,ii,jj,R+ww]
        masks=np.bitwise_or.reduce(1<<words,axis=3)
        yes=masks[:,alpha==3].squeeze(axis=1)
        no=np.bitwise_or.reduce(masks[:,alpha!=3],axis=1)
        for r,q in np.argwhere((yes[0]&no[0])==0):
            y,n=int(yes[0,r,q]),int(no[0,r,q])
            all_y,all_n=y|int(yes[1,r,q]),n|int(no[1,r,q])
            out.append((int(not(all_y&all_n)),int(y.bit_count()+n.bit_count()==2),
                        wait,ca[r],d,sites[q],y,n,all_y,all_n))
    return len(candidates),len(ca),out


if __name__=='__main__':
    for name,(p,ts) in menu.items():
        h=launch(name,max(ts)+N)
        controls(name,h)
        sets=[]
        for t in ts:
            group=[]
            for delay in range(3):
                if t-delay-1<1:
                    continue
                n,k,hits=test(h,p,t,delay)
                good=[z for z in hits if z[0]]
                binary=[z for z in good if z[1]]
                print(name,t,delay,n,k,len(hits),len(good),len(binary))
                if hits:
                    key=lambda z:(-z[0],-z[1],abs(z[3][-1]),z[4],z[5],z)
                    print(' example',min(hits,key=key))
                group+=hits
            sets.append(group)
        for i in (0,1):
            for keys in [(5,),(4,5),(4,5,6,7),(3,4,5),(2,3,4,5)]:
                get=lambda z:tuple(z[k] for k in keys)
                common=set.intersection(*[{get(z) for z in hits if z[0]>=i} for hits in sets])
                print(name,i,keys,len(common),sorted(common)[:2])
