"""Three half-station choices read at 48, full padded traces."""
import numpy as np
from field import launch, controls, val, K, word, step, guard, pairs, dirs, nbr
from itertools import product

M=(1,3,-4)
tests=[(29,-14,0),(33,-18,1),(41,-20,0)]
dec={29:{2,3,6},33:{0,1,4},41:{2,4,5}}


def station(r,d,T=5,s=-1,e=1,repeat=True):
    return [(t,-j,j,e*(r+o),s*(-1)**j*v,repeat)
            for j in range(4)
            for t,o,v in ((T-4,-1,1),(T-4,1,1),(T-3,0,1-d),
                          (T,-1,1),(T,1,-1)) if v]


def edit(h,t,mode='none',p=K,m=M,periodic=False):
    a=h[t-1]
    b=h[t]
    x=np.broadcast_to(a,(2,)+a.shape)
    y=np.stack((b,b))
    y[(slice(None),slice(None))+p]=[[3],[4]]
    if periodic:
        y[:,:,p[0]::4,p[1]::4,p[2]]=np.array([3,4])[:,None,None,None]
    for u in range(t+1,49):
        x,y=y,step(x,y)
        if mode=='all' or (mode=='late' and u==48):
            y[(...,)+p]=3
        guard(y)
    return val(y,m)


def actual(h,t,hand=1):
    trans=lambda p:(p[0],p[1],p[2]*hand)
    cols=[0,1,2,3] if hand==1 else [0,2,1,3]
    return word(val(h[t],trans(K))[cols]),word(val(h[48],trans(M))[cols])


def words(arr):
    return '/'.join(map(word,arr))


def check(h,t,hand=1):
    trans=lambda p:(p[0],p[1],p[2]*hand)
    cols=[0,1,2,3] if hand==1 else [0,2,1,3]
    tab=edit(h,t,p=trans(K),m=trans(M))[:,cols]
    src,v=actual(h,t,hand)
    if set(src)<=set("34"):
        assert word([tab[int(s)-3,i] for i,s in enumerate(src)])==v
    else:
        return words(tab),False
    passed=all((w in dec[t])==(z==0) for z,line in enumerate(tab) for w in line)
    return words(tab),passed


def links(h,t):
    """Two stage interventions. Read K at t, vary M at 48 across all outcomes."""
    y=edit(h,t)
    alpha=sorted(set(y.ravel()))
    a=np.broadcast_to(h[t-1],(2,)+h[t-1].shape)
    b=np.stack([h[t],h[t]])
    b[(slice(None),slice(None))+K]=[[3],[4]]
    for _ in range(48-t):
        a,b=b,step(a,b)
    assert np.array_equal(y,val(b,M))
    # Contexts include all eight combinations of load and substituted K.
    a,b=(np.repeat(x[None,...],len(alpha),axis=0) for x in (a,b))
    b[(...,)+M]=np.array(alpha)[:,None,None]
    b[(...,)+K]=3
    for u in range(49,53):
        a,b=b,step(a,b)
        b[(...,)+K]=3
        guard(b)
        z=np.array([v in dec[t] for v in alpha])
        masks=np.bitwise_or.reduce(1<<b,axis=(1,2))
        hit=(np.bitwise_or.reduce(masks[z],axis=0)&np.bitwise_or.reduce(masks[~z],axis=0))==0
        hit[M]=False
        print('use',t,u,'separated',int(hit.sum()),'effect locations',
              int((b!=b[0]).any(axis=(0,1,2)).sum()))
        if u==49:
            vv=[val(b,nbr(M,d)).reshape(len(alpha),-1).T for d in dirs]
            print(' per neighbour',*[int((v!=v[:,:1]).any(axis=1).sum()) for v in vv])
            # Each natural context compared against all other substitutions of M.
            for j,v in enumerate(vv):
                if (v!=v[:,:1]).any():
                    print(' first effect',j,word(alpha),'/'.join(map(word,v)))
                    break


def variants(command):
    for t,r,d in tests:
        base=launch('K',48)
        controls('K',base)
        package=command(r,d)
        h=launch('K',48,extra=package)
        assert all(word(val(h[u],K))==word(val(base[u],K)) for u in range(1,t+1))
        assert check(h,t)[1]
        print('K',t,'contacts',len(package),*actual(h,t),*check(h,t),
              'early clamp',words(edit(h,t,'all')),'late',words(edit(h,t,'late')))
        print(' passive',*actual(base,t),*check(base,t))
        for e in (-1,1):
            h1=launch('K',48,extra=command(r,d,T=5+e))
            print(' phase',e,*actual(h1,t),*check(h1,t))
        h1=launch('K',48,hand=-1,extra=command(r,d,e=-1))
        assert actual(h1,t,-1)==actual(h,t) and check(h1,t,-1)==check(h,t)
        print(' mirror',*actual(h1,t,-1),*check(h1,t,-1))
        for mode,side,dupe,pulse,defect in [
                ('ordinary',4,True,True,False),('periodic',8,True,True,True),
                ('one command',8,True,False,True),('one each',8,False,False,True)]:
            h1=launch('K',48,side,dupe,extra=command(r,d,repeat=pulse),defect=defect)
            print(' geometry',mode,*actual(h1,t),*check(h1,t))
            if mode=='periodic':
                assert words(edit(h1,t,periodic=True))==check(h,t)[0]
        for a,b,c in product((0,1),(0,1),(1,-1)):
            h1=launch('K',48,prior=(a,b,c),extra=package)
            eq=all(word(val(h1[u],K))==word(val(base[u],K)) for u in range(1,t+1))
            print(' prefix',a,b,c,eq,*actual(h1,t),*check(h1,t))
        counts=[]
        for a,b,c in product((0,1),(0,1),(1,-1)):
            extra=station(-3,a,48,1,c)+station(3,b,48,1,c)
            # Steering to the left reflects positions, hence swaps supplied bits.
            h1=launch('K',52,extra=package+extra)
            keep=sum((q in dec[t])==(s==3) for q,s in zip(val(h1[48],M),val(h1[t],K)))
            repeat=sum(val(h1[52],(0,0,0))==4-a)
            counts.append((int(keep),int(repeat)))
        print(' next (memory,ordinary)',counts,'totals',tuple(map(int,np.sum(counts,axis=0))))
        links(h,t)


if __name__=='__main__':
    variants(station)
    from launch import one
    print("Single frame")
    variants(one)
