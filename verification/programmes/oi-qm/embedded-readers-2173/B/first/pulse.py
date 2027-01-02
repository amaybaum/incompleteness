"""Outgoing K meets a late signed copy of the one-channel ordinary drive."""
import numpy as np
from field import val, word, guard, step, launch, menu, controls, K
from screen import locations, N, R
from itertools import product

def offers():
    return [(T,r,P,s,d) for T,r,P,s,d in product(
            (5,6),range(-8,-22,-1),range(4),(1,-1),(0,1))
            if (T+r+P)%2]


def raw(a,b,cmd,t):
    v=step(a,b)
    for k,(T,r,P,s,d) in enumerate(cmd):
        for j in range(4):
            if t==T-4:
                arms=[(-1,1),(1,1)]
            elif t==T-3:
                arms=[(0,1-d)]
            elif t==T:
                arms=[(-1,1),(1,-1)]
            else:
                break
            for off,delta in arms:
                sel=(k,slice(None),(P-j)%4,j,r+off)
                v[sel]=(v[sel]+delta*s*(-1)**j)%8
    guard(v)
    return v


def read(a,b):
    ii,jj,ww=K
    strip=lambda v:np.roll(v,(-ii,-jj),(-3,-2))[...,np.arange(ww-R,ww+R+1)%128]
    shape=(2,2)+a.shape[:-1]+(2*R+1,)
    a,b=(np.broadcast_to(strip(v),shape).copy() for v in (a,b))
    b[:,:,:,:,0,0,R]=np.array([3,4])[None,:,None,None]
    for delay in range(1,N+1):
        a,b=b,step(a,b)
        b[1,:,:,:,0,0,R]=3
        sites=[q for q in locations if
               (dist:=sum(map(abs,q)))<=delay and dist%2==delay%2]
        i,j,w=np.array(sites).T
        masks=np.bitwise_or.reduce(1<<b[...,i,j,R+w],axis=3)
        y,n=masks[:,0],masks[:,1]
        for r,q in np.argwhere((y[0]&n[0])==0):
            yr,nr=int(y[0,r,q]),int(n[0,r,q])
            yb,nb=yr|int(y[1,r,q]),nr|int(n[1,r,q])
            yield int(r), (int(not(yb&nb)), int(yr.bit_count()+nr.bit_count()==2),
                      delay,sites[q],yr,nr,yb,nb)


if __name__=='__main__':
    h=launch('K',43)
    controls('K',h)
    cmd=offers()
    a,b=(np.repeat(h[t][None,...],len(cmd),axis=0) for t in (1,2))
    # With no ordinary drive after 0, invert the two raw slices to 0 and -1.
    a,b=step(b,a),a
    a,b=step(b,a),a
    hits={}
    for t in range(1,42):
        a,b=b,raw(a,b,cmd,t)
        keep=np.all(val(b,K)==val(h[t],K),axis=1)
        a,b=a[keep],b[keep]
        cmd=[c for z,c in zip(keep,cmd) if z]
        if t in menu['K'][1]:
            out=[(cmd[k],z) for k,z in read(a,b)]
            hits[t]=out
            good=[u for u in out if u[1][0]]
            print('tick',t,'offered',len(offers()),'unaltered',len(cmd),
                  'hits',len(out),'clamp',len(good),
                  'binary',sum(u[1][1] for u in out))
            key=lambda u:(-u[1][0],-u[1][1],u[1][2],u[1][3],u)
            for winner in sorted(out,key=key)[:3]:
                print(' witness',winner)
    for criterion in (0,1):
        for keys in [(0,), (0,1,2),(0,1,2,3,4),()]:
            key=lambda c,z:tuple(c[i] for i in keys)
            cols=[{key(c,z) for c,z in rows if z[0]>=criterion} for rows in hits.values()]
            common=set.intersection(*cols)
            print(criterion,keys,len(common),sorted(common)[:4])
